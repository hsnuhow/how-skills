# design-skills — 第三方前端設計 skill（原樣收錄）

三個上游的設計 skill，逐位元組原樣收錄、未修改、未加 hooks。
來源、commit、授權見 [NOTICE.md](NOTICE.md) 與 [UPSTREAM.tsv](UPSTREAM.tsv)。

```shell
/plugin install design-skills@how-skills
```

## Skill 一覽

| 指令 | 上游 | 用途（摘自 SKILL.md） |
|---|---|---|
| `/design-skills:impeccable` | pbakaus/impeccable | 前端設計、重設計、評析、稽核、潤飾或加動畫：網站、landing page、dashboard、App UI、元件、原生 iOS/Android 畫面、設計系統（DESIGN.md） |
| `/design-skills:design-taste` | h3nryprod01/design-taste | 頂級前端設計品味：建構、審查、潤飾網頁介面，排版、配色、間距、動態、元件狀態、無障礙、反「AI slop」 |
| `/design-skills:ui-ux-pro-max` | ui-ux-pro-max-skill | Web／行動／桌面 UI/UX 設計知識庫：可搜尋的風格、配色、字型、圖表與各技術棧實作建議 |
| `/design-skills:design` | ui-ux-pro-max-skill | 綜合設計：品牌識別、design tokens、UI 樣式、logo、企業識別（CIP）、HTML 簡報、banner、icon、社群圖片 |
| `/design-skills:design-system` | ui-ux-pro-max-skill | Token 架構（primitive→semantic→component）、CSS 變數、間距／字級尺度、元件規格、簡報產生 |
| `/design-skills:ui-styling` | ui-ux-pro-max-skill | 以 shadcn/ui（Radix＋Tailwind）與 Tailwind CSS 做無障礙 UI、主題、深色模式，及 canvas 視覺 |
| `/design-skills:brand` | ui-ux-pro-max-skill | 品牌語氣、視覺識別、訊息框架、素材管理、品牌一致性與風格指南 |
| `/design-skills:banner-design` | ui-ux-pro-max-skill | 社群、廣告、網站 hero、印刷用 banner，多種美術方向 |
| `/design-skills:slides` | ui-ux-pro-max-skill | 以 Chart.js、design tokens 做策略型 HTML 簡報 |

## 使用限制

使用限制由 OpDev `standards/STACK.md` 規範，重點：

- **impeccable 附帶 CLI（`skills/impeccable/scripts/impeccable`），會從外部下載引擎等資源。**
  - **不得執行 `impeccable hooks on`**（會在專案內裝 hooks）。
  - **不設定 `IMPECCABLE_DOWNLOAD_BASE`**（維持上游預設下載來源，不改指向）。
- **計費 API 要經使用者同意**：`design` 等 skill 的 logo／icon／CIP 產生腳本會呼叫 Gemini 等付費圖像 API（需 API key），
  呼叫前先估量並取得使用者同意（全站〈計費 API 成本紀律〉）。
- 本 plugin 不含任何 hooks，skill 只在被呼叫或依其 description 觸發時載入。
