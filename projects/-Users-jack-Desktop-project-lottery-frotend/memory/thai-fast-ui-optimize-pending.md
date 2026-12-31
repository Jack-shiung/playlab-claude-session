---
name: thai-fast-ui-optimize-pending
description: 11/27 狀態：Thai Fast UI 優化 O1–O24 除 O21／O22（暫停）外都做完，已全部 push（0759b92）；還有幾項待 Jack 確認
metadata:
  node_type: memory
  type: project
  originSessionId: acd5fb5c-acf3-40c5-ac43-a7c57e2268fb
  modified: 2026-12-09T06:55:29.390Z
---

2026-11-27 `feature/thai-fast-lottery`（worktree `temp/newGames`）的狀態：

**設計稿（artifact R6EmLBjCEQuuHCSKe19Xxr，24 項）**
- 除了 O21、O22 暫停，其他都做完了。
- O6 照 PM 的做法：賠率卡只顯示目前分頁，沒有收合，跟設計稿不同。
- O23 格數照設計稿：只勾 Last 2 Top 時只有 2 格，跟舊版、KU 不同。
- O18 用 A 案：同一次加入的注共用一個 `ticket.source` 物件，store 沒改。
- 計劃和進度：`plans/IB-lotto/thai-fast-ui-optimize.md`（第 1–4 批）、`thai-fast-ui-optimize-phase2.md`（第 5 批之後）。
- artifact 的首頁已經換成模擬站，看不到總覽頁；建議清單要從 `review/tfopt/tfopt.json` 讀。

**已全部 push**：11/27 remote 已到 0759b92。以下是 11/27 這一輪的 commit：
- 03f6d96：第 5 批（O13、O19、O20 ①）
- 89ccb71：O17 包號
- 1d144ed：O23 Numpad
- 546f749：號碼表切到 4D 時改顯示 Auto sets
- 26c2d9b：O24 icon
- 943ada5：O20
- 0759b92：O18 注單卡

**push 由 Jack 自己做**：專案 deny 了 `Bash(git push *)`，被擋時不要用任何形式繞過。GitLab 要開公司 VPN。

**待 Jack／PM 確認**
- 泰文草稿，在 th.js 標「待確認翻譯」：O7、O12、O13、O17 的 `tf-bulk-*`、O18 的 `tf-slip-*`、O20 的 `tf-hundreds`
- 設計師要更新 O6
- O21／O22 要不要做
- 手機上／下注區分頁高度 32px
- **規則排版範圍：12/03 已用 A 案修好（54d0001）**，拿掉 4 個 v-else 上的 class，reading.css 不動。以下是當時的分析：d7367ab 在 `components/rule/index.vue`、`views/rule/index.vue`、`info-popup/index.vue` 三處的 `v-else`（非快速泰彩）加了 `lottery-rules-prose`，全域 `src/components/rule/reading.css` 因此套到所有彩種。會壞的：`ul.rate-content__list`（en/th 70、PH 18）和 PH `ul.number-list`（144）的編號被 `.lottery-rules-prose ul { list-style: disc }` 蓋成圓點；其他是外觀改版（section 卡片、h1、文字色、連結藍色）。`.tf-*` 只影響快速泰彩，沒問題。PM 回覆後二選一：A（建議）拿掉三處 v-else 的 class，快速泰彩改用 `tf-rules-prose` 或 `.tf-rule-guide .lottery-rules-prose`；B 全站改版但補回 decimal 編號。還沒改 code。
- **THAI_LOTTO 歷史頁被改成卡片（12/01 已改 code，未 commit、未實測）**：修法＝歷史元件 intro／卡片條件改 `isThaiFast`、`isThaiHistory` 只認快速泰彩、補回手機 table CSS；`lottery-history--thai` class 仍綁 `isThaiLotto`。待 Jack 實測 THAI_LOTTO／快速泰彩 × History 頁／info-popup × 桌機／手機。原因：d7367ab 把 `ThaiResultCard` 卡片版面掛在 `components/lottery/history/index.vue` 的 `isThaiLotto`（= THAI_LOTTO || 快速泰彩）上，第 2、4、34 行；連帶 intro（Draw results／說明句／N results loaded）也出現。`views/history/index.vue` 的 `isThaiHistory` 也含 THAI_LOTTO（多一圈邊框、overflow-x visible）。舊的手機 table 規則 `.lottery-history--thai :deep(.base-data-table__row)`（column-gap 0、12px）在分支裡被刪了，改回 table 要補回。影響：History 頁和 info-popup 的歷史分頁。Award 頁、`lottery-display.js` 的 THAI_LOTTO 條件只是多加快速泰彩，THAI_LOTTO 本身沒變。批次 5 計畫把 THAI_LOTTO 卡片當成「原樣」，所以當時沒抓到。**12/01 已修好並 commit `48558ff`（還沒 push）**：intro／卡片改用 isThaiFast、view 的 isThaiHistory 只含快速泰彩、補回手機 table 規則。已 review＋瀏覽器驗證：THAI_LOTTO 回到表格、快速泰彩仍是卡片。

