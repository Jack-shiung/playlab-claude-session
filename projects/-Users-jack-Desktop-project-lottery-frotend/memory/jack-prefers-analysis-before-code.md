---
name: jack-prefers-analysis-before-code
description: Jack 的工作節奏 — 先出機制分析、討論確認方向，才動手改 code
metadata: 
  node_type: memory
  type: feedback
  originSessionId: a9c183f3-c0f9-4bb5-9cb9-5c0e27ffa6f7
  modified: 2026-09-11T07:20:50.381Z
---

Jack 處理 bug ticket 的節奏是：先請我「檢視目前的機制」產出分析 → 要求存成
`docs/` 底下的 md → 針對其中某一點追問「不做會怎樣」→ 確認方向後才說「照建議改」。
每一步都是分開的指令，不會一次要求端到端完成。

**Why**：他要先自己判斷該修哪裡、修到什麼程度，分析報告是他的決策材料而不是實作的前置作業。
提早動手改 code 等於替他決定了範圍。

**How to apply**：被要求「檢視 / 看一下 / 分析」時就只產出分析，不要順手改 code 或提交。
分析要具體到 `file:line`，用表格列出各情境／各狀態的對照，並明確區分
「已涵蓋」與「沒涵蓋」。提修法時給方向和取捨比較，讓他選，最後問一句要不要動手。
他也會自己改寫我建議的實作（例如選比較小的改法），review 時要以 commit 的實際內容為準。
相關：[[jack-review-wants-residual-findings]]
