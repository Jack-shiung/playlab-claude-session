---
name: browser-tests-use-playwright
description: 實測（dev server 上驗證功能）一律用 Playwright MCP，不用 Claude in Chrome
metadata:
  node_type: memory
  type: feedback
  originSessionId: fb81bd73-13bd-4dad-9990-ff31cadc9365
  modified: 2026-12-17T06:24:47.143Z
---

之後的瀏覽器實測都用 Playwright（mcp__playwright__*）執行，不要用 Claude in Chrome。

**Why:** 2026-12-17 Jack 在 IB-280 修正後明確指示「之後測試都開 playwright 執行」。當時用 Chrome 測，視窗是全螢幕、resize_window 無效，手機寬度（購物車抽屜）一直測不到；Playwright 可以直接 browser_resize。

**How to apply:** 驗證 localhost dev server（PH 預設 5555 port）時，用 Playwright 開瀏覽器、需要手機寬度就 browser_resize（例如 393×852）。

登入方式：這個 app 沒有帳密登入，是網址帶 `?tc=<token>&stylename=JJ_TT&lang=lo` 進首頁，App.vue 首次載入只讀 `window.location.search`（localStorage 的 `urlParams` 只在 401 reLogin 時才用）。所以要直接 navigate 帶參數的網址，不是只寫 localStorage。tc 由 Jack 提供，不要寫進 repo 或記憶。

2026-12-17 Jack 選 local scope：`~/.claude.json` 的 `projects["/Users/jack/Desktop/project/lottery-frotend"].mcpServers.playwright` 加 `--user-data-dir /Users/jack/.playwright-mcp/lottery-frotend`（放 repo 外，主 repo 的 .gitignore 沒排除 .playwright-mcp）。user scope 的 playwright 維持沒有 profile 的原狀。

實測發現：worktree（如 temp/newGames）讀的是主 repo 的 project 設定，不是自己路徑的那份，所以 worktree 不用另外加；也代表主 repo 和 worktree 共用同一個 profile，兩個 session 同時開 Playwright 會搶 profile 鎖。12/17 重啟後已在這個 profile 用 tc 登入成功（JJ_TT）。若 token 過期（首頁沒有餘額、分類顯示 No Items）就請 Jack 給新的 tc。

Playwright 截圖只能存到 repo 底下（allowed roots），存完要 mv 到 `plans/IB-lotto/mr/<branch>/`，不要留在 repo。測試結果照 [[gitlab-mr-notes-workflow]] 寫進 MR 筆記。
