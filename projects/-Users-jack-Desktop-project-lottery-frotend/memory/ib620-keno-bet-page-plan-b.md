---
name: ib620-keno-bet-page-plan-b
description: IB-620 PH Keno 下注頁改版（方案 B＋動畫 A）12/24 commit 22944b0、134b4f9 未 push；刻度軸範圍待 PM 確認、FanTan 未測
metadata:
  node_type: memory
  type: project
  originSessionId: 80afb3af-d82b-423a-ad5a-94163a4fbc54
  modified: 2026-12-24T08:17:44.859Z
---

IB-620（PH Keno Combinations 下注頁優化）2026-12-24 依計畫做完、Playwright 實測 PC 1440／手機 390 過，12/24 commit 22944b0（UI）＋134b4f9（非 Turbo KENO 走 WS＋docs），**未 push**，MR 筆記已補（同 worktree 還有 Jack 自己改的 .gitignore、router/index.vue，不要一起 commit）。計畫檔：plans/IB-lotto/jira-ib-620-keno-bet-page-plan-b.md。

Jack 的決定：方案 B 定案（不再問 PM）；五行圖示沿用現有 webp，新圖之後再換；動畫用 A 元素特效；Set all bets to 另做 Keno 專用 −／＋10 步進，不改 bet-summary 原本 stake 輸入框。

同一批還修了 Jack 回報的換期 bug（改版前就有）：換期時 selectedGame 重算成同 id 新物件，watch 清了購物車但注區選取沒清；改成同 id 時多送 clear-all（ph/index.vue watch(selectedGame)）。PC 實測過，手機沒測。
五行脈衝／Latest 小標改用上期期號（kenoLatestDrawKey）判斷新的一期，不看 won 的上升沿：同元素連開時 won 一直是 true，等開獎的 isAwaitingDrawWindow 在 computed 裡用 Date.now() 也不會自己重算，舊寫法不會重播。
Jack 要求封盤後拿掉上期 Latest：ph/index.vue 在 betEndTime 用 timer 記下當下期號（kenoHiddenDrawKey），期號沒換就藏 Latest／呼吸／刻度軸落點，新結果進來才放出來。實測 Turbo 1M：新期開始後結果約晚 1.5 秒才到，這段也維持藏著。
Jack 要求動畫不要 infinite：五行呼吸光暈改成跑 3 次就停（約 7 秒），停在無光暈，之後只靠 Latest 小標辨識。不要再加任何 infinite 動畫（送單 loading 轉圈是原本就有的，不算）。
桌機一條式下注列已從 bet-summary.vue 抽成 keno/bet-bar.vue（純展示：props 進、update:stake/reset/confirm 出，scoped + :deep 改籌碼）；bet-summary 只留 kenoCompact 分支、確認彈窗和 chipSlotEl（computed 轉出子元件的 ref）。
中間尺寸照設計稿 PAGE-B-1024/768 用 container query（看注區寬度不看視窗）：options-box 是 keno-options container，≤939px 五行直式、≤709px Parlay 2×2；下注列 flex-wrap、各區 flex:none。769–1024 實測無重疊。
按鈕裡手動給的 :key 要加字串前綴（anim-、latest-）：純數字 animCount 會跟 Vue 自動給 v-if 的 key 0、1 撞號（Duplicate keys 警告）。
注區按鈕根元素要 isolation: isolate：徽章 z-index 4 會蓋過固定 header（z-index 2）。
刻度軸 Latest 落點不能用 v-if 拿掉（新節點不會跑 left transition）：element-axis.vue 用 shownMarker 保留節點，等開獎時加 is-hidden 淡出、不卸載。Jack 要每次新結果都從 left 0 滑到落點（含載入頁面）：淡出後 CSS 延遲 .2s 跳回 0；首次出現／總和變了用 is-snapping 先放 0、兩個 rAF 後設落點。

**Why:** 回來接手時要知道哪些已定、哪些還開著。
**How to apply:** i18n：Jack 定的規則是「只有畫面看得到的字進 i18n」；只給 aria-label 用的 -down／-up key 已刪，按鈕改用語言中立的 `−10`／`+10`。9 個看得到的 key（keno-hint-*、keno-latest、keno-chip-per-tap、keno-set-all-bets-to）12/24 已補 th/lo/my（我翻的，未給母語者校對），1440／1024 實測不爆版。剩下的：五行刻度軸是否在範圍內待 PM 確認；FanTan 下注列沒實測（只靠程式分流）。commit 標題用 `feat: [IB-620] ...`，見 [[commit-message-ticket-prefix]]、[[gitlab-mr-notes-workflow]]。
