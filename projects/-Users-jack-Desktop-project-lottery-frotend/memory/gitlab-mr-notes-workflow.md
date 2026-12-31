---
name: gitlab-mr-notes-workflow
description: 每次 commit 後把改動和測試結果追加到 plans/IB-lotto/mr/<branch>.md；說「產 MR 描述」時彙整成 GitLab MR 描述＋預填連結，目標預設 staging
metadata:
  node_type: memory
  type: feedback
  originSessionId: acd5fb5c-acf3-40c5-ac43-a7c57e2268fb
  modified: 2026-12-01T09:17:31.185Z
---

Jack 12/01 決定的 MR 流程（skill `gitlab-mr-notes`，草稿在 session scratchpad，要 Jack 自己複製到 `~/.claude/skills/gitlab-mr-notes/`，sandbox 不讓寫）：
- 每次在 feature 分支 commit 後，把這筆的改動、影響範圍、測試結果（環境、逐項實測值、回歸、console、code review）、截圖、未修項，追加到 `/Users/jack/Desktop/project/plans/IB-lotto/mr/<branch 的 / 換成 ->.md`。截圖要搬到同名資料夾。
- 說「產 MR 描述」時：`git log --no-merges origin/staging..HEAD` 逐筆對筆記；沒筆記的 commit 標「未記錄測試」或註明取自計畫檔；給預填 MR 連結（python urlencode，>6000 字元時只帶標題）＋ code block。
- 目標分支預設 `staging`。push 和建 MR 都是 Jack 自己做。

**Why:** 分支常有很多 commit，GitLab 只在單一 commit 時自動帶描述；測試結果只存在當下對話，事後無法重建。

**How to apply:** commit 成功後立刻寫筆記（不用等 Jack 要求）。`feature/thai-fast-lottery` 的筆記已在 12/01 補建（0a123bc、48558ff、a11b34c）。相關：[[thai-fast-ui-optimize-pending]]。
