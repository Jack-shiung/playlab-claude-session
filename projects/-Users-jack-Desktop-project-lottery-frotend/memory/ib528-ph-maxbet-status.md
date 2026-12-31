---
name: ib528-ph-maxbet-status
description: IB-528 PH maxBet 上限 12/17 已 commit 6f5ea5b（fix/IB-Bugs，未 push）；殘留問題記在 MR 筆記
metadata:
  node_type: memory
  type: project
  originSessionId: fb81bd73-13bd-4dad-9990-ff31cadc9365
  modified: 2026-12-17T02:52:27.917Z
---

2026-12-17：IB-528（PH 4D/3D/2D/1D、魚蝦蟹金額欄位擋 maxBet）commit `6f5ea5b` 在 `fix/IB-Bugs`，尚未 push。
測試結果與未修項目（中：摘要 Stake 欄和購物車批次欄的上限不同；低：+/- 浮點誤差等）都在 `plans/IB-lotto/mr/fix-IB-Bugs.md`，計畫在 `plans/IB-lotto/jira-ib-528-ph-max-bet-input.md`。
手機購物車抽屜和實際送單的 payload 都還沒測。

**Why:** 下次接續 IB-528 或開 MR 時要知道哪些還沒驗證、哪些是刻意不修的。
**How to apply:** 開 MR 前提醒手機寬度還沒測；非 PH 版見 [[non-ph-maxbet-limit-pending]]。
