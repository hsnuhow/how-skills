# 指定設計參考來源

本清單是 [web-design-research](../SKILL.md) 的指定參考資料，共 14 個網站，分四類。
每次任務只查相關類別，至少從兩個相關來源選出具體案例；記錄時要留下作品頁、實站或流程頁的網址，不能只留圖庫首頁。

「可達性」欄是 2026-12-08 用 `curl`（一般瀏覽器 User-Agent）實測的結果，只代表自動化請求能不能取得首頁，不代表網站內容的完整度。被擋的來源請用一般瀏覽器開啟；仍打不開時，記錄可見範圍並改查同類來源。

## 一、品牌官網、媒體、文化與活動

| 來源 | 網址 | 用途 | 可達性（2026-12-08） |
|---|---|---|---|
| Siteinspire | https://www.siteinspire.com/ | 整站構圖、導覽、主圖與內容層級 | 自動化請求被擋（實測 2026-12-08，HTTP 429，Vercel 驗證頁），請用一般瀏覽器開啟 |
| SANKOU! | https://sankoudesign.com/ | 日本品牌、活動、工藝與時尚網站的視覺敘事 | HTTP 200 |
| TWWEB.INFO | https://twweb.info/ | 台灣實站、繁體中文排版與在地內容呈現 | HTTP 200 |
| Typewolf | https://www.typewolf.com/favorite-sites | 標題、導言、引言與長文的字體層級 | HTTP 200 |
| Awwwards | https://www.awwwards.com/ | 品牌互動、動態、特殊導覽與活動體驗 | HTTP 200 |
| Web Design Clip | https://webdesignclip.com/ | 日本企業、品牌與服務網站案例 | HTTP 200 |

## 二、Landing Page、活動招募與方案頁

| 來源 | 網址 | 用途 | 可達性（2026-12-08） |
|---|---|---|---|
| Land-book | https://land-book.com/ | 依產業與風格比較整頁構圖 | 自動化請求被擋（實測 2026-12-08，HTTP 403，Cloudflare 驗證頁），請用一般瀏覽器開啟 |
| One Page Love | https://onepagelove.com/ | 單頁敘事、段落順序與行動呼籲 | HTTP 200 |
| Lapa Ninja | https://www.lapa.ninja/ | 同類產品的首屏、價值主張與長頁結構 | 自動化請求被擋（實測 2026-12-08，HTTP 403，Cloudflare），請用一般瀏覽器開啟 |
| SaaSFrame | https://www.saasframe.io/ | 定價、功能、產品行銷與方案比較頁 | HTTP 200 |

## 三、產品介面、後台及操作流程

| 來源 | 網址 | 用途 | 可達性（2026-12-08） |
|---|---|---|---|
| Refero | https://refero.design/ | 產品畫面、資料呈現與 UI 模式 | HTTP 200 |
| Mobbin | https://mobbin.com/ | 真實產品的 onboarding、搜尋、空狀態與操作流程 | HTTP 200 |
| Page Flows | https://pageflows.com/ | 從使用者進入、操作到完成的流程與狀態轉換 | HTTP 200 |

## 四、Vue／Nuxt 實作

| 來源 | 網址 | 用途 | 可達性（2026-12-08） |
|---|---|---|---|
| Nuxt UI Templates | https://ui.nuxt.com/templates | 可預覽且有原始碼的官方範本 | HTTP 200 |

採用 Nuxt UI 範本前，先確認它屬於 Nuxt 還是一般 Vue＋Vite，並在研究摘要寫明「可採用的程式基礎」。

## 依情境的優先來源

| 情境 | 優先來源 |
|---|---|
| 繁中網站 | TWWEB.INFO（至少一個實際採用繁中的案例） |
| 媒體、文化、時尚、品牌 | Siteinspire、SANKOU!、Typewolf、Awwwards、Web Design Clip |
| Landing Page、活動招募 | One Page Love、Land-book、Lapa Ninja |
| 方案頁 | SaaSFrame、Lapa Ninja |
| SaaS、後台、業務管理系統 | Page Flows、Mobbin、Refero |
| Vue／Nuxt 專案 | 另加 Nuxt UI Templates |
