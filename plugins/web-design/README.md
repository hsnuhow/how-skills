# web-design

設計前先研究真實案例，再依產品內容做設計決策。

- **web-design-research**：遇到新網站、重要頁面、品牌視覺提案或重大改版時，先辨識受眾、頁面目的、主要任務、內容語言與技術框架，再從指定來源（[`skills/web-design-research/references/design-sources.md`](skills/web-design-research/references/design-sources.md)，14 個網站）只挑相關類別，至少從兩個來源選出具體案例，把觀察轉成可實作的決策，交件前用桌機與手機尺寸核對。修錯字、改資料等不影響設計的維護不適用。

## 安裝與啟用

```shell
/plugin marketplace add hsnuhow/how-skills
/plugin install web-design@how-skills
```

安裝後開新的 session。明確呼叫用 `/web-design:web-design-research`；描述中的觸發條件（設計網站、改版、Landing Page、方案頁、後台介面等）也會讓 Agent 自動載入。

English summary: a research-first web design skill. Before designing a new site, key page, or major redesign, the agent identifies audience, page goal, main task, content language and framework, studies real cases from 14 curated sources, records each as "case and URL | observation | decision to borrow | target page or component", and checks the result on desktop and mobile.

核心指引為正體中文、通用 Markdown，不依賴單一 Agent 的專屬語法；Claude Code、Codex、Gemini 等能讀取 `SKILL.md` 的 Agent 都能使用。
