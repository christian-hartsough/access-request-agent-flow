# Build kit — paste-ready assets

Removes thinking/typing from the manual Power Automate + Copilot Studio build. Follow in order with the locked names in the root README.

**Start here on Windows:** [`RUNBOOK.md`](./RUNBOOK.md) — one linear Part A→G runbook (accounts → SharePoint → flow → agent → tests → OBS → pac/commit). Prefer that file so you never jump between docs. The files below are the same content split by topic.

| File | Purpose |
| --- | --- |
| [`RUNBOOK.md`](./RUNBOOK.md) | **Linear start-to-finish runbook (use this)** |
| [`flow-build-sheet.md`](./flow-build-sheet.md) | Trigger inputs, action titles, expressions, approve/reject branches |
| [`sharepoint-list-setup.md`](./sharepoint-list-setup.md) | List schema, PnP script, click path, Option C skip |
| [`create-finance-dashboard-access-log.ps1`](./create-finance-dashboard-access-log.ps1) | Runnable PnP list create script |
| [`copilot-topic.yaml`](./copilot-topic.yaml) | Topic YAML + click-by-click + agent text (verify in editor) |
| [`test-script.md`](./test-script.md) | Approve/reject inputs, expected outputs, troubleshooting |
| [`recording-kit.md`](./recording-kit.md) | Teleprompter, layout, OBS/Loom, 2-minute cut |
| [`post-build.md`](./post-build.md) | `pac` auth/export/unpack/pack + README video checklist |

No secrets, tenant IDs, real company names, or personal emails belong in these files — placeholders only.
