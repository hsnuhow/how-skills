# 各專案 skill 總表

how-skills 是技能庫，負責統整各專案使用的 skill。新 skill 先進 how-skills，再經 OpDev templates 同步到各專案。本表記錄「正本」與「各專案實際安裝」的落差，讓技術長與 OpDev 一眼看出誰落後。

- 快照時間：2026-12-08
- 基準：各專案 GitHub 預設 branch（不看本機工作目錄）、OpDev main `2838562`、how-skills main `6f27ddc`
- 比對方式：skill 目錄的 git tree SHA 前 10 碼、agent 檔的 blob SHA 前 10 碼（取自 `gh api`）

符號：`＝` 與正本相同；`≠` 落後（附該專案的 SHA）；`—` 未裝；`例` 刻意例外（該專案 CLAUDE.md 有明文宣告）。

## 一、正本表（OpDev `standards/templates`，main `2838562`）

| 項目 | SHA |
|---|---|
| skills/devops-audit | `361b3dbef9` |
| skills/team-verify | `4889cd4389` |
| skills/ui-ux-pro-max | `c9c8862604`（R-067 新版） |
| skills/web-design-guidelines | `3f10469e77` |
| skills/zh-tw-typography | `1a658e1ff5` |
| agents/devops-auditor.md | `c9f1f5098a` |

R-067 設計 skill 另有 8 個（banner-design、brand、design-system、design-taste、design、impeccable、slides、ui-styling），和 how-skills `plugins/design-skills` 的上游檔逐檔 blob 相同。OpDev 在每個 skill 目錄另加 LICENSE／NOTICE.md（impeccable 另有 OPDEV-NOTICE.md），所以兩邊的 tree SHA 刻意不同，比對要逐檔、不能比 tree。

## 二、各專案總表

| 專案 | repo@branch | commit | devops-audit | team-verify | devops-auditor agent | 設計 skill | 專案自有 skill | 備註 |
|---|---|---|---|---|---|---|---|---|
| Annexix | hsnuhow/annexix@main | `5369509d4b` | 例 | 例 | — | 例 | — | CLAUDE.md 刻意例外：不裝 team-verify、devops-audit、設計 skill |
| Content-Analyser-CN | @main | `0cacad9814` | ＝ | ≠ `c0a51bc516` | ＝ | ui-ux-pro-max ≠ `f00f07878d`（R-067 前舊版）；web-design-guidelines `3a4983049d`、zh-tw-typography `14bdf8678d` 與正本不同 | — | |
| RoamPass | @main | `19248a158c` | ＝ | ≠ `98fbafc2f2` | ≠ `cb10c7afb0` | — | — | CLAUDE.md 點名 repo 根的 `claude-code-universal-governance/SKILL.md` |
| computex-order-system | @main | `be1d174ca7` | ＝ | ≠ `98fbafc2f2` | ≠ `cb10c7afb0` | — | — | |
| group_camping_regi | @main | `7bc45fd4b2` | ＝ | ≠ `c0a51bc516` | ＝ | — | — | |
| ichi_pickle_regi | hsnuhow/ichipickle@main | `a72cc42977` | ＝ | ≠ `98fbafc2f2` | ≠ `cb10c7afb0` | — | — | |
| okinawa-trip | @main | `cf8a22ed3c` | ＝ | ≠ `98fbafc2f2` | ≠ `cb10c7afb0` | — | 研究行程（`29cec69448`） | |
| pocket-again | @main | `14d5a95c1d` | ＝ | ≠ `c0a51bc516` | ＝ | — | — | CLAUDE.md Skills 表另點名使用者層／plugin skill（security-review、code-review、simplify、run、feature-dev、frontend-design、claude-md-management、browser-use 等） |
| rickythesales | @develop（唯一 branch） | `e589117d6d` | ＝ | ≠ `c0a51bc516` | ＝ | 同 Content-Analyser-CN（ui-ux-pro-max 舊版 `f00f07878d` 等） | — | 不在 `sync-templates.sh` 的 UI_PROJECTS 名單 |
| split-flap-flight-board | @main | `8567dbc75d` | ＝ | ≠ `98fbafc2f2` | ≠ `cb10c7afb0` | — | — | |
| OpDev | @main | `2838562` | 例 | 例 | ＝ | （正本所在） | — | 刻意例外：正本放 `standards/templates` |
| Personal_translater | @master | `6064c48f34` | — | — | — | — | — | 無 .claude 團隊 |
| taiwan-data-mcp | @main | `a37a9e14fa` | — | — | — | — | — | main 上無 .claude |
| how-skills-src | hsnuhow/how-skills@main | `6f27ddc6fe` | — | — | — | plugin 原始碼 | — | settings.json 啟用 taiwan-biz-research@how-skills |

