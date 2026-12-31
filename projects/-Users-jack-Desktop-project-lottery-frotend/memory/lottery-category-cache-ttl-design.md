---
name: lottery-category-cache-ttl-design
description: 首頁彩票清單 cache 的 TTL 必須從「最後一次真正 fetch」起算，換期更新只換內容不重設 timestamp
metadata: 
  node_type: memory
  type: project
  originSessionId: a9c183f3-c0f9-4bb5-9cb9-5c0e27ffa6f7
  modified: 2026-09-11T07:20:36.839Z
---

`src/utils/apiCache.js` 的 `updateApiCacheData`（只換 data、保留 timestamp）與
`syncLotteryCategoryCache(view, { keepTimestamp })` 是為了同一件事而存在：
首頁清單 cache 的 15 分鐘 TTL 必須從「最後一次真正 fetch」起算。

**Why**：`setApiCache` 會重設 timestamp。高頻彩（keno）每 5 分鐘換一期，換期時若走
`setApiCache` 同步 cache，TTL 就被無限往後推、永遠不會過期 ——
`hasValidLotteryCategoryCache()` 恆為 true，任何依賴 TTL 判斷「該不該重抓」的機制都會失效。
但完全不同步也不行：cache 內容會停在換期前的期號，之後 cache 命中會把畫面倒退回舊期。
所以拆成兩個語意：真的重新 fetch → `setApiCache`；只是換期 → `keepTimestamp`。

**How to apply**：新增任何「不是重新 fetch 整份清單、但會改動 `lotteryByCategory`」的更新路徑時，
同步 cache 一律帶 `keepTimestamp: true`。另外要記得 TTL 是**被動門檻不是排程器** ——
過期不會自己觸發任何事，只有 `loadLotteryCategories` 被呼叫時才會檢查，
所以要靠 TTL 驅動更新就必須另外有東西定期去問（見 [[lottery-home-card-refresh-ib404]]）。
