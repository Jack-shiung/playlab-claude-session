---
name: rule-content-google-sheet
description: "PM 維護的 \"Rule content\" Google Sheet 是各彩種 rule 文案的來源,分頁與欄位對照"
metadata: 
  node_type: memory
  type: reference
  originSessionId: dc6f3338-7068-4858-bd71-874531a0d860
  modified: 2026-12-01T06:43:18.181Z
---

PM 維護的規則文案來源:Google Sheet「Rule content」
https://docs.google.com/spreadsheets/d/1N-i0iBz4ODUHlJoVYrXWOKflIxp-_EjdTjmP6Iy5Syg/

- 分頁:`PHL0901`(gid=1093956788)、`Rule text 1020`(IB-431 用,最新全彩種版)、`Thai`、`PHL0707`、`Thai Draw Time`、`Stock Holiday`。
- 欄位:A Category / B Lotto type / C lottery_code(不是每列都有填)/ D **Thai 站英文** / E **PH 站英文** / F 本次調整說明。
- 取用方式:sheet 非公開,curl 會 401。小量讀取可開 `.../gviz/tq?tqx=out:html&sheet=<分頁名>` 再用 javascript_tool 解析 `table tr`(會吃掉換行);要整表比對時請 Jack 下載 CSV(他願意,放在 `~/Desktop/project/temp/`)。
- D/E 對應 `src/i18n/locales/rules/en.js` / `rules/ph/en.js` 的 `<CODE>_RULE`(key 由 `${lotteryCode}_RULE` 串出,無對照表;無 code 的列要手動對應)。
- 泰文分頁 `Thai translation`(gid=357709737,IB-582 用):A Category / B Lotto type / C lottery_code / D Thai 站英文 / E **Thai 站泰文** / F PH 站英文 / G **PH 站泰文** / H 調整說明 / I 備註。G 欄對應 `rules/ph/th.js`;沒有 Turbo 的列。CSV 每格是純文字(段落以空行分隔、`•` 開頭為範例),同組彩種(4D/股票/KENO)內文相同,可直接套 factory。2026-12-01 已整份套進 ph/th.js;E 欄(Thai 站)尚未比對。
- sheet 本身常有錯字/殘留(`to18:30`、`UTC+8` 無空格、內部標記 `[2D_BOTTOM]`、複製錯標題),以 F 欄列出的變更為準,FanTan/FishPrawnCrab 段 code 版(IB-434 修過)比 sheet 新。
