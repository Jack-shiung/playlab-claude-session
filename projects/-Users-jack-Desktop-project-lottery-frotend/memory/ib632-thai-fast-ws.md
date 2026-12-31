---
name: ib632-thai-fast-ws
description: IB-632 快速泰彩接 WS 換期：12/31 已實作、實測通過，未 commit；後端只推 PENDING_SETTLE/COMPLETED
metadata:
  node_type: memory
  type: project
  originSessionId: 80afb3af-d82b-423a-ad5a-94163a4fbc54
  modified: 2026-12-31T07:16:06.774Z
---

IB-632（Jack 一開始說成 IB-634，那張是後端後台賠率 bug）：快速泰彩 THAI_FAST_30S/1M/90S 加進 WS_PERIOD_LOTTERY_CODES（Jack 自己加的），WS 連著走 WS、沒連著照舊 API。

- 後端推播只有 PENDING_SETTLE（開獎後 0.4～2 秒，data 已帶完整結果）和 COMPLETED（約 7 秒），**沒有 PENDING_RESULT**；換期靠 PENDING_SETTLE 後再要下一期。
- Jack 選「先試試看」：遊戲頁倒數歸零就用 WS 要下一期（不等推播），換期帶 flag，result-strip 滾到 settle 拉回才停；開獎到可下注約 1 秒（改前 1.2～3 秒，瓶頸是 listHotNumber 約 0.8 秒）。
- 卡片／選單 scheduleThaiFastCatchUp：WS 模式延到 drawTime+10s 才打 API，hasNewerListPeriod 擋舊物件計時器。
- 首頁卡片滾球：只在 WS 模式（isWsPeriodUpdate）封盤後滾、換期停；Jack 要求「沒有 WS 原本 API 行為不改」，所以 hasNewerListPeriod 擋法也只在 WS 模式。泰彩模式的選單（panel／drawer）沒有號碼可滾，Jack 要的選單滾球沒做、待回覆；卡片封盤是否變灰底待 Jack 決定（ff032dd 刻意一直亮著）。
- Awaiting Draw 倒數：Jack 同意只在 WS 模式加、選單跟著變（getLotteryLabel 共用），已做已測。
- 反灰：Jack 要封盤到換期反灰（WS 模式才灰，API 照舊亮），isLotteryDisplayActive 改了，卡片封盤 bump displayVersion，已測。
- 12/31 已 commit e45caee（未 push），MR 筆記已寫；殘留低嚴重度 4 項在 MR 筆記。以下舊狀態僅供參考。
- 12/31 狀態：實測（遊戲頁、首頁、推播遺失 10 秒退 API、背景 70 秒、WS 斷線 API 模式）都通過，build 過；**未 commit、未 review**，等 Jack 說。

**Why:** 改動要限定快速泰彩，見 [[thai-fast-changes-scoped]]；flag 規則沿用 [[latest-result-pending-flag]]。
**How to apply:** 回來先確認要不要 review／commit；commit 標題用 `feat: [IB-632] ...`，排除 .gitignore、router/index.vue。
