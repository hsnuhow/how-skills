#!/usr/bin/env bash
# Install how-skills plugin skills, byte-for-byte, into a user-level skills dir
# (default ~/.agents/skills, shared by Codex and Gemini CLI). Re-runnable.
#
# Usage: scripts/install-user-skills.sh [--ref REF] [--dest DIR] [--dry-run]
#                                       [--also-check DIR]... PLUGIN...
set -euo pipefail

usage() {
  sed -n '2,6p' "$0" | sed 's/^# \{0,1\}//'
  exit "${1:-2}"
}

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REF="origin/main"
DEST="$HOME/.agents/skills"
DRY_RUN=0
ALSO_CHECK=("$HOME/.codex/skills")
ALSO_CHECK_SET=0
PLUGINS=()

while [ $# -gt 0 ]; do
  case "$1" in
    --ref) REF="${2:?--ref needs a value}"; shift 2 ;;
    --dest) DEST="${2:?--dest needs a value}"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    --also-check)
      # First explicit --also-check replaces the default list.
      if [ "$ALSO_CHECK_SET" -eq 0 ]; then ALSO_CHECK=(); ALSO_CHECK_SET=1; fi
      ALSO_CHECK+=("${2:?--also-check needs a value}"); shift 2 ;;
    -h|--help) usage 0 ;;
    -*) echo "unknown option: $1" >&2; usage ;;
    *) PLUGINS+=("$1"); shift ;;
  esac
done
[ "${#PLUGINS[@]}" -gt 0 ] || { echo "error: no PLUGIN given" >&2; usage; }

DEST="${DEST%/}"
MANIFEST="$(dirname "$DEST")/how-skills-installed.tsv"

git -C "$REPO_ROOT" fetch -q origin
COMMIT="$(git -C "$REPO_ROOT" rev-parse --verify "${REF}^{commit}")"

TMP="$(mktemp -d "${TMPDIR:-/tmp}/how-skills-install.XXXXXX")"
trap 'rm -rf "$TMP"' EXIT

# Extract each plugin's skills dir at the pinned commit (applies .gitattributes).
SKILLS=()      # skill names
SKILL_PLUGIN=() # parallel: plugin of each skill
for p in "${PLUGINS[@]}"; do
  if ! git -C "$REPO_ROOT" cat-file -e "$COMMIT:plugins/$p/skills" 2>/dev/null; then
    echo "error: plugins/$p/skills not found at $COMMIT" >&2; exit 1
  fi
  git -C "$REPO_ROOT" archive "$COMMIT" "plugins/$p/skills" | tar -x -C "$TMP"
  for d in "$TMP/plugins/$p/skills"/*/; do
    [ -d "$d" ] || continue
    s="$(basename "$d")"
    for existing in "${SKILLS[@]+"${SKILLS[@]}"}"; do
      [ "$existing" != "$s" ] || { echo "error: duplicate skill name '$s' across plugins" >&2; exit 1; }
    done
    SKILLS+=("$s"); SKILL_PLUGIN+=("$p")
  done
done

# Refuse if any skill also lives in another user-level dir (one place per skill).
conflicts=0
for dir in "${ALSO_CHECK[@]+"${ALSO_CHECK[@]}"}"; do
  dir="${dir%/}"
  [ "$dir" != "$DEST" ] || continue
  for s in "${SKILLS[@]}"; do
    if [ -e "$dir/$s" ]; then
      echo "conflict: $dir/$s already exists (a skill must live in one place only)" >&2
      conflicts=1
    fi
  done
done
[ "$conflicts" -eq 0 ] || { echo "aborted: resolve the conflicts above by hand; nothing was changed" >&2; exit 3; }

TODAY="$(date +%Y%m%d)"
BACKUP_DIR=""
pick_backup_dir() {
  [ -z "$BACKUP_DIR" ] || return 0
  BACKUP_DIR="$DEST.bak-$TODAY"
  [ ! -e "$BACKUP_DIR" ] || BACKUP_DIR="$DEST.bak-$TODAY-$(date +%H%M%S)"
  [ ! -e "$BACKUP_DIR" ] || { echo "error: backup dir $BACKUP_DIR already exists" >&2; exit 1; }
}

[ "$DRY_RUN" -eq 1 ] || mkdir -p "$DEST"

ACTIONS=()
INSTALLED=() # indexes of skills written or confirmed current
for i in "${!SKILLS[@]}"; do
  s="${SKILLS[$i]}"; p="${SKILL_PLUGIN[$i]}"
  src="$TMP/plugins/$p/skills/$s"
  dst="$DEST/$s"
  if [ -e "$dst" ] && diff -r "$src" "$dst" >/dev/null 2>&1; then
    ACTIONS+=("skip     $s (identical)")
    INSTALLED+=("$i")
    continue
  fi
  if [ -e "$dst" ]; then
    pick_backup_dir
    if [ "$DRY_RUN" -eq 1 ]; then
      ACTIONS+=("backup   $s -> $BACKUP_DIR/$s, then install")
      continue
    fi
    mkdir -p "$BACKUP_DIR"
    mv "$dst" "$BACKUP_DIR/$s"
    act="backup+install $s (old -> $BACKUP_DIR/$s)"
  else
    if [ "$DRY_RUN" -eq 1 ]; then ACTIONS+=("install  $s"); continue; fi
    act="install  $s"
  fi
  cp -Rp "$src" "$dst"
  if ! diff -r "$src" "$dst" >/dev/null; then
    echo "error: verification failed for $dst" >&2; exit 1
  fi
  ACTIONS+=("$act")
  INSTALLED+=("$i")
done

# Manifest: replace rows for these skills, keep the rest.
if [ "$DRY_RUN" -eq 0 ]; then
  NOW="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  new="$TMP/manifest.tsv"
  printf 'skill\tplugin\thow_skills_commit\tinstalled_at\tdest\n' > "$new"
  if [ -f "$MANIFEST" ]; then
    names="$TMP/names"
    for i in "${INSTALLED[@]+"${INSTALLED[@]}"}"; do echo "${SKILLS[$i]}"; done > "$names"
    awk -F'\t' 'NR==FNR { drop[$1]=1; next } FNR==1 { next } !($1 in drop)' "$names" "$MANIFEST" >> "$new"
  fi
  for i in "${INSTALLED[@]+"${INSTALLED[@]}"}"; do
    printf '%s\t%s\t%s\t%s\t%s\n' "${SKILLS[$i]}" "${SKILL_PLUGIN[$i]}" "$COMMIT" "$NOW" "$DEST" >> "$new"
  done
  cp "$new" "$MANIFEST"
fi

echo "how-skills commit: $COMMIT ($REF)"
echo "dest: $DEST"
[ "$DRY_RUN" -eq 0 ] || echo "mode: dry-run (nothing written)"
for a in "${ACTIONS[@]}"; do echo "  $a"; done
[ -z "$BACKUP_DIR" ] || echo "backup: $BACKUP_DIR"
[ "$DRY_RUN" -eq 1 ] || echo "manifest: $MANIFEST"
