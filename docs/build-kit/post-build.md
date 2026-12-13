# Post-build — export, unpack, pack, README video link

Run these **after** the live agent + flow work in your developer environment. Commands below are for **Windows PowerShell**. Do not commit secrets, `.pac` auth caches, or real environment URLs.

**Unverified:** Exact `pac` version flags for YAML / `modernflows` on your machine — run `pac solution unpack --help` and prefer YAML for modern Copilot-triggered flows ([`../../scripts/pac-notes.md`](../../scripts/pac-notes.md)).

---

## 0. Prerequisites on the Windows machine

- Power Platform CLI (`pac`) installed ([Learn](https://learn.microsoft.com/power-platform/developer/cli/introduction))
- Git clone of this repo
- Unmanaged solution ready in the maker portal:
  - Display / name: `FinanceDashboardAccessAgent`
  - Publisher e.g. `PortfolioDemo` *(your personal publisher — do not invent GUIDs in git)*
  - Components: flow `Request Finance Dashboard Access`, agent `Finance Dashboard Access Agent`, **Add required objects**
  - No periods in topic names

---

## 1. Authenticate (`pac auth`)

In **Windows PowerShell** (repo root or any folder):

```powershell
pac auth create
pac auth list
pac env list
```

Select the developer environment that owns the solution (use the env **id or URL** from `pac env list` — do not commit it):

```powershell
pac env select --environment ENV_ID_OR_URL_PLACEHOLDER
```

Clear or switch auth later with `pac auth clear` / `pac auth select` as needed. Never paste tokens into the repo or chat logs you will publish.

---

## 2. Export from the maker portal (or CLI)

### Portal (simple)

1. Power Apps → **Solutions** → `FinanceDashboardAccessAgent`
2. **Export** → **Unmanaged** → download the zip
3. Move/rename deliberately. Expect a **publisher prefix**, e.g. `PortfolioDemo_FinanceDashboardAccessAgent.zip`
4. Place the zip at the **repo root** (zip is gitignored — keep it local)

### CLI export (optional)

```powershell
pac solution export `
  --name FinanceDashboardAccessAgent `
  --path .\FinanceDashboardAccessAgent.zip `
  --managed false
```

If export fails on unique name, use the **publisher-prefixed unique name** from the solution details blade. **Unverified:** whether your publisher prefix is required on `--name`.

---

## 3. Unpack into `./solution`

From the **repo root** in Windows PowerShell (use the **real** zip filename):

```powershell
cd <path-to-repo-root>

pac solution unpack `
  --zipfile .\YOUR_EXPORTED_SOLUTION.zip `
  --folder .\solution
```

Prefer YAML / `modernflows` if your CLI exposes a format flag — check:

```powershell
pac solution unpack --help
```

On **refresh** unpacks (re-export after deleting components):

```powershell
pac solution unpack `
  --zipfile .\YOUR_EXPORTED_SOLUTION.zip `
  --folder .\solution `
  --allowDelete
```

Then:

```powershell
git status
```

Skim the diff for connection strings, secrets, or real emails before `git add`. Restore `solution/README.md` from git if unpack overwrote the placeholder notes.

---

## 4. Pack smoke check (optional)

**Only after** a real unpack produced `Other\Solution.xml` and/or `solutions\<UniqueName>\solution.yml`:

```powershell
pac solution pack `
  --folder .\solution `
  --zipfile .\FinanceDashboardAccessAgent-packed.zip
```

Import that zip into a clean developer environment → rebind connections → smoke approve + reject.

Packing the notes-only placeholder **is expected to fail** — that is a guard, not a broken repo. See [`../export-import.md`](../export-import.md).

---

## 5. README edit checklist — demo video link

After the recording is published (unlisted YouTube / Stream / Loom):

1. Open [`../../README.md`](../../README.md).
2. Find the **Demo video** section (contains `VIDEO_URL_PLACEHOLDER`).
3. Replace the placeholder block with a real markdown link, for example:

   ```markdown
   ## Demo video

   [5–8 minute walkthrough](https://YOUR_UNLISTED_VIDEO_URL_PLACEHOLDER)
   ```

4. Keep the URL **unlisted** or otherwise non-indexed if you prefer; still do not put secrets in the video description.
5. Optional one-liner under Prerequisites if you chose Option C (no SharePoint write).
6. Commit on your working branch, push, open/update the PR.

Checklist:

- [ ] `VIDEO_URL_PLACEHOLDER` removed
- [ ] Link opens in a private/incognito window without auth you would not share
- [ ] No tenant IDs, connection strings, or personal production emails added to README
- [ ] `solution/` unpack reviewed and committed (when ready)
- [ ] CI smoke (`check-solution-manifest.sh`) still passes

---

## Related docs in this repo

| Doc | Use |
| --- | --- |
| [`flow-build-sheet.md`](./flow-build-sheet.md) | Build the flow |
| [`test-script.md`](./test-script.md) | E2E before recording |
| [`recording-kit.md`](./recording-kit.md) | Film the demo |
| [`../export-import.md`](../export-import.md) | Import gotchas |
| [`../../scripts/pac-notes.md`](../../scripts/pac-notes.md) | YAML / modernflows notes |
