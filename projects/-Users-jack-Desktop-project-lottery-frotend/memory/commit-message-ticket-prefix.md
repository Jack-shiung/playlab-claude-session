---
name: commit-message-ticket-prefix
description: "有 Jira 單號的 commit，標題格式用 `feat: [IB-xxx] ...`，不用 `feat(scope): ... (IB-xxx)`"
metadata:
  node_type: memory
  type: feedback
  originSessionId: dcc3c6b4-714f-4255-bae6-ca38417ba7b5
  modified: 2026-12-04T07:49:47.326Z
---

有 Jira 單號的 commit，標題開頭寫成 `<type>: [IB-xxx] <英文描述>`，例如 `feat: [IB-580] add Lao (lo) and Burmese (my) languages for LAK / MMK`。

**Why:** 2026-12-04 Jack 要求把 `feat(i18n): ... (IB-580)` 改成 `feat: [IB-580] ...`。

**How to apply:** 新 commit 直接用這個格式；沒有單號的 commit 維持 repo 原本的 `type(scope): ...`。commit 後照 [[gitlab-mr-notes-workflow]] 追加 MR 筆記，hash 變了要一起更新。
