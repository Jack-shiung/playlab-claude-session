---
name: latest-result-pending-flag
description: 12/24 Jack 定的「最新開獎還在拉」flag 設計：只走 WS、PENDING_SETTLE 後 WS 拉回 detail 就移除（不管新舊）、不輪詢 API；之後給 header 滾球與卡片用
metadata:
  node_type: memory
  type: project
  originSessionId: 80afb3af-d82b-423a-ad5a-94163a4fbc54
  modified: 2026-12-31T05:24:10.292Z
---

2026-12-24 Jack 決定用 store 裡的 flag 標記「最新開獎（previousPeriod）還在拉」，取代 IB-620 封盤計時器比期號的藏法，也作為 IB-614 滾球（[[ib614-rolling-until-result-pending]]）的判斷依據。

Jack 定的規則：
1. 只在 WS 模式設；PENDING_RESULT 換期拿新 data 時寫入 flag（讓玩家先進下一局）。
2. PENDING_SETTLE 後透過 WS 拉回 detail 就移除 flag，**不管 previousPeriod 是新是舊都當作更新完成**（不比對期號）。
3. API 模式不做、不輪詢：不知道後端何時更新完，像 SLOVAKIA 一直沒更新時會無限輪詢、浪費資源。
4. 離開多期補回等情況不另外處理，一律等 PENDING_SETTLE 那次 WS detail。
5. flag 放 store 寫入的 data 裡，讓 header 依賴：flag 在就繼續滾球（即使已開新局），移除才顯示號碼；之後卡片更新邏輯也要用「有 flag = 還在拉獎」。

後續決定（同日）：重新連上時 flag 還在就用 WS 補拉一次目前這期（算拉完）；後端一直沒推 PENDING_SETTLE（SLOVAKIA）就一直滾、**不設上限**（非 Turbo 更新本來可能慢，滾著也看得出後端有問題）；範圍先做 KENO（header KENO 開獎列＋注區 Latest），PH 2D～6D header、卡片之後補。
12/24 已實作、Playwright 實測過；12/28 subagent review 無 high/medium 後 commit 9fd288f（未 push）。殘留低嚴重度項（不完整回應沒取出原因 → settle 被當 next、flag 卡一整期；pendingRefresh 被舊資料蓋掉；nextLotteryPeriodId 沒轉 Number）記在 MR 筆記，待 Jack 決定是否修。內容：lotteryPeriodWs.ts 依期號排隊記請求原因 next／settle／reconnect；store markLatestResultPending（drawTime 已過才設）／clearLatestResultPending、applyLotteryDetail 帶 latestResultPending；useGamePeriodWs onConnected 補拉；header isKenoResultPending；ph/index.vue 改成「封盤到換期 或 flag」藏 Latest。流程寫在 docs/lottery-data-update-flow.md 4.1。

12/30 IB-621（Jira：PENDING_RESULT 滾、PENDING_SETTLE 以後停，只做 WS 高頻彩）：Jack 定不排除 BEIJING／NZ KENO（沒推 nextLotteryPeriodId 就不會觸發）、PH 2D～6D header 補滾球、直接在 feature/IB-lotto-new 做。12/30 commit 50240f7（未 push）：列表補拉不用 force，同一期 10 秒內要過就等去重時間過再送（force 會在換期→PENDING_SETTLE 空窗提早清掉遊戲頁 flag）；殘留低項記在 MR 筆記；KENO 卡片本來就不滾（BaseLotteryNumber KENO 分支在 rolling 前），Jack 決定維持不滾（flag 期間顯示上一筆總和＋標籤）。
12/31 首頁 PH Turbo 切背景實測 10 種情境：沒重現一直滾；找到既有 bug——開獎後 1～4 秒內回前景，重連補抓的 listLottery（refreshLotteryCategoryPeriods，IB-476 d495a1c 起）同一期整包覆蓋，比 PENDING_SETTLE 晚回時把新開獎蓋回舊號碼、連 flag 一起拿掉，整期顯示舊號碼。只分析未修，等 Jack 決定。

**Why:** 時間或期號推算在非 Turbo KENO（previousPeriod 常態落後）和背景漏推時都不準；用事件設、事件清，判斷單純，也能共用到 header 和卡片。
**How to apply:** 擴到 PH 2D～6D、卡片時沿用同一個 flag，不另加時間或期號推算；詳細流程見 docs/lottery-data-update-flow.md 與 [[ib620-keno-bet-page-plan-b]]。
