---
name: ph2d-1d-exact-normal-position-bug
description: PH 2D 1D Exact Normal 送單位置一律 0 的 bug：12/23 已修並 commit 8fd3779（未 push、無單號）；剩後端查線上注單
metadata:
  node_type: memory
  type: project
  originSessionId: 1539e90f-2c72-45cb-ab54-5f78e0c5c917
  modified: 2026-12-23T08:44:15.708Z
---

2026-12-23（使用者提示 Regular / Normal 選 1st、2nd 會有差異）：PH 2D 的 1D Exact Normal，2nd zone 也送成 `0,xx`；Regular 正確。

- 原因：Normal 的號碼沒有 positionLabel，getPositionIndex 找不到就回 0。
- commit 8fd3779（fix/IB-Bugs，未 push，沒有單號）一起包了：Normal 補 positionLabel、Ticket Detail 的 1D_EXACT 解析、Close/Half 表的位置名稱、getPositionIndex 找不到改成擋單（i18n `bet-position-missing`，th/lo/my 是自行翻譯）。測試細節在 MR 筆記。
- git 追查（12/23）：線上從第一次上 main（f11e057，2026-07-09）就有這個 bug；起因是 188eec5（7/1）改成用 BetSummary 的原始 payload 送單。8/14 b69594d 只補了 Regular。後端查影響注單可從 7/9 起算。
- 還沒處理：
  - 線上已用 Normal 下的 2nd zone 注單可能被當 1st 結算，要後端查（程式碼已在 main）。
  - 非 PH 版 Stock 1D_POSITION 前綴 0＝Thousand 是否跟後端一致，未確認。
  - Nikkei 1D 分頁有兩個「Random」，只是觀察到，沒查。
  - staging 誤下的 #24849 未取消（見 [[ph-bet-endpoint-intercept]]）。

**How to apply:** 使用者問起時，從上面的未處理項接著做；MR 用 [[gitlab-mr-notes-workflow]]。
