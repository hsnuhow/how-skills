# 跨平台 skill：ChatGPT（Codex）與 Gemini 的存放、命名、同步

本文件由 skill-manager 維護（職責見 [SKILL-MANAGER.md](SKILL-MANAGER.md)）。

## 共同格式

三家都採 Agent Skills 開放格式：一個資料夾加必備的 `SKILL.md`（YAML frontmatter 需有 `name`、`description`），可附 `scripts/`、`references/`、`assets/`。所以 how-skills 只維護一份與平台無關的 skill 資料夾作為正本。

## 各平台讀取位置

2026-12-08 查官方文件；文件之間有出入處標「待本機驗證」。

| 平台 | 使用者層 | 專案層 | 備註 |
|---|---|---|---|
| Claude Code | plugin 安裝（how-skills marketplace）；`~/.claude/skills` | `.claude/skills` | 指令帶 plugin 前綴 |
| Codex（ChatGPT） | `~/.agents/skills` | `.agents/skills`（從工作目錄往上到 repo 根都會掃） | 已本機驗證（2026-12-08，`codex debug prompt-input`）：Codex 同時讀 `~/.agents/skills` 與 `~/.codex/skills`，同名會重複。使用者裁定使用者層一律集中 `~/.agents/skills`，每個 skill 只放一處，`~/.codex/skills` 不放 how-skills 的 skill；可選 `agents/openai.yaml`；停用用 `~/.codex/config.toml` 的 `[[skills.config]]` |
| Gemini CLI | `~/.gemini/skills`（`~/.agents/skills` 為別名） | `.gemini/skills` | extensions 也可帶 skill；`gemini skills link` 可建 symlink |
| Antigravity（Google） | `~/.gemini/config/skills`（舊路徑 `~/.gemini/antigravity/skills` 仍支援） | `.agents/skills`（相容 `.agent/skills`） | 社群回報全域路徑有 bug，待本機驗證；plugin skill 在 `~/.gemini/config/plugins/<plugin>/skills` |

本機現況：未安裝 `codex`、`gemini` CLI 指令；有 `~/.codex`（ChatGPT 桌面版 Codex）與 `~/.gemini/antigravity`（Antigravity）。

## 存放規則

- 正本依 R-070 跟著建立地點走：how-skills 建立或 vendoring 的 skill，正本在 how-skills 的 `plugins/<plugin>/skills/<skill>/`；OpDev 建立的標準型 skill 正本在 OpDev（例外）。各平台都從同一份正本安裝，不為 Codex、Gemini 另存副本；OpDev 為推到專案而存的鎖版副本不算第二份正本。詳見 [SKILL-MANAGER.md](SKILL-MANAGER.md) 的〈正本歸屬（R-070）〉。
- 平台專屬附加檔（如 Codex 的 `agents/openai.yaml`）不得加進 vendoring 的上游 skill，否則破壞逐位元組原樣；確有需要時另議，並記在該 plugin 的 `NOTICE.md`。

## 命名規則

- skill 名＝資料夾名＝frontmatter `name`，小寫 kebab-case（既有上游名稱照原樣）。
- `~/.agents/skills` 與 `.agents/skills` 是扁平命名空間、沒有 plugin 前綴，所以 how-skills 全部 plugin 的 skill 名稱必須彼此不重複。
- 新增 skill 前，要檢查全 repo 與目標平台已裝的 skill 是否撞名。

## 同步規則

- 使用者層由 skill-manager 從 how-skills main 安裝，用 `scripts/install-user-skills.sh`：先 `git fetch`，把 `--ref`（預設 `origin/main`）解析成 40 碼 commit，以 `git archive` 取出指定 plugin 的 skill，逐位元組原樣裝到 `--dest`（預設 `~/.agents/skills`）。內容相同就跳過；不同就把舊資料夾移到 `<dest>.bak-<日期>/`（不刪除、不覆蓋既有備份）再裝新版，裝完以 `diff -r` 核對。安裝紀錄寫在 `~/.agents/how-skills-installed.tsv`（skill、plugin、commit、時間、位置）。若同名 skill 也在 `--also-check` 目錄（預設 `~/.codex/skills`）出現，腳本列出後停止、不做任何變更，由人處理。

  ```shell
  scripts/install-user-skills.sh --dry-run design-skills   # 先看會做什麼
  scripts/install-user-skills.sh design-skills             # 安裝
  ```
- 專案層由 OpDev 判定、經 templates 散佈；how-skills 不寫入專案。
- 任何平台的安裝版本都要能對回 how-skills main 的某個 commit。

## 現況與待處理

**來源**：2026-12-08 16:54 左右，使用者在 ChatGPT 桌面版 Codex 要求替 Codex 安裝三套設計 skill。Codex 用 `npx impeccable@4.13.2 install --providers=codex --scope=global --no-hooks` 與 `npx ui-ux-pro-max-cli@2.15.0 uipro init --ai codex --global` 裝到 `~/.agents/skills`（非鎖定版），另用 Codex skill-installer 以 ref `3218793` 把 design-taste 裝到 `~/.codex/skills`。impeccable 安裝器同時把引擎下載到 `~/.impeccable/bin/0.1.36/`。

**處置**（使用者本人裁定，2026-12-08）：統一由 how-skills 管理，使用者層集中 `~/.agents/skills`。

- `~/.agents/skills` 原有的 8 個移到 `~/.agents/skills.bak-20261208/`。
- `~/.codex/skills/design-taste` 移到 `~/.codex/skills.bak-20261208/`。
- `~/.impeccable/bin` 移到 `~/.impeccable/bin.bak-20261208/`；之後由鎖定版啟動器第一次執行時下載並驗證（R-067）。
- 以 `scripts/install-user-skills.sh design-skills` 從 how-skills main `ba90d8535cd0f74e064879e7a05fbb28b130ba6b` 安裝 9 個 skill 到 `~/.agents/skills`，逐一以 `diff -r` 核對與 repo 相同；記錄在 `~/.agents/how-skills-installed.tsv`。

備份不自動刪除，確認一段時間無問題後由使用者決定是否清除。

## 來源

- https://developers.openai.com/codex/skills
- https://developers.openai.com/codex/skills/create-skill
- https://geminicli.com/docs/cli/skills/
- https://geminicli.com/docs/cli/creating-skills/
- https://antigravity.google/docs/skills
- https://discuss.ai.google.dev/t/global-skills-location-for-antigravity-ide/172509
