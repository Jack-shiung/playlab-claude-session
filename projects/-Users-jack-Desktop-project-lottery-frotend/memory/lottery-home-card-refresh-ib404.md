---
name: lottery-home-card-refresh-ib404
description: "IB-404 首頁卡片獎期不更新的修復進度 — 已修的部分、還沒修的 #3，以及決定用 TTL 心跳解"
metadata: 
  node_type: memory
  type: project
  originSessionId: a9c183f3-c0f9-4bb5-9cb9-5c0e27ffa6f7
  modified: 2026-09-11T07:20:26.100Z
---

IB-404（[QA][PH] 獎期變更時網頁沒有更新獎期，卡在封盤/待開獎）的完整機制分析寫在
repo 的 `docs/home-card-refresh-mechanism.md`，Jira: https://playlab-team.atlassian.net/browse/IB-404

2026-09-11 commit `e4cd5cf` + 後續修正已處理：visibility 回前景重抓（`useVisibilityRefresh`）、
換期更新走 `keepTimestamp` 不重設 TTL、force 時一併清 `lotteryCategoryPromises`、
重抓後補 `setIsEmpty()` 與 `switchFromEmptyCategory()`。

**還沒做的關鍵項（決定了作法但尚未實作）**：分頁若整晚都保持前景，`visibilitychange`
一次都不會觸發，而 `AWAITING_DRAW`（非高頻彩）/ `NEXT` / `PENDING_SETTLE` 三個顯示狀態在
`card.vue` 裡沒有任何 timer，封盤後就再也不打 API —— IB-404 仍會重現。

已討論並選定的解法是**加一個定期心跳去問 TTL**（每分鐘檢查 `hasValidLotteryCategoryCache()`，
過期才呼叫 `loadLotteryCategories`，不帶 force），而不是為三個狀態各補倒數 timer：
成本低、能一次蓋掉未列舉到的 edge case，一般彩開獎間隔以小時計，15 分鐘延遲可接受。
選項：TTL 縮到 3～5 分鐘、或只在清單裡存在死狀態卡片時才打。

關鍵前提見 [[lottery-category-cache-ttl-design]]。QA 驗證時要特別指定
「視窗保持前景放隔夜」這個 case，那是 ticket 能不能關的判準。
