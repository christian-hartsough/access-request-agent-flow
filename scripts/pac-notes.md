# Power Platform CLI helper notes

Install `pac` from Microsoft Learn: [Power Platform CLI](https://learn.microsoft.com/power-platform/developer/cli/introduction).

**Shell note:** Examples below use **bash** (Git Bash / WSL / macOS / Linux). Line continuations with `\` and `find … | head` are not PowerShell-native — in Windows PowerShell run the same `pac` commands on one line, or use Git Bash.

Authenticate once per machine (device code / browser — do not put tokens in this repo):

```bash
pac auth create
pac auth list
pac env list
```

Select the developer environment that owns the solution before pack/import operations as needed:

```bash
pac env select --environment <id-or-url>
```

(`pac org` still works as a legacy alias; prefer `pac env` to match current CLI help.)

## Zip naming (publisher prefix)

Portal / `pac solution export` names the download from the solution **unique name**, which includes the **publisher prefix**. Expect something like:

`./PortfolioDemo_FinanceDashboardAccessAgent.zip`

not a bare `./FinanceDashboardAccessAgent.zip`. Always pass the **real file name** to `--zipfile`, or rename deliberately. Placeholder below: `./<exported-solution>.zip`.

## Source format — modern cloud flows (required reading)

This demo’s centerpiece is a **Copilot-triggered modern cloud flow**.

Per Microsoft Learn (SolutionPackager / source-control file formats):

- **Default** `pac solution unpack` writes the **legacy XML** layout (`Other\Solution.xml`, `Other\Customizations.xml`).
- **Modern Power Automate cloud flows** (and canvas `.msapp`) are documented as first-class in the **YAML** source-control format (`solutions/*/solution.yml`, `modernflows/`), not as a guaranteed XML-layout feature.

**Do not present bare default XML unpack/pack as sufficient** for this solution until you have verified that your CLI version round-trips the Copilot-called flow. Prefer:

1. YAML / `modernflows` unpack (or the packager format flag your `pac` version exposes — check `pac solution unpack --help` and Learn “source control file formats”), or
2. `pac solution clone` / Dataverse Git integration layouts that emit YAML.

Cite: [Solution source control file formats](https://learn.microsoft.com/power-platform/alm/solution-packager-tool) and current `pac solution unpack|pack` docs.

## Unpack exported zip into this repo

**Only after** you have a real unmanaged export zip.

```bash
pac solution unpack \
  --zipfile ./<exported-solution>.zip \
  --folder ./solution
```

Prefer whichever flags/`--format` (or clone workflow) your installed `pac` documents for **YAML + modernflows**. After unpack you should see either:

- `Other/Solution.xml` (XML), and/or ideally
- `solutions/<UniqueName>/solution.yml` and `modernflows/` (YAML)

### Re-unpack / refresh (`--allowDelete`)

Default unpack does **not** delete files removed from the zip. Re-exporting after deleting a topic/flow and unpacking into the same `./solution` can leave **stale components in git**, which then get packed back into the zip.

```bash
pac solution unpack \
  --zipfile ./<exported-solution>.zip \
  --folder ./solution \
  --allowDelete
```

Use `--allowDelete` for refresh unpacks; then review `git status` / the diff before commit.

### Notes vs pack input

Human notes originally lived in `solution/README.md`. Unpacking may overwrite that file — restore from git if needed. Prefer keeping durable notes in [`../docs/`](../docs/) (outside the pack folder). Only commit SolutionPackager output + reviewed manifests under `solution/` (plus a thin README pointer if you keep one).

### Review unpack diff before commit

Filename `.gitignore` rules cannot catch secrets **inside** unpacked XML/JSON. Before `git add solution/`:

- Skim new `ConnectionReferences`, environment variables, and any auth-looking strings.
- Confirm you are not staging local scratch files next to the unpack.

## Pack for import — hard guard

**Do not pack until a real export has been unpacked.** The pre-activation `solution/` tree is notes-only (no `Other/Solution.xml`, no `solutions/*/solution.yml`). Running pack now **is expected to fail** (SolutionPackager / `pac` error). That means the guard is working, not that the repo is broken.

After a real unpack:

```bash
pac solution pack \
  --folder ./solution \
  --zipfile ./FinanceDashboardAccessAgent-packed.zip
```

Import `FinanceDashboardAccessAgent-packed.zip` in the target environment, then open the flow and agent to **rebind connections** and confirm Teams channel + approver placeholders. See [`../docs/export-import.md`](../docs/export-import.md).

## Smoke checks (no live zip required yet)

```bash
# Always safe — placeholder vs manifest detection
bash ./scripts/check-solution-manifest.sh
```

After first real unpack, optionally:

1. `pac solution pack` (as above)
2. Import into a **clean** developer environment
3. Confirm flow + agent still run (approve + reject)

CI runs the manifest script on push/PR (`.github/workflows/smoke.yml`).

## Optional one-liners (bash — copy/paste only — no secrets)

```bash
# After unpack, quick tree check (bash / Git Bash / WSL)
find ./solution -maxdepth 3 -type f | head -n 50

# Reminder: never commit
#   *.zip (ignored), connection strings, client secrets, tokens, .pac auth cache,
#   *.pem / *.pfx, local.settings.json, appsettings*.json, spn.json, AzureAuth dumps
```
