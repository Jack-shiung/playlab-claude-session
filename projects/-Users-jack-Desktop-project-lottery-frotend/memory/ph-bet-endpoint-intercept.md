---
name: ph-bet-endpoint-intercept
description: 實測送單時要攔的 API 是 lotteryPeriod/bet（placeBet 是函式名不是路徑）；攔截前先確認 pattern 真的有命中
metadata:
  node_type: memory
  type: feedback
  originSessionId: 1539e90f-2c72-45cb-ab54-5f78e0c5c917
  modified: 2026-12-23T07:08:01.160Z
---

PH 前台下注的 API 是 `src/api/lottery.js` 的 `placeBet()`，實際路徑是 `${convertState('lotteryPeriod')}/bet`，不是 `/placeBet`。

**Why:** 2026-12-23 驗證 1D Exact 修正時用 Playwright `page.route('**/placeBet**')` 想擋送單，pattern 沒命中，在 staging 帳號 JJ_TT 真的下了一張單（#24849，PH_2D_LOTTO，2 注各 1 THB）。之前幾次沒出事是因為使用者在 submitPhBet 加了除錯 return。

**How to apply:** 攔送單用 `**/lotteryPeriod/bet` 或直接攔 `/bet$`；開始點 Confirm 前，先用一個無害請求或讀 `/src/api/lottery.js` 確認路徑，並在第一次送出後立刻檢查攔截陣列有沒有東西、餘額有沒有變，沒攔到就停。真的下單或取消注單前要先問使用者。
