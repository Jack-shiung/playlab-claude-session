---
name: jack-review-wants-residual-findings
description: Jack 要 code review 指出「還沒修好的殘留問題」，不是確認已修的部分
metadata: 
  node_type: memory
  type: feedback
  originSessionId: a9c183f3-c0f9-4bb5-9cb9-5c0e27ffa6f7
  modified: 2026-09-11T07:21:00.661Z
---

Jack 會把 commit hash 丟過來說「檢視有沒有邏輯上的問題」，改完之後再丟一次
「重新驗證 <hash>」。他要的是**這一版還剩下什麼問題**。

**Why**：他把 review 當成收斂缺陷的工具。複述已經修好的部分對他沒有價值，
而漏掉的殘留問題會直接變成 QA 退件。

**How to apply**：用嚴重度排序（🔴 會壞掉 / 🟡 條件性 / 🟢 清理），每一條給出
「具體觸發情境 → 實際後果」，不要只說「這樣寫不好」。重新驗證時要逐條列出上一輪
findings 的狀態（已修 / 修一半 / 未處理），並且**重新評估殘留項的嚴重度** ——
有一次重看才發現殘留的觸發條件比原先估計的常見得多（動態 category 如 CLOSING_SOON
放隔夜後必然變空），那次的重估比原本的 review 更有用。
順帶一提他會接受「超出提問範圍的相鄰缺陷」，但要標示清楚是額外發現。
相關：[[jack-prefers-analysis-before-code]]
