# 致謝與授權（Attribution）

本 plugin 收錄 [nuxt/ui](https://github.com/nuxt/ui) 官方的 Nuxt UI v4 agent skill，**逐位元組原樣（vendoring）**：
未修改任何上游檔案（含 `SKILL.md`），**未加任何 hooks 設定**。
沿用其上游授權（MIT）；本 repo 的 MIT 授權不及於這些檔案。

機器可讀的來源清單見 [`UPSTREAM.tsv`](UPSTREAM.tsv)；授權原檔見 [`licenses/`](licenses/)。

## 上游

| 上游 repo | commit | 授權 | 取用範圍 → 放置位置 |
|---|---|---|---|
| [nuxt/ui](https://github.com/nuxt/ui) | `37c05bccc199f6a7e5a14be63c194499512a45fe` | MIT（[LICENSE.md](licenses/nuxt-ui/LICENSE.md)） | `skills/nuxt-ui/`（15 檔）→ `skills/nuxt-ui/` |

上游 repo 其餘內容（元件原始碼、文件站、測試等）一律未取。

## 使用限制：MCP

上游 `SKILL.md` 的 MCP Server 段落會引導 agent 自行新增遠端 MCP（`https://ui.nuxt.com/mcp`）。
依 OpDev `STACK.md` R-069 第 8 條，agent 不得自行新增或修改 MCP 設定；使用者要用，自己在終端機加，或明確指示後由技術長在手動模式逐條核准。
本 skill 受 OpDev `STACK.md` R-069 第 8 條約束。

## 取檔方式

從 pinned commit 以 `git archive <commit> <路徑> | tar -x` 取 **tracked 檔**，保留執行權限；
不含 untracked 檔與 `.git`。

## 升級

1. 在 `UPSTREAM.tsv` 把 `commit` 改成新的 40 碼 SHA。
2. 刪除 `skills/nuxt-ui/`，依 `src_path` 從新 commit 以 `git archive` 重取到 `dest_path`；
   授權檔 `LICENSE.md` 同樣重取到 `licenses/nuxt-ui/`。
3. 對上游該 commit 做 `diff -r` 確認無差異、檔案數相符；重新檢視 `SKILL.md` 的 MCP 段落是否有變，再 bump `plugin.json` 的 `version`。
