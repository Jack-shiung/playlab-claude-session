---
name: ib476-turbo-ws-pending
description: IB-476 Turbo 彩種 WS 換期：11/12 review 修正已改好、瀏覽器實測過，還沒 commit；第 9、10 項重構延後；user queue 不可取消重訂
metadata:
  node_type: memory
  type: project
  originSessionId: b2b83403-2842-42b3-8255-7fe5fb27fa8b
  modified: 2026-12-24T07:55:49.841Z
---

IB-476 的 Turbo 彩種 WS 換期（分支 `feature/IB-lotto-new`，hooks 在 `src/hooks/ws/`）。2026-11-12 code review 找到 10 個問題，修正計畫在 `/Users/jack/Desktop/project/plans/IB-lotto/jira-ib-476-ws-review-fixes.md`，原始設計在同目錄的 `jira-ib-476-turbo-ws-period-update.md`。

**Why:** 11/12 的修正已在 staging 實測過，並 commit 成 `d495a1c`（含 docs/ws-connection-flow.md 更新，還沒 push）。11/16 再修選單打開時過期項目直接打 API 的回歸：`getWsDrawRetryAt` 改成 `max(drawTime, now) + 10s`，commit `c8782cf`。

**How to apply:**
- 11/12 修正的重點：
  - WS 模式下開獎倒數的 onFinish 延到 `drawTime + 10s`（`getWsDrawRetryAt`）。推播沒來就退回打 API，背景期間不打（`shouldWaitWsCatchUp`）。遊戲頁另有 10 秒的 `drawFallbackTimer`。
  - `requestedPeriodIds` 改成 `Map<期號, 送出時間>`，10 秒後可重送，1 分鐘清掉。之前懸著的 Map 決定已經處理。
  - `applyLotteryDetail` 改成 async，等封號和 KENO 統計回來才換期（Jack 選的）。
  - 列表補抓改用 `refreshLotteryCategoryPeriods`，不重設 TTL、不倒退。
  - 遊戲頁載入完、WS 已連著也會補抓。
- 11/12 實測通過：正常推播、漏推播退回 API（列表和遊戲頁）、封號先回來、舊期連結、背景不打 Turbo API、回前景補抓、cache timestamp 不變。
- 沒實測：手機彩種選單（程式和卡片相同）、不完整回應的防護（只能看 code）。
- 第 9、10 項（重複程式碼、判斷收進 store、card 改響應式 now）Jack 決定這次不做。
- 沒進 commit、屬於 Jack 自己的改動：`.gitignore`、`router/index.vue`、`src/views/result/feature.vue`。commit 時不要帶，除非他明說。
  - 12/03 Jack 明說後，`.env.dev.ph.tc`（WS 改 wss://）和 `.env.prod.ph.tc`（新增 VITE_WS_URL，正式站 PH 開始走 WS）已併進 `bada862`；`wsClient/index.ts` 的 debug / HMR 也早已 commit。
- 12/03 `bada862`（未 push）：wsClient 連續 5 次握手失敗就 `giveUp()` 停止重連，切回前景 / online / connect / reconnect 再試；`resolveBrokerURL` 轉絕對 ws(s)。只有 build 驗證，還沒在瀏覽器實測。MR 筆記在 `plans/IB-lotto/mr/feature-IB-lotto-new.md`。
- `.env` 讀取封鎖來自主 repo 的 `lottery-frotend/.claude/settings.local.json`（`Read(./.env*)` deny），12/03 Jack 已移除。
- RabbitMQ 的 user queue 帶 auto-delete，在同一條連線上取消後再訂一定會 not_found 斷線，所以 user queue 訂了就不取消。不要改回引用計數。
- 12/24 Jack 決定 WS_PERIOD_LOTTERY_CODES 先加入全部 5 支非 Turbo KENO（GREECE/TAIWAN/SLOVAKIA/BEIJING/NEW_ZEALAND），docs 第 1、4.1 節同步改成 19 支；未 commit。統計（getLotteryStatistic）、封號（listHotNumber）、topic 的 issueNumber 只有日期這三點還沒決定，仍打 API。staging 的 SLOVAKIA previousPeriod 一直停在 -118（後端資料），IB-620 的 Latest 封盤後藏起來就不會回來。
- 後端行為（Jack 12/24 確認）：換期時拿到的 previousPeriod 不會是空的，而是再上一期（舊但有資料）；要等剛封盤那期變 PENDING_SETTLE 再要一次才是新的。API 模式沒有這次重拿，所以整期落後一期。遊戲頁更新流程與問題清單在 `docs/lottery-data-update-flow.md`（未 commit）。
- 期號不保證遞增，比先後要用 `drawTime`，不要用 lotteryPeriodId 大小。
- 11/18 結果頁：新增 `useResultPeriodWs`，計畫在 `plans/IB-lotto/jira-ib-476-result-ws-fullnumber.md`。已實測，還沒 commit。
  - 結果頁 API（`getLotteryPeriodHistoryByDate`）的 Turbo 給的是當天最後一期，狀態 RUNNING、drawTime 在隔天 00:59，所以沒號碼的卡要直接換成剛開出的期。
  - `/topic/lottery-period-info.<code>` 的推播其實帶整期資料。PENDING_SETTLE / COMPLETED 那幾次有 fullNumber 和 result，可以直接拿來更新，docs 只寫了三個欄位。
  - Jack 要的流程很單純：第一次拿到列表時，沒有號碼的期各送一次 `/app/lotteryDetail`；之後只靠推播更新。不要比對 drawTime 決定送不送、不要輪詢、不要判斷今天。
