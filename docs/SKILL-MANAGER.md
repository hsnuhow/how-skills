# skill-manager 職責

本文件是 skill-manager 角色的細節正本。R-068 的正式條文由 OpDev 落在 standards（`DECISIONS.md`、`TEAM.md`），`TEAM.md` 只引用本文件。

## 依據

R-068（使用者本人 2026-12-08 裁定，經技術長轉述）：「本機技能管理庫」這個角色定義為 skill-manager，作為 OpDev 的幕僚；以後 OpDev 要新增或管理 skill 都要透過他；同時管理 ChatGPT 與 Gemini 的 skill。

## 定位

- OpDev 的幕僚。
- 工作目錄：`~/MyDeveloper/how-skills-src`（repo `hsnuhow/how-skills`）。
- 寫入只限本 repo。

## 擁有

`hsnuhow/how-skills` 全部內容：`plugins/`、`UPSTREAM.tsv`、`docs/PROJECT-SKILLS.md`、本文件與 [`CROSS-PLATFORM.md`](CROSS-PLATFORM.md)。

## 職責

1. 取得與評估外部 skill：來源、授權、有無 hooks、有無下載外部資源、有無計費 API。
2. 鎖版與 vendoring：原樣收錄、記 40 碼 commit 於 `UPSTREAM.tsv`、附上游授權檔。
3. 跨平台格式與發佈：Claude Code、Codex（ChatGPT）、Gemini（細節見 [`CROSS-PLATFORM.md`](CROSS-PLATFORM.md)）。
4. 盤點各專案的 skill，維護 [`PROJECT-SKILLS.md`](PROJECT-SKILLS.md)，以各專案 GitHub 預設 branch 為準。
5. 落差回報 OpDev。

## 不做

- 不寫入任何專案。
- 不決定哪些專案要裝哪些 skill（由 OpDev 判定）。
- 不改 OpDev 的 standards 與 templates。
- 專案的 `AGENTS.md`、`GEMINI.md` 是專案骨架文件，不歸本角色。

## 與 OpDev 的分工

| 事項 | skill-manager | OpDev |
|---|---|---|
| standards 與 templates 正本 | 不碰 | 擁有 |
| skill 納不納入專案的判定 | 提供評估資料 | 判定 |
| sync-templates、工單散佈 | 不碰 | 擁有 |
| how-skills repo 內容 | 擁有 | 不直接改 |
| 各專案 skill 盤點 | 執行並維護 | 收落差、開工單 |

## 交接流程

OpDev 要新增或升級 skill：

1. OpDev 向 skill-manager 提出。
2. how-skills 開 PR。
3. 技術長審。
4. 使用者本人核准合併（口令「核准推送：merge」）。
5. skill-manager 回報 main commit 與上游 commit。
6. OpDev 更新 templates。兩邊的上游 commit 必須相同，OpDev 檢查器逐檔比 blob。

反向：盤點發現落差 → 回報 OpDev → OpDev 開工單。

## 審查與 git

- 一律分支加 PR，不直推 main。
- PR 由技術長審、使用者本人核准合併；合併時鎖定核准的 head（`gh pr merge --match-head-commit`）。
- 內容由 dev 撰寫、主控驗收（寫的人不驗自己的驗收）。

## 待技術長確認

自研 skill（`team-verify`、`devops-audit`、`web-design-guidelines`、`zh-tw-typography`）的正本目前在 OpDev templates。本文件先照「維持現狀，skill-manager 只負責盤點與跨平台轉換」寫。R-068「新增或管理任何 skill 一律透過 skill-manager」字面上可能涵蓋自研 skill，待技術長裁定。
