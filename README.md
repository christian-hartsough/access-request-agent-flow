# Finance Dashboard Access Agent

A Copilot Studio agent that performs real work: collects a finance-dashboard access request, triggers a Power Automate approval, **simulates** granting access on approval, posts a summary to Teams, and replies to the user with the outcome.

This repository is a **portfolio / reproducibility** package for an agent + actions demo that runs on a free Microsoft developer environment. It does **not** promise live entitlement provisioning — the “grant” is a simulated side effect (SharePoint/Dataverse row and/or Teams summary).

## What it demonstrates
- Copilot Studio topic → Power Automate action
- Approval with approve / reject branching
- Side effect (**simulated** access grant + Teams channel summary)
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
| Solution | `FinanceDashboardAccessAgent` (unique name may include publisher prefix) |
| Teams team | `Portfolio Demos` |
| Teams channel | `Finance Access Requests` |

Suggested trigger phrases (for the agent topic): `I need access to the finance dashboard`, `Request finance dashboard access`.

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
Unpacked solution source lives under [`solution/`](./solution/). Until the live solution is exported, that folder holds a thin placeholder README only — durable notes are in [`docs/export-import.md`](./docs/export-import.md) and [`scripts/pac-notes.md`](./scripts/pac-notes.md).

### Source format (modern cloud flows)
Default `pac solution unpack` writes **legacy XML** (`Other\Solution.xml`). **Modern Copilot-triggered cloud flows** are documented in the **YAML** layout (`solutions/*/solution.yml`, `modernflows/`). Prefer YAML unpack / `pac solution clone` for this demo — **do not treat bare default XML unpack/pack as sufficient** until you verify flow round-trip. Details: [`scripts/pac-notes.md`](./scripts/pac-notes.md).

### Zip naming
Export downloads often include the **publisher prefix**, e.g. `PortfolioDemo_FinanceDashboardAccessAgent.zip`. Use the real filename (or rename deliberately):

```bash
pac solution unpack --zipfile ./<exported-solution>.zip --folder ./solution
```

On refresh unpacks after removing components, add `--allowDelete` so stale files are not left in git (see pac notes).

### Pack / import — hard guard
**Only pack after a real export has been unpacked** into `./solution` (manifest present: `Other/Solution.xml` and/or `solutions/*/solution.yml`). Packing the current notes-only placeholder **is expected to fail**.

```bash
# After a real unpack only:
pac solution pack --folder ./solution --zipfile ./FinanceDashboardAccessAgent-packed.zip
```

Import the packed zip via **Solutions → Import**, then complete the [post-import checklist](./docs/export-import.md#post-import-checklist) (rebind connections, rewire channels, approve/reject smoke).

### Export / import gotchas (summary)
Full detail: [`docs/export-import.md`](./docs/export-import.md).

- Use **Add required objects** when adding the agent to the solution.
- Channels, icon, some IDs, and topic comments may **not** transfer — configure after import.
- Topic names must not contain `.` or export can fail.
- Review `git status` / unpack diff before commit (secrets can hide inside XML/JSON).

## Smoke checklist (pre- and post-export)
Pre-activation (this branch):

```bash
bash ./scripts/check-solution-manifest.sh
# → OK placeholder; reminds you not to pack yet
```

After first unpack (manual — needs a real env + zip):

1. Manifest script still passes (now finds `Other/Solution.xml` or `solutions/*/solution.yml`).
2. `pac solution pack` succeeds.
3. Import into a **clean** developer environment; rebind connections.
4. Confirm flow + agent: approve path **and** reject path.

CI runs the manifest script on push/PR (`.github/workflows/smoke.yml`). There is no live `pac` pack in CI until a real solution is committed.

## Build order (after free plan activation)
1. Create / confirm developer environment.
2. Build flow `Request Finance Dashboard Access`.
3. Build agent `Finance Dashboard Access Agent` and call the flow from a topic.
4. End-to-end test (approve and reject).
5. Record the 5–8 minute demo; put the URL above.
6. Add components to unmanaged solution `FinanceDashboardAccessAgent`, use **Add required objects**, export, unpack into `./solution` (YAML/`modernflows` preferred), commit.
7. Pack only after unpack; import smoke in a clean env; rebind connections / channels.

Companion project-store docs (full narrative build guide, demo script, checklist) remain the long-form source of truth for maker UI click-paths. **Import-critical caveats are mirrored in this repo** under [`docs/export-import.md`](./docs/export-import.md) so GitHub-only clones stay self-sufficient for unpack → pack → import.

## License
See [LICENSE](./LICENSE).
