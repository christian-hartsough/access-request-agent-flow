# Solution placeholder — `FinanceDashboardAccessAgent`

This folder is the **pack/unpack target** for an unmanaged Power Platform solution after you export from your developer environment.

Until a real export is unpacked here, this tree is **notes only**. There is no `Other/Solution.xml` and no `solutions/*/solution.yml` yet — **`pac solution pack` against this placeholder is expected to fail.**

Durable export/import guidance lives outside this folder (so notes are not mixed into pack input):

- [`../docs/export-import.md`](../docs/export-import.md) — Add required objects, non-transferred settings, pack guards
- [`../scripts/pac-notes.md`](../scripts/pac-notes.md) — YAML / `modernflows`, `--allowDelete`, zip naming

If unpack overwrites this README, restore it from git or rely on `docs/` alone. Prefer committing **only** SolutionPackager output + reviewed manifests under `solution/`.

## Expected contents (after unpack)

### Legacy XML layout (default `pac solution unpack`)

Per current Learn / SolutionPackager defaults:

```text
solution/
  README.md                 ← thin pointer (optional; may be overwritten)
  Other/
    Solution.xml            ← required XML manifest
    Customizations.xml
  Workflows/                ← may appear; modern cloud flows are not guaranteed here
  [Content_Types].xml
  # bot / Copilot components as emitted by your pac version
```

Root-level `solution.xml` / `customizations.xml` is an **outdated** mental model — look under **`Other/`**.

### YAML / modernflows layout (preferred for this demo)

Modern Copilot-triggered cloud flows are documented in the **YAML** source-control format:

```text
solution/
  solutions/
    <UniqueName>/
      solution.yml
  modernflows/
    # cloud flow YAML as emitted by packager / clone
  # other YAML/Dataverse Git folders per your pac version
```

**Standardize on YAML / `modernflows` (or `pac solution clone`) after the first export** unless you have verified XML round-trips the Copilot-called flow. See Microsoft Learn “source control file formats.”

Until export exists, **do not invent** flow JSON/YAML, connection reference GUIDs, or environment variables.

## What to add to the live solution before export

1. Cloud flow: `Request Finance Dashboard Access`
2. Copilot Studio agent: `Finance Dashboard Access Agent` (component type as shown in “Add existing”)
3. Use **Add required objects** on the agent so topics / flows / dependencies are included
4. Any custom Dataverse table used for the simulated grant (if applicable)
5. Connection references are created with the components — **rebind after import**; do not treat them as portable secrets

## Manual prerequisites not always inside the solution

- Teams team `Portfolio Demos` / channel `Finance Access Requests` (channels often **do not** transfer)
- Optional SharePoint list `FinanceDashboardAccessLog` (if you chose SharePoint over Dataverse)
- Approver mailbox / Approvals capacity for the demo user

## Commands

See [`../scripts/pac-notes.md`](../scripts/pac-notes.md) and [`../docs/export-import.md`](../docs/export-import.md).
