---
name: ib629-stock-rule-urls
description: IB-629 股票規則改開獎 URL：12/30 只換網址，commit ea9ee00 未 push，截圖與 PH Lotto 連結刻意不做
metadata:
  node_type: memory
  type: project
  originSessionId: d6a1c046-afd5-44ec-a9c6-710d09cb141f
  modified: 2026-12-30T05:29:05.440Z
---

IB-629（股票规则-改开奖url）2026-12-30 依 Jack 決定「依需求單只換 url」：
- 只改 `src/i18n/locales/rules/{en,th,lo,my}.js` 與 `rules/ph/*.js` 的網址；subagent review＋node 載入比對通過，commit ea9ee00（12/30 已 push），MR 筆記已追加、MR 描述已產（標 Draft，因有中等級待確認項）。
- 刻意不做：13 個股票彩種的教學截圖（public/static/images/rules/{desktop,mobile}/<CODE>/<lang>.webp）仍是舊來源網站畫面；PH 2D/3D/4D/6D Lotto 規則本來就沒有結果段落，單上的 lottopcso/3dresulttoday 連結沒加（加的話 Turbo 會透過 createPhTurboRule 繼承，要排除）。
- KOREA 網址照單保留 `#1be3686e…` hash。
- `src/i18n/locales/th.js` 的舊 key `'หุ้นอียิปต์'` 沒被引用，沒動。
- 待 PM／後端確認：截圖畫的 2D BOTTOM 取自漲跌點數小數，新來源（FRED、Yahoo history）可能看不到漲跌點數。

**Why:** 需求單只寫換連結，其餘牽涉文案與設計。
**How to apply:** 回來處理 IB-629 時先確認是否要補截圖或 PH Lotto 連結，commit 用 [[commit-message-ticket-prefix]]，並走 [[gitlab-mr-notes-workflow]]。
