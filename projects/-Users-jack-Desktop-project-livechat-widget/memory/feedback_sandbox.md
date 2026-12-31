---
name: feedback-sandbox
description: Never disable sandbox or use dangerouslyDisableSandbox; report permission issues to user instead
metadata: 
  node_type: memory
  type: feedback
  originSessionId: e47b386f-f93b-4658-af25-bfd8e3d90d4b
---

Never use `dangerouslyDisableSandbox: true` and never disable the sandbox under any circumstances.

**Why:** User explicitly requested this — they want to be informed of permission issues rather than have them silently bypassed.

**How to apply:** If a command fails due to sandbox restrictions, stop and tell the user what was blocked and why, instead of retrying with sandbox disabled.
