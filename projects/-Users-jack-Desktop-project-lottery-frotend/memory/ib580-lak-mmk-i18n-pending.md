---
name: ib580-lak-mmk-i18n-pending
description: IB-580 lo/my 語系：12/04 已 commit 1dc5e2d（未 push），結論與待確認清單在計畫檔
metadata:
  node_type: memory
  type: project
  originSessionId: dcc3c6b4-714f-4255-bae6-ca38417ba7b5
  modified: 2026-12-10T06:20:40.730Z
---

IB-580（新增幣別對應語系）先做 LAK→`lo`、MMK→`my`。2026-12-04 狀態：
- 已 commit `1dc5e2d`（訊息格式 `feat: [IB-580] ...`）（branch feature/IB-lotto-new，newGames worktree），**未 push**。MR 筆記已追加到 `plans/IB-lotto/mr/feature-IB-lotto-new.md`。
- 結論和「沒做／待確認」表格寫在計畫檔 `plans/IB-lotto/jira-ib-580-lak-mmk-i18n.md` 最後的「實作結果」段，接續時先看那裡。
- 翻譯詞彙表：`plans/IB-lotto/ib580-glossary-lo-my.md`（含第二輪定案、待母語者確認項）。
- rules 圖片盤點 Claude Doc：https://claude.ai/artifact/X6hca2jooYCN8hyor3wTan（12/04 改寫成給設計的版本：示意圖、四語對照、文字/彩種名稱表、國旗 icon、規格；5 項待確認都附預設做法。遵守 [[artifact-comments-wait-for-go]]）。
- 2026-12-10（IB-611）：設計交了本地 webp 12 組的 lo/my 圖（46 張）和國旗。S3 的 17 組和全部 th 版還沒交。同日 Jack 決定規則圖改成 `rules/{desktop,mobile}/<彩種代碼>/<語系>.webp`，之後新圖都照這個放。圖、國旗、分資料夾已 commit `f5aa203`（標題用 `feat: [IB-580] ...`，IB-611 的圖也算在 IB-580 底下；未 push）。S3 的 35 張 png 已由 Jack 跑腳本下載到 `rules/{desktop,mobile}/<彩種>/en.png`（27 MB，未引用、不要 commit；這個 session 下載 S3 會被權限擋，要請 Jack 自己跑）。V3（`infomation/IB-611_rules_allv3`）補齊 th 與 en webp，四語 rules 全部改本地、不再用 S3，已 commit `09bd771`（未 push）；en.png 已由 Jack 刪除。規則圖這條已完成，剩下的待辦看計畫檔待確認表。
- 坑：`toLocaleString('my')` 會出緬甸數字；Chrome 桌機沒有 lo/my ICU 資料（Intl 退回瀏覽器語言）→ 用自建 `src/utils/localeNames.js`。
- 坑：我的 sandbox 讀不到 `.env.*`，自己開的 dev server 沒彩種資料；實測要請 Jack 開（泰國站 5174、PH 站 5555）。
- Thai Fast KU：下注頁要 `?thaiFastDesign=ku`；但 KU 精簡注單（下注確認、注單詳情）是預設開啟，裡面 28 處 `word()` 在 lo/my 顯示英文——最優先的待辦。

**How to apply:** 接續 IB-580 時先讀計畫檔最後的待確認表；動 Thai Fast 時遵守 [[thai-fast-changes-scoped]]。
