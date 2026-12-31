---
name: ib624-stock-position-label
description: IB-624 PH Stock 1D Position 注單明細位置名稱：12/23 改成依 lotteryCode 對照、已實測、未 commit；不打 getLotteryDetailByPeriod
metadata:
  node_type: memory
  type: project
  originSessionId: 1539e90f-2c72-45cb-ab54-5f78e0c5c917
  modified: 2026-12-23T06:35:34.351Z
---

IB-624（PH 模式 Ticket Detail 把 Stock 的 1D Position 標成 Thousands/Hundreds）2026-12-23 在 newGames worktree（fix/IB-Bugs）改完、Playwright 實測過，**commit 900c190，未 push**，MR 筆記已寫進 plans/IB-lotto/mr/fix-IB-Bugs.md。

- 定案做法：依彩種代碼對照。`playStyleMapping.js` 新增 `getPhModeOneDigitPositionLabels(lotteryCode)`：在 TWO_DIGIT_STOCK 名單內或代碼以 `_STOCK` 結尾 → Tens/Ones，其他非 PH 彩 → Thousands…Ones；card.vue 用它，位置名稱也補了 t()。只改 card.vue 和 playStyleMapping.js。
- 為什麼不打 API：一開始做過「明細頁打 getLotteryDetailByPeriod 共用下注頁 getLottoModel」，subagent review 指出空 playStyleResList／彩種被關（300046）時 4D 外部彩會退步、頁面要等第二支 API。使用者問能否只用 getBetDetail 判斷，確認注單只有 lotteryCode 可用，選了代碼對照。
- staging PH 目前有 1D Position 的非 PH 彩只有 Stock 和 4D 外部彩，沒有 3D/6D。
- review 列的既有問題沒處理：PH 2D 的 1D_EXACT 明細顯示原始「0,04」、getBetDetail 沒 try/catch 會一直轉圈、PH Close/Half 表 1D_POSITION 顯示原始值。
- worktree 裡另有不相干的 .gitignore、src/components/base/router/index.vue 修改，commit 時不要帶進去。

**How to apply:** 已 commit；剩 push 和 MR（[[gitlab-mr-notes-workflow]]）。同一天發現的 PH 2D 1D Exact Normal 位置 bug 另見 [[ph2d-1d-exact-normal-position-bug]]。
