# Finance Dashboard Access Agent

A Copilot Studio agent that performs real work: collects a finance-dashboard access request, triggers a Power Automate approval, simulates granting access on approval, posts a summary to Teams, and replies to the user with the outcome.

This repository is a **portfolio / reproducibility** package for an agent + actions demo that runs on a free Microsoft developer environment.

## What it demonstrates
- Copilot Studio topic → Power Automate action
- Approval with approve / reject branching
- Side effect (simulated access grant + Teams channel summary)
- Measurable workflow outcome returned to the user
- Free-environment reproducibility (M365 Developer Program + Power Apps Developer Plan / trial)

## Demo video
> **TODO:** Replace with the published recording URL after you film the walkthrough.

`VIDEO_URL_PLACEHOLDER` — unlisted YouTube, Microsoft Stream, Loom, or similar.

## Naming conventions
| Artifact | Name |
| --- | --- |
| Agent | `Finance Dashboard Access Agent` |
| Flow | `Request Finance Dashboard Access` |
| Solution | `FinanceDashboardAccessAgent` |
| Teams team | `Portfolio Demos` |
| Teams channel | `Finance Access Requests` |

## Prerequisites
1. Microsoft 365 Developer Program tenant (or equivalent sandbox).
2. Power Apps Developer Plan or Power Platform trial with a **developer environment** (Dataverse + Copilot Studio + Power Automate).
3. Teams team / channel: `Portfolio Demos` / `Finance Access Requests`.
4. Power Platform CLI (`pac`) for pack / unpack ([install](https://learn.microsoft.com/power-platform/developer/cli/introduction)).
5. Permissions to create approvals, post to the Teams channel, and (optional) write to SharePoint or Dataverse for the simulated grant.

## Environment-specific values (placeholders — reconfigure after import)
Do **not** commit real secrets. After import, rebind connections and fill these in your environment:

| Placeholder | Purpose | Example shape (not real values) |
| --- | --- | --- |
| `ENV_URL_PLACEHOLDER` | Developer environment URL | `https://orgxxxxxxxx.crm.dynamics.com` |
| `APPROVER_UPN_PLACEHOLDER` | Approval assignee | `you@yourtenant.onmicrosoft.com` |
| `TEAMS_TEAM_PLACEHOLDER` | Team display name | `Portfolio Demos` |
| `TEAMS_CHANNEL_PLACEHOLDER` | Channel display name | `Finance Access Requests` |
| `ACCESS_LOG_TARGET_PLACEHOLDER` | SharePoint list **or** Dataverse table for simulated grant | List `FinanceDashboardAccessLog` / table logical name TBD |
| `CONNECTION_APPROVALS_PLACEHOLDER` | Approvals connection reference | Rebind in maker portal after import |
| `CONNECTION_TEAMS_PLACEHOLDER` | Teams connection reference | Rebind in maker portal after import |
| `CONNECTION_DATA_PLACEHOLDER` | SharePoint or Dataverse connection | Rebind in maker portal after import |

## Solution layout
Unpacked solution source lives under [`solution/`](./solution/). Until the live solution is exported, that folder holds structure notes only — see [`solution/README.md`](./solution/README.md).

Helper command notes: [`scripts/pac-notes.md`](./scripts/pac-notes.md).

### Unpack (after you export from your environment)
```bash
pac solution unpack --zipfile ./FinanceDashboardAccessAgent.zip --folder ./solution
```

### Pack (before import into another environment)
```bash
pac solution pack --folder ./solution --zipfile ./FinanceDashboardAccessAgent-packed.zip
```

Import the packed zip via **Solutions → Import** in the target developer environment, then rebind all connection references.

## Build order (after free plan activation)
1. Create / confirm developer environment.
2. Build flow `Request Finance Dashboard Access`.
3. Build agent `Finance Dashboard Access Agent` and call the flow from a topic.
4. End-to-end test (approve and reject).
5. Record the 5–8 minute demo; put the URL above.
6. Add components to unmanaged solution `FinanceDashboardAccessAgent`, export, unpack into `./solution`, commit.

Project planning docs for this demo live in the companion project store (`docs/project-context.md`, checklist, build guide, demo script) — not duplicated here in full.

## License
See [LICENSE](./LICENSE).
