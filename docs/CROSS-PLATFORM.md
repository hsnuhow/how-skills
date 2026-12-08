# 跨平台 skill：ChatGPT（Codex）與 Gemini 的存放、命名、同步

本文件由 skill-manager 維護（職責見 [SKILL-MANAGER.md](SKILL-MANAGER.md)）。

## 共同格式

三家都採 Agent Skills 開放格式：一個資料夾加必備的 `SKILL.md`（YAML frontmatter 需有 `name`、`description`），可附 `scripts/`、`references/`、`assets/`。所以 how-skills 只維護一份與平台無關的 skill 資料夾作為正本。

## 各平台讀取位置

2026-12-08 查官方文件；文件之間有出入處標「待本機驗證」。

| 平台 | 使用者層 | 專案層 | 備註 |
|---|---|---|---|
| Claude Code | plugin 安裝（how-skills marketplace）；`~/.claude/skills` | `.claude/skills` | 指令帶 plugin 前綴 |
| Codex（ChatGPT） | `~/.agents/skills` | `.agents/skills`（從工作目錄往上到 repo 根都會掃） | 官方 create-skill 頁仍寫 `~/.codex/skills`，與主頁不一致，待本機驗證；可選 `agents/openai.yaml`；停用用 `~/.codex/config.toml` 的 `[[skills.config]]` |
| Gemini CLI | `~/.gemini/skills`（`~/.agents/skills` 為別名） | `.gemini/skills` | extensions 也可帶 skill；`gemini skills link` 可建 symlink |
| Antigravity（Google） | `~/.gemini/config/skills`（舊路徑 `~/.gemini/antigravity/skills` 仍支援） | `.agents/skills`（相容 `.agent/skills`） | 社群回報全域路徑有 bug，待本機驗證；plugin skill 在 `~/.gemini/config/plugins/<plugin>/skills` |

本機現況：未安裝 `codex`、`gemini` CLI 指令；有 `~/.codex`（ChatGPT 桌面版 Codex）與 `~/.gemini/antigravity`（Antigravity）。

## 存放規則

- 正本只有一份，放在 how-skills 的 `plugins/<plugin>/skills/<skill>/`；不為 Codex、Gemini 另存副本。
- 平台專屬附加檔（如 Codex 的 `agents/openai.yaml`）不得加進 vendoring 的上游 skill，否則破壞逐位元組原樣；確有需要時另議，並記在該 plugin 的 `NOTICE.md`。

## 命名規則

- skill 名＝資料夾名＝frontmatter `name`，小寫 kebab-case（既有上游名稱照原樣）。
- `~/.agents/skills` 與 `.agents/skills` 是扁平命名空間、沒有 plugin 前綴，所以 how-skills 全部 plugin 的 skill 名稱必須彼此不重複。
- 新增 skill 前，要檢查全 repo 與目標平台已裝的 skill 是否撞名。

## 同步規則

- 使用者層由 skill-manager 從 how-skills main 安裝；目前尚無自動腳本，列為後續。
- 專案層由 OpDev 判定、經 templates 散佈；how-skills 不寫入專案。
- 任何平台的安裝版本都要能對回 how-skills main 的某個 commit。

## 現況與待處理

2026-12-08 16:55 左右，使用者層出現未經 how-skills 管理的設計 skill 副本：

- `~/.agents/skills/` 下 8 個：banner-design、brand、design、design-system、impeccable、slides、ui-styling、ui-ux-pro-max。內容與 how-skills 鎖定版不同（例：impeccable 有 41 處差異、多 `agents/` 資料夾）。
- `~/.codex/skills/design-taste` 與鎖定版相同。

來源未查明，skill-manager 未動它們，待使用者決定要改用鎖定版或保留。

## 來源

- https://developers.openai.com/codex/skills
- https://developers.openai.com/codex/skills/create-skill
- https://geminicli.com/docs/cli/skills/
- https://geminicli.com/docs/cli/creating-skills/
- https://antigravity.google/docs/skills
- https://discuss.ai.google.dev/t/global-skills-location-for-antigravity-ide/172509