**Reverse（11/27 確認）**：快速泰彩預設版面的號碼分頁選不到 Reverse 玩法。`entry-modes.vue` 會濾掉有 icon 的玩法，跟 KU 一樣。唯一的反轉入口是 Type numbers 的「Reverse numbers」小工具（123 → 6 種排列），實測正常。號碼表、Auto sets、包號裡處理 Reverse 的程式目前用不到，不用測。舊待辦的「手機版整體檢查」已結案。

**11/30 進度**：已 commit `6a35888`（O24 卡片插圖）、`57f9452`（O21／O22），還沒 push。O21 review 的兩個 low 沒修：注單快滿 3000 時，沒加進去的號碼也會跟著從待加入清掉；type-2／3up 還有用不到的舊快速泰彩分支。
- O21／O22 已實作並驗證。在注單的項目可以再選，Add 時由 store 提示重複，不畫外框。
- O24 卡片插圖：設計給的 webp（`temp/export_2026-11-30T02_34_02-968Z/`，30sec／1min／1_5min）已經換進 `public/static/images/lottery/THAI_FAST_{30S,1M,90S}.webp`，首頁卡片確認正常。分類圖示 `static/images/category/THAI_FAST.webp` 沒換。

**12/01 設計稿更新（版本 1796090960-d687）**：O1–O25 內容跟 11/30 那版相同。新增的 O26–O33 都是開獎歷史頁。還沒做的有：
- O1：手機改回下拉
- O9：玩法列頁籤 36px
- O20 ②：手機輸入方式按鈕同 PC 樣式
- O25：輸入框高度。手機的數量顯示等 Jack 決定
- O26–O33：歷史頁。歷史元件 `components/lottery/history` 也用在正式泰彩和遊戲頁 Info 彈窗，要用 isThaiFast 分流。O27–O32 只改 views/history，O26／O33 連彈窗一起改。
- O32 的總期數、O29 的新期數偵測，要先確認 API 有沒有提供。
- **12/02 設計稿再更新（版本 1796105436-b8aa，副本在 session scratchpad `artifact-1796105436/`）**：O1–O25 沒變。新增 O34「歷史頁字級對齊站台 12/14/16/18/20/24」，連帶 O26–O33 的字級 13→14、11→12，O31 號碼 15→18（手機 16）、頭獎 22→24，O32 Showing 13→12。O27 改成 Award 圖示「所有彩種的歷史頁一起改」（設計 patch C16，全站共用），和我們只改快速泰彩的做法衝突，待 Jack 決定。
- **12/01 PENDING（Jack 切分支處理急件，先暫停）**：第 2 批（O26、O27、O28、O33）已實作，build、review、畫面驗收都過，Jack 自己做了 WIP commit `a11b34c temp`（未 push；`0a123bc` 已 push，`48558ff` 未 push）。恢復時先修 M1／L2／L3／L5＋nit，再請 Jack 確認 4 個決定，才 commit。完整清單在 `plans/IB-lotto/thai-fast-ui-optimize-phase2.md` 最後一節「12/01 開獎歷史頁」。O27 路由連動對所有彩種生效。staging 後端不理 `nth`，要問後端。**12/02 更新**：Jack 09:38 把 branch reset 回 `48558ff`，`a11b34c temp` 已不在 branch 上，第 2 批＋M1／L2／L3／L5／nit 修正全部是未 commit 的 worktree 變更（內容等於 a11b34c 加修正）。修正還沒在瀏覽器驗證（5174 當時是 PH 模式）。**12/02 已驗證並 commit `113a4b8`**（第 2 批＋M1／L2／L3／L5＋O34＋O27 全站 Award 圖示＋review 修正），未 push。Round No. 搜尋無效確認是後端忽略 `nth`（前端請求正確），Jack 知道、待後端。下一步：第 3 批 O29–O32。12/02 另 commit `a4c0339`：快速泰彩歷史 Load more 依期別 id 去重（新開一期會讓下一頁和清單結尾重疊）；Jack 同意後 `584b902` 改成全站（YK5 實測重現並修好），都未 push。
- 12/01 第 1 批（O1、O9、O20 ②、O25）照設計稿實作完：已驗證、review 通過，commit `0a123bc`，還沒 push。O25 手機隱藏 Numbers 膠囊，Add 鈕寫實際注數。注數用 `grid-selection.js` 的 `createAddEntryCounter` 算，照 setBettingList 的規則，號碼表的 Add 也共用。

