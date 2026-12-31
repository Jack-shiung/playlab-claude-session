---
name: thai-fast-changes-scoped
description: Thai Fast 修正只能影響快速泰彩；共用的號碼表 / store 要用 isThaiFastLottery 分流
metadata:
  node_type: memory
  type: feedback
  originSessionId: acd5fb5c-acf3-40c5-ac43-a7c57e2268fb
  modified: 2026-11-27T05:34:07.852Z
---

修 Thai Fast（THAI_FAST_30S/1M/90S）的問題時，只能改到快速泰彩，其他彩種行為不能變。

**Why:** 號碼表元件（choose/type-1、type-2、type-3up）和 lottery store 的 setBettingList / removeBettingNumber / addRemoveNumberToChooseType 是所有彩種共用的，Jack 明確要求只動 fastThai。

**How to apply:** 改共用檔案時一律包在 `isThaiFastLottery(lotteryDetail)` 分支裡，舊彩種走原本的程式碼；能放進 Thai Fast 專用元件（thai-fast/、thai-fast-ku/）就放那裡。回報時說明其他彩種為什麼不受影響。Jack 不確定以後會不會全站跟進，所以邏輯寫成獨立 helper（例如 `src/views/game/thai-fast/grid-selection.js`），日後要套到其他彩種只需拿掉分流。

2026-11-27 再次要求：每個計劃項目除了確認只影響快速泰彩，還要附一段「如果未來要全站共用，該怎麼做」（拿掉哪個分流、樣式要搬去哪、哪些彩種行為會變）。
