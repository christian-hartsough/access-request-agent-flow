# Export / import gotchas (self-contained)

This file mirrors the **import-critical** steps from the companion project-store build guide so a GitHub-only clone can pack, import, and rebind safely. Full build order (flow + agent construction, demo script) still lives in the project store after activation.

## Before export (maker portal)

1. Create unmanaged solution **`FinanceDashboardAccessAgent`** (publisher prefix becomes part of the zip / unique name — e.g. `PortfolioDemo_FinanceDashboardAccessAgent.zip`).
2. **Add existing** components:
   - Cloud flow: `Request Finance Dashboard Access`
   - Copilot Studio agent: `Finance Dashboard Access Agent`
   - Any custom Dataverse table used for the simulated grant (if applicable)
3. On the agent, use **Add required objects** so topics, flows, and dependencies travel with the solution. Skipping this is the most common “import succeeded, agent broken” failure.
4. Export fails if any **topic name contains a `.`** — rename topics before export.
5. Export as **unmanaged**, download the zip. Match `--zipfile` to the **actual download name** (publisher-prefixed), or rename deliberately.

## What does **not** transfer with the agent

Channels (including Teams), agent icon, some IDs, and topic/node comments may **not** come across. Plan on **post-import** channel wiring and connection rebind every time.

## Unpack into this repo

Prefer the **YAML / `modernflows`** layout for modern Copilot-triggered cloud flows — see [`../scripts/pac-notes.md`](../scripts/pac-notes.md). Do **not** treat bare default XML unpack/pack as sufficient for this solution type until you have verified flow round-trip in your CLI version.

```bash
# Example: YAML-oriented unpack (adjust flags to your pac version / Learn docs)
pac solution unpack \
  --zipfile ./<exported-solution>.zip \
  --folder ./solution \
  --processCanvasApps false
# Prefer layouts that emit solutions/*/solution.yml and modernflows/ when available.
# Or: pac solution clone … (Dataverse Git) — see Microsoft Learn “source control file formats”.
```

On **re-unpack** into the same folder after removing components, use `--allowDelete` so deleted artifacts do not linger in git and get packed back in.

## Hard guard — pack / import

**Only pack after a real export has been unpacked** into `./solution` and you see either:

- `Other/Solution.xml` (legacy XML unpack), and/or
- `solutions/<UniqueName>/solution.yml` (YAML / Dataverse Git layout)

The current tree is notes-only until then. Running pack against the placeholder **must fail** (no solution manifest). That is expected, not a broken repo.

```bash
# After a real unpack only:
pac solution pack --folder ./solution --zipfile ./FinanceDashboardAccessAgent-packed.zip
```

## Post-import checklist

1. Import the packed zip via **Solutions → Import**.
2. Rebind **Approvals**, **Teams**, and SharePoint/Dataverse connection references.
3. Reconfigure **Teams channel** / Copilot channels if missing.
4. Confirm approver UPN and simulated-grant target (SharePoint list or Dataverse table — or Option C: Teams-only, no write).
5. Smoke: agent phrase → approval approve **and** reject → Teams summary → agent reply.
6. Optional: pack → import into a **clean** env → confirm flow + agent still run.

## Manual prerequisites (often outside the solution)

- Teams team `Portfolio Demos` / channel `Finance Access Requests`
- Optional SharePoint list `FinanceDashboardAccessLog`
- Approvals capacity for the demo user

## Review unpack before commit

`git status` after every unpack. Do not commit secrets, connection strings, or auth dumps. Filename ignores help; they cannot catch secrets **inside** unpacked XML/JSON — skim the diff.