**12/03 staging 全面比對**：設計稿 75 畫面對 staging（e020b39），報告在 `plans/IB-lotto/thai-fast-staging-check-2026-12-03.md`。
- 6 項待修 12/03 都已修並 commit：bd4b94b（O12）、085e3b7（O20）、0de9a4f（O10／O14）、385714f（手機 Enter Price 注數徽章，Jack 決定全站做）。還沒 push。staging 部署後要重比 11 個畫面，通過再按確認。
- Run 和 2-Sided 的 PC 動作列：設計圖跟 O22 規格不一致。
- TF-U01 已在設計稿按確認，O6 已留言給設計師。

**H01／H02（O29–O32）12/09 已做完並 commit 3167c60，已 push、staging 已部署並驗證通過，設計稿 TF-H01／H02 已按確認（共 61 個畫面已確認）**：12/09 設計稿的 O30 改成每期附日期、不做群組，所以清單維持所有天數。待 staging 部署後比對 H01／H02 再按確認。以下是 12/03 暫停時的紀錄：
- 卡在一個決定：沒選日期時，清單要預設只看今天（符合設計稿的「Today · 日期」「earliest draw of the day」），還是維持載入全部天數。
- API `listLotteryPeriodHistory` 的 pagination 有 total（不篩日期時 27496）。歷史頁沒有推播，O29 要靠輪詢第一頁。
- 範圍只到 views/history（.tf-hp），遊戲內 History 彈窗維持卡片。還沒改 code。

**已知、先不動**：Straight Set 加的號碼在 Last 2／3／4 Top 號碼表不亮，單點會跳重複提示。

**11/27 已驗證**：PH（port 5555）的 Lucky 按鈕沒有套到任何快速泰彩樣式；手機封盤提示卡正常；O8 遊戲區的焦點框都正常。

**新發現、還沒修（低～中）**：每次換期注區重建（封盤 inert 也會），鍵盤焦點都會掉回 body。用鍵盤的人每 30 秒到 1.5 分鐘就要從頭 Tab。這是原本就有的行為，不是 O1–O24 造成的。Jack 11/27 決定不修。

**Why:** 隔天接手時不用重新整理狀態。

**How to apply:** 開工先跟 Jack 確認要不要 push、上面幾項怎麼處理，實際狀態以 `git log` 為準。相關規則見 [[thai-fast-changes-scoped]]、[[jack-no-sandbox-bypass]]、[[pinia-persist-not-active]]。
