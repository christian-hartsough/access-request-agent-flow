# Power Platform CLI helper notes

Install `pac` from Microsoft Learn: [Power Platform CLI](https://learn.microsoft.com/power-platform/developer/cli/introduction).

Authenticate once per machine (device code / browser — do not put tokens in this repo):

```bash
pac auth create
pac auth list
pac org list
```

Select the developer environment that owns the solution before pack/import operations as needed (`pac org select --environment <id-or-url>`).

## Unpack exported zip into this repo
From the repository root, after downloading the unmanaged export:

```bash
pac solution unpack \
  --zipfile ./FinanceDashboardAccessAgent.zip \
  --folder ./solution
```

Review the diff, keep this folder’s notes if unpack overwrites `solution/README.md` (restore notes from git if needed), then commit the unpacked sources. Prefer committing **unpacked** source over binary zips (zips are gitignored by default).

## Pack for import
```bash
pac solution pack \
  --folder ./solution \
  --zipfile ./FinanceDashboardAccessAgent-packed.zip
```

Import `FinanceDashboardAccessAgent-packed.zip` in the target environment, then open the flow and agent to **rebind connections** and confirm Teams channel + approver placeholders.

## Optional one-liners (copy/paste only — no secrets)
```bash
# After unpack, quick tree check
find ./solution -maxdepth 3 -type f | head -n 50

# Reminder: never commit
#   *.zip (ignored), connection strings, client secrets, or .pac auth cache
```
