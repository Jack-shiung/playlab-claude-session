---
name: artifact-comments-wait-for-go
description: Artifact 留言進來時先不動手，只讀和整理；等 Jack 說「開始」才一次全部處理
metadata:
  node_type: memory
  type: feedback
  originSessionId: acd5fb5c-acf3-40c5-ac43-a7c57e2268fb
  modified: 2026-11-24T07:30:29.371Z
---

Artifact 上有新留言（包含 auto-react 通知、送給 Claude 的 thread）時：只用 ArtifactComments 讀出來，在對話裡列出有哪些留言、各自要做什麼。不改 artifact、不改程式碼、不回覆、不 resolve。等 Jack 說「開始」之後，再把累積的留言一次全部處理（改內容、改 code、回覆、resolve）。

**Why:** 2026-11-24 Jack 在 KU 比對 artifact 上連續留了「兩面同 KU」「總和同 KU」，留言陸續進來就被各自處理、回覆，他希望留言先累積，由他決定什麼時候一起動。

**How to apply:** 收到留言通知 → 讀 → 在對話裡整理成清單並說明「等你說開始再處理」→ 停。即使留言內容本身是明確指令，也一樣等。跟 [[jack-prefers-analysis-before-code]] 同一精神。
