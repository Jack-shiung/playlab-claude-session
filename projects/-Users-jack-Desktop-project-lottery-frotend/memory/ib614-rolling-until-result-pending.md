---
name: ib614-rolling-until-result-pending
description: IB-614 延續需求（等開獎到新結果入庫前號碼持續滾動）12/23 只做完分析，暫停去修 bug；回來前要先讓使用者決定三點
metadata:
  node_type: memory
  type: project
  originSessionId: fb81bd73-13bd-4dad-9990-ff31cadc9365
  modified: 2026-12-23T02:48:15.983Z
---

2026-12-23：使用者要求 Turbo 彩種 Awaiting Draw 時號碼滾動，拿到新開獎結果才停（延續 [[ib476-turbo-ws-pending]] 的 WS 流程與 IB-614 PENDING_SETTLE 刷新）。分析完成、未改 code，使用者說「先記錄，我要先處理 bug」。

完整分析與待決定事項在 `/Users/jack/Desktop/project/plans/IB-lotto/jira-ib-614-rolling-until-new-result.md`。

**Why:** 判斷條件 `previousPeriod.nextLotteryPeriodId === lotteryPeriod.lotteryPeriodId` 必須只限 WS Turbo；SLOVAKIA/GREECE/TAIWAN KENO 的 previousPeriod 平常就落後一期，套上去會永遠滾。

**How to apply:** 回來做時先問計畫檔裡三個待決定點（範圍、放棄滾動上限、滾動時的期號），確認後再動手（[[jack-prefers-analysis-before-code]]）。
