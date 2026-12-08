# nuxt-ui — Nuxt UI v4 官方 agent skill（原樣收錄）

收錄 [nuxt/ui](https://github.com/nuxt/ui) 官方的 Nuxt UI v4 skill，逐位元組原樣、未修改、未加 hooks。
來源、commit、授權見 [NOTICE.md](NOTICE.md) 與 [UPSTREAM.tsv](UPSTREAM.tsv)。

```shell
/plugin install nuxt-ui@how-skills
```

## 用途

以 `@nuxt/ui` v4（125 個以上無障礙 Vue 元件，Reka UI＋Tailwind CSS）建構介面：
依品牌客製主題、做表單、組合 dashboard／文件站／聊天介面等版面。

指令：`/nuxt-ui:nuxt-ui`

## 適用專案

Vue 專案：Nuxt、Vue＋Vite（上游亦支援 Laravel、AdonisJS 的 Vite＋Inertia 組合）。

## 使用限制：MCP

上游 `SKILL.md` 的 MCP Server 段落會引導 agent 自行新增遠端 MCP（`https://ui.nuxt.com/mcp`）。
依 OpDev `STACK.md` R-069 第 8 條，**agent 不得自行新增或修改 MCP 設定**；
要用的話，請自己在終端機加，或明確指示後由技術長在手動模式逐條核准。

本 plugin 不含任何 hooks，skill 只在被呼叫或依其 description 觸發時載入。
