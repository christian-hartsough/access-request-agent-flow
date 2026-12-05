# Solution placeholder — `FinanceDashboardAccessAgent`

This folder is the target for an **unpacked** unmanaged Power Platform solution after you export from your developer environment.

## Expected contents (after `pac solution unpack`)
Typical layout (exact files depend on product version and which components you add):

```text
solution/
  README.md                 ← this file (keep or merge notes after unpack)
  Other/                    ← often includes Workflows / CanvasApps / etc.
  Workflows/                ← cloud flow definition(s)
  # bot / Copilot components as emitted by your pac version
  customizations.xml
  solution.xml
  [Content_Types].xml
```

Until export exists, **do not invent** flow JSON, connection reference GUIDs, or environment variables.

## What to add to the live solution before export
1. Cloud flow: `Request Finance Dashboard Access`
2. Copilot Studio agent: `Finance Dashboard Access Agent` (component type as shown in your environment’s “Add existing”)
3. Any custom Dataverse table used for the simulated grant (if applicable)
4. Connection references will be created with the components — rebind after import; do not treat them as portable secrets

## Manual prerequisites not always inside the solution
- Teams team `Portfolio Demos` / channel `Finance Access Requests`
- Optional SharePoint list `FinanceDashboardAccessLog` (if you chose SharePoint over Dataverse)
- Approver mailbox / Approvals capacity for the demo user

## Commands
See [`../scripts/pac-notes.md`](../scripts/pac-notes.md).