表中 repo 欄只寫 `@main` 者，repo 為 `hsnuhow/<專案名>`。

### 無 remote／非 git（依本機，未驗 GitHub）

- tw-data-catalogue：devops-audit、team-verify、devops-auditor（本機）
- Slides：open-slide 的 5 個 skill（apply-comments、create-slide、create-theme、current-slide、slide-authoring），symlink 到 `.agents/skills`
- 2026 emo-music、DaEX Liff Project、biz-case-runs、learning_proj、red_team：皆無專案層 skill

## 三、待處理（不在本文件處理，交 OpDev／技術長）

- team-verify：9 個有 remote 且有裝的專案全部落後正本 `4889cd4389`（兩種舊版：`c0a51bc516` ×4、`98fbafc2f2` ×5）。
- devops-auditor agent：5 個專案仍是舊版 `cb10c7afb0`。
- Content-Analyser-CN、rickythesales 的 ui-ux-pro-max 是 R-067 前舊版；web-design-guidelines、zh-tw-typography 也與正本不同。
- `sync-templates.sh --check --all` 讀本機工作目錄，本機落後 main 的專案（Content-Analyser-CN、pocket-again、group_camping_regi、RoamPass、split-flap-flight-board）會判讀失準；rickythesales 不在 UI_PROJECTS。重新同步等技術長改好 `sync-templates.sh` 再開工單。

## 四、使用者層（`~/.claude`，2026-12-08 本機）

- 個人 skill：browser-use、consolidate-memory、docx、enter-project、exit-project、open-slide、pdf、pptx、xlsx
- enabledPlugins：
  - `@claude-plugins-official`：frontend-design、claude-code-setup、code-review、claude-md-management、code-simplifier、feature-dev、skill-creator
  - `@how-skills`：skill-tools、ponytail、media-tools、taiwan-biz-research
  - `cloudflare@cloudflare`
- 註：design-skills 尚未在使用者層啟用。

## 五、如何更新本表

一律以 GitHub 預設 branch 為準，不看本機工作目錄（本機常落後或停在別的 branch）。

```shell
# 1) 查預設 branch 與最新 commit
gh api repos/<owner>/<repo> -q .default_branch
gh api repos/<owner>/<repo>/commits/<branch> -q .sha

# 2) 取 .claude 下 skill 目錄的 tree SHA 與 agent 檔的 blob SHA
gh api "repos/<owner>/<repo>/git/trees/<branch>?recursive=1" \
  -q '.tree[] | select(.path | test("^\\.claude/(skills/[^/]+|agents/[^/]+\\.md)$")) | "\(.sha[0:10]) \(.path)"'

# 3) 與 OpDev 正本比對（standards/templates 下同名路徑）
gh api "repos/hsnuhow/OpDev/git/trees/main?recursive=1" \
  -q '.tree[] | select(.path | test("^standards/templates/(skills/[^/]+|agents/[^/]+\\.md)$")) | "\(.sha[0:10]) \(.path)"'
```

設計 skill 因 OpDev 另加 LICENSE／NOTICE.md，要逐檔比 blob SHA，不能比 tree SHA。
