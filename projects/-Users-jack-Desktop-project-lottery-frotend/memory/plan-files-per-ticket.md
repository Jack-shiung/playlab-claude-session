---
name: plan-files-per-ticket
description: Plan mode 給的固定檔名會被重複使用；每份計畫都要依單號／任務另存到 plans/IB-lotto/，不可讓舊計畫被覆蓋就消失
metadata:
  node_type: memory
  type: feedback
  originSessionId: b2b83403-2842-42b3-8255-7fe5fb27fa8b
  modified: 2026-11-02T09:35:37.503Z
---

Plan mode 會一直指派同一個檔案（例如 `~/.claude/plans/jira-ib-431-precious-harp.md`），每次開新計畫都直接覆蓋，舊計畫就不見了。Jack 要求每份計畫都依單號或任務名稱另存。

**Why:** 2026-11-02 IB-543 和 STOMP client 的計畫都被後來的計畫覆蓋，事後要從對話內容才救得回來。

**How to apply:**
- 計畫存到 `/Users/jack/Desktop/project/plans/IB-lotto/`，檔名用 `jira-ib-xxx-<slug>.md`；沒有單號的用任務名稱，例如 `stomp-client.md`。
- 進 plan mode、準備寫系統指派的檔案之前，先看它裡面是不是舊計畫。是的話，確認 `plans/IB-lotto/` 已經有一份；沒有就先另存再覆蓋。plan mode 期間不能寫別的檔案，就在離開 plan mode 後第一件事補存，並告訴 Jack。
- 計畫定稿（ExitPlanMode 被核准，或 Jack 說先不做）之後，立刻把它另存成單號檔名，不要等 Jack 提醒。
- `plans/IB-lotto/` 要在額外工作目錄裡 sandbox 才能寫入；被擋就請 Jack `/add-dir`，不要繞過 sandbox。見 [[jack-no-sandbox-bypass]]。
