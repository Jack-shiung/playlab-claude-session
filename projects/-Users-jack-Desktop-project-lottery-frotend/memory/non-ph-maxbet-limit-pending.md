---
name: non-ph-maxbet-limit-pending
description: 非 PH 版的 maxBet 金額上限還沒做；要做時不是只加 capToMaxBet，要先分析、確認擋法再動
metadata:
  node_type: memory
  type: project
  originSessionId: fb81bd73-13bd-4dad-9990-ff31cadc9365
  modified: 2026-12-17T02:44:51.162Z
---

2026-12-17 IB-528 只修了 PH 版（`capToMaxBet` 在 `src/utils/format.js`）。非 PH 版的金額上限**還沒做、也還沒開單**，Jack 說之後有需要再做。

要做時注意（2026-12-17 分析，動手前要重新核對程式碼）：
- 非 PH 的 ticket 只有 `gameType` + `price`，沒有 `maxBet`；上限要用 gameType 查 `lotteryDetail.playStyleResList`（`validateThaiFastSlip` 的 limitMap 做法），可抽成 store 共用 getter。
- 改金額的入口：`views/price/components/price.vue`（單筆、批次、快選金額）、`views/game/ticket/index.vue` 的 slipAmount、`views/game/thai-fast-ku/index.vue`。4D SET（`setPrice.vue`）是固定價，要排除。
- 快速泰彩已經是「送單前跳錯擋下」（`validateThaiFastSlip`），不是自動夾；其他彩種要跟它一致還是像 PH 一樣自動夾，要先問 PM。
- 建議：把 validateThaiFastSlip 的每注 min/max 檢查推廣到所有非 PH 彩種、放在 `getOrderSubmitErrors`；PM 要輸入時自動夾再加 `capToMaxBet`。

**Why:** 架構跟 PH 不同，直接套 capToMaxBet 會漏入口、也可能跟快速泰彩行為打架。
**How to apply:** 被要求做非 PH maxBet 限制時，先出分析（見 [[jack-prefers-analysis-before-code]]）、確認擋法，快速泰彩要用 isThaiFastLottery 分流（見 [[thai-fast-changes-scoped]]）。
