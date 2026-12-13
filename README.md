# Finance Access Agent

Copilot Studio agent plus Power Automate flow for finance access requests.

This repository is a **portfolio / reproducibility** package: a user asks the agent for finance-dashboard access; the agent triggers a Power Automate approval; on approve the flow **simulates** a grant (SharePoint or Dataverse row — not live entitlement provisioning), posts a Teams summary, and the agent replies with the outcome.

There is **no live tenant** in this package yet. Import and run require your own Microsoft developer environment (see below).

**Repository:** [christian-hartsough/finance-access-agent](https://github.com/christian-hartsough/finance-access-agent)  
*(If that URL 404s, the rename may still be pending; current GitHub name may still be `finance-access-agent-_Copilot_Power-Automate`.)*

## What it does

| Step | Who | What |
| --- | --- | --- |
| 1 | User | Asks the agent for finance dashboard access |
| 2 | Copilot Studio agent | Collects request details and calls the cloud flow |
| 3 | Power Automate | Starts an approval (approve / reject) |
| 4a | Flow (approve) | **Simulates** grant (SharePoint list or Dataverse row), posts Teams summary, returns outcome |
| 4b | Flow (reject) | Posts Teams summary with rejection, returns outcome |
| 5 | Agent | Replies to the user with the workflow result |

Access grant is **simulated**. This demo does not provision real Entra / SharePoint / app entitlements.

## Architecture (no live UI)

```mermaid
flowchart LR
  U[User] --> A[Copilot Studio agent]
  A -->|trigger action| F[Power Automate flow]
  F --> AP{Approval}
  AP -->|Approve| G[Simulate grant<br/>SharePoint / Dataverse]
  AP -->|Reject| T[Teams channel post]
  G --> T
  T --> R[Outcome to agent]
  R --> A
  A --> U
```

Suggested trigger phrases: `I need access to the finance dashboard`, `Request finance dashboard access`.

## Naming conventions

| Artifact | Name |
| --- | --- |
| Agent | `Finance Dashboard Access Agent` |
| Flow | `Request Finance Dashboard Access` |
| Solution | `FinanceDashboardAccessAgent` (unique name may include publisher prefix) |
| Teams team | `Portfolio Demos` |
| Teams channel | `Finance Access Requests` |

## Prerequisites

1. Microsoft 365 Developer Program tenant (or equivalent sandbox).
2. Power Apps Developer Plan or Power Platform trial with a **developer environment** (Dataverse + Copilot Studio + Power Automate).
3. Teams team / channel: `Portfolio Demos` / `Finance Access Requests`.
4. Power Platform CLI (`pac`) for pack / unpack ([install](https://learn.microsoft.com/power-platform/developer/cli/introduction)).
5. Permissions to create approvals, post to the Teams channel, and (optional) write to SharePoint or Dataverse for the simulated grant.

## Build kit (paste-ready)

For the first live build in Power Automate and Copilot Studio, use the paste-ready assets under [`docs/build-kit/`](./docs/build-kit/) so you are not inventing action titles, expressions, or topic YAML on the fly.

**Prefer the linear runbook:** [`docs/build-kit/RUNBOOK.md`](./docs/build-kit/RUNBOOK.md) (Parts A–G, one action per step, copy-paste blocks). Topic-split files remain for reference:

| Doc | Use |
| --- | --- |
| [`docs/build-kit/RUNBOOK.md`](./docs/build-kit/RUNBOOK.md) | **Start-to-finish Windows runbook** |
| [`docs/build-kit/flow-build-sheet.md`](./docs/build-kit/flow-build-sheet.md) | Flow trigger inputs, action order/titles, expressions |
| [`docs/build-kit/sharepoint-list-setup.md`](./docs/build-kit/sharepoint-list-setup.md) | `FinanceDashboardAccessLog` schema, PnP, Option C |
| [`docs/build-kit/copilot-topic.yaml`](./docs/build-kit/copilot-topic.yaml) | Topic YAML + click-by-click + agent instructions |
| [`docs/build-kit/test-script.md`](./docs/build-kit/test-script.md) | Approve/reject test inputs and troubleshooting |
| [`docs/build-kit/recording-kit.md`](./docs/build-kit/recording-kit.md) | Teleprompter, window layout, 2-minute cut |
| [`docs/build-kit/post-build.md`](./docs/build-kit/post-build.md) | `pac` export/unpack/pack + README video checklist |

## How to import and run

Until a real solution export is committed under [`solution/`](./solution/), that folder is notes-only. You build once in a developer environment, export, unpack here, then pack/import elsewhere.

### A. First build (no zip in repo yet)

1. Create / confirm a developer environment.
2. Build flow `Request Finance Dashboard Access` using [`docs/build-kit/flow-build-sheet.md`](./docs/build-kit/flow-build-sheet.md) (approval → simulate grant → Teams post → return outcome).
3. Build agent `Finance Dashboard Access Agent` using [`docs/build-kit/copilot-topic.yaml`](./docs/build-kit/copilot-topic.yaml); call the flow from a topic.
4. End-to-end test with [`docs/build-kit/test-script.md`](./docs/build-kit/test-script.md): **approve** path and **reject** path.
5. Add components to unmanaged solution `FinanceDashboardAccessAgent`, use **Add required objects**, export unmanaged.
6. Unpack into `./solution` (prefer YAML / `modernflows` — see [`scripts/pac-notes.md`](./scripts/pac-notes.md) and [`docs/build-kit/post-build.md`](./docs/build-kit/post-build.md)), review the diff, commit.

Full import gotchas: [`docs/export-import.md`](./docs/export-import.md).

### B. Pack / import from this repo (after a real unpack)

**Only pack after** a real export has been unpacked into `./solution` (manifest present: `Other/Solution.xml` and/or `solutions/*/solution.yml`). Packing the current notes-only placeholder **is expected to fail**.

```bash
# Manifest / placeholder check (safe anytime)
bash ./scripts/check-solution-manifest.sh

# After a real unpack only:
pac solution pack --folder ./solution --zipfile ./FinanceDashboardAccessAgent-packed.zip
```

Then:

1. **Solutions → Import** the packed zip into the target developer environment.
2. Rebind Approvals, Teams, and SharePoint/Dataverse connections.
3. Rewire Teams / Copilot channels if missing; set approver UPN and simulated-grant target.
4. Smoke: agent phrase → approve **and** reject → Teams summary → agent reply.

### Environment placeholders (do not commit secrets)

| Placeholder | Purpose | Example shape (not real values) |
| --- | --- | --- |
| `ENV_URL_PLACEHOLDER` | Developer environment URL | `https://orgxxxxxxxx.crm.dynamics.com` |
| `APPROVER_UPN_PLACEHOLDER` | Approval assignee | `you@yourtenant.onmicrosoft.com` |
| `TEAMS_TEAM_PLACEHOLDER` | Team display name | `Portfolio Demos` |
| `TEAMS_CHANNEL_PLACEHOLDER` | Channel display name | `Finance Access Requests` |
| `ACCESS_LOG_TARGET_PLACEHOLDER` | SharePoint list **or** Dataverse table for simulated grant | List `FinanceDashboardAccessLog` |
| `CONNECTION_*_PLACEHOLDER` | Connection references | Rebind in maker portal after import |

## Solution layout and CLI notes

- Unpacked source target: [`solution/`](./solution/) (placeholder until first export).
- Prefer **YAML / `modernflows`** unpack for modern Copilot-triggered cloud flows — do not treat bare default XML unpack/pack as sufficient until you verify round-trip ([`scripts/pac-notes.md`](./scripts/pac-notes.md)).
- Export zips often include a **publisher prefix** (e.g. `PortfolioDemo_FinanceDashboardAccessAgent.zip`); pass the real filename to `--zipfile`.
- On refresh unpacks, use `--allowDelete` so stale files are not left in git.
- Review `git status` / unpack diff before commit (secrets can hide inside XML/JSON).

## Smoke checklist

```bash
bash ./scripts/check-solution-manifest.sh
# → OK placeholder until a real manifest exists; reminds you not to pack yet
```

After first unpack: pack succeeds → import clean env → rebind → approve + reject smoke.

CI runs the manifest script on push/PR (`.github/workflows/smoke.yml`). There is no live `pac` pack in CI until a real solution is committed.

## Demo video

> **TODO:** Replace with the published recording URL after you film the walkthrough. Use [`docs/build-kit/recording-kit.md`](./docs/build-kit/recording-kit.md), then the README checklist in [`docs/build-kit/post-build.md`](./docs/build-kit/post-build.md).

`VIDEO_URL_PLACEHOLDER` — unlisted YouTube, Microsoft Stream, Loom, or similar.

## License

See [LICENSE](./LICENSE).
