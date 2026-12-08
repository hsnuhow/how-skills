# 致謝與授權（Attribution）

本 plugin 收錄三個第三方前端設計 skill，**逐位元組原樣（vendoring）**：
未修改任何上游檔案（含 `SKILL.md`、腳本、上游自帶的 `plugin.json`），
**未加任何 hooks 設定**。各 skill 沿用其上游授權；本 repo 的 MIT 授權不及於這些檔案。

機器可讀的來源清單見 [`UPSTREAM.tsv`](UPSTREAM.tsv)；授權原檔見 [`licenses/`](licenses/)。

## 上游

| 上游 repo | commit | 授權 | 取用範圍 → 放置位置 |
|---|---|---|---|
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | `f28c8037d990fc9231c2bf7d80bd5e2bdad246dd` | Apache-2.0（[LICENSE](licenses/impeccable/LICENSE)、[NOTICE.md](licenses/impeccable/NOTICE.md)） | `.claude/skills/impeccable/`（63 檔）→ `skills/impeccable/` |
| [h3nryprod01/design-taste](https://github.com/h3nryprod01/design-taste) | `3218793173ba67d88840296a45b0aec189d0a224` | MIT AND Apache-2.0（[LICENSE](licenses/design-taste/LICENSE)、[NOTICE](licenses/design-taste/NOTICE)、[Apache-2.0.txt](licenses/design-taste/LICENSES/Apache-2.0.txt)） | repo 根全部 tracked 檔（33 檔）→ `skills/design-taste/` |
| [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | `b423bd51c526f17ba85c9f1f68a9d67e3be98c70` | MIT（[LICENSE](licenses/ui-ux-pro-max-skill/LICENSE)） | `.claude/skills/` 下 7 個 skill：banner-design、brand、design、design-system、slides、ui-styling、ui-ux-pro-max（共 284 檔）→ `skills/<名>/` |

上游 repo 其餘內容（CLI 原始碼、其他平台的產出、測試、文件站等）一律未取。

## 取檔方式

從 pinned commit 以 `git archive <commit> <路徑> | tar -x` 取 **tracked 檔**，保留執行權限；
不含 untracked 檔與 `.git`。

> 注意：`git archive` 會套用上游 `.gitattributes`。impeccable 對 `*.cmd` 設 `text eol=crlf`，
> 所以 `skills/impeccable/scripts/impeccable.cmd` 是 CRLF（與上游 checkout／`git archive` 產出一致，
> 為上游刻意設計：cmd.exe 需要 CRLF）。

## 升級

1. 在 `UPSTREAM.tsv` 把該 repo 的 `commit` 改成新的 40 碼 SHA。
2. 刪除對應的 `skills/<名>/`，依 `src_path` 從新 commit 以 `git archive` 重取到 `dest_path`；
   授權檔同樣重取到 `licenses/<repo名>/`。
3. 對上游該 commit 做 `diff -r` 確認無差異、檔案數相符，再 bump `plugin.json` 的 `version`。
