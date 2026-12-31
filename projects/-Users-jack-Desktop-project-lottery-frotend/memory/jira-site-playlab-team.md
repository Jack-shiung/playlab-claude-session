---
name: jira-site-playlab-team
description: IB 專案的 Jira 在 playlab-team.atlassian.net，Atlassian MCP 要用這個 cloudId
metadata:
  node_type: memory
  type: reference
  originSessionId: 4028ccc9-e42e-438f-bfaf-1f4da0732801
  modified: 2026-12-01T06:25:05.985Z
---

IB-xxx 單號的 Jira 站台是 https://playlab-team.atlassian.net（cloudId `a3530d42-76e4-4ced-9a43-dd1681f8d100`）。
用 `playlab.atlassian.net` 會回 "Cloud id isn't explicitly granted"，不是沒權限，是站台猜錯。

**How to apply:** 讀 IB 單直接用上面的 cloudId 呼叫 getJiraIssue；拿不到時先跑 getAccessibleAtlassianResources 查，不要直接回報讀不到。
