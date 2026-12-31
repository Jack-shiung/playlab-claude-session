---
name: project-crm323-missed-chat
description: CRM-323 Missed Chat Report FE implementation — files created and patterns used
metadata: 
  node_type: memory
  type: project
  originSessionId: 94531fe0-7769-4727-a600-2c9bccf2b9a1
---

CRM-323 [FE] Missed Chat Report was implemented on 2026-06-10.

**Why:** Jira subtask to build a new report page showing chats that went unanswered (missed), following design in `designPatten/NeraConnect.html` (`#view-missed` section).

**Files created:**
- `src/views/missedChatReport/index.vue` — main report view
- `src/views/missedChatReport/components/MissedLineChart.vue` — ECharts line chart (daily trend)
- `src/views/missedChatReport/components/MissedHeatMap.vue` — 24h × N-day heatmap (indigo scale)

**Files modified:**
- `src/api/report.js` — added `missedChatSearch` → `api/report/missedChat/search`
- `src/router/index.js` — added route `missed-chat-report` / name `missedChatReport` (MANAGER + SUPER_ADMIN roles)

**How to apply:** When BE finishes the API, the FE is already wired up. Expected response shape documented in plan file at `/Users/jack/.claude/plans/jira-crm-323-purring-peacock.md`.
