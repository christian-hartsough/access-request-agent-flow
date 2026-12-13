# SharePoint list setup — `FinanceDashboardAccessLog`

Simulated access grant target for the **approve** branch. No real ACL / Entra entitlement change.

**Unverified:** exact SharePoint site you will use in the Dev Program tenant; PnP module version quirks; whether Create item in Power Automate shows display names or internal names for custom columns.

---

## Option summary

| Option | What you do | When to use |
| --- | --- | --- |
| **A** | Create list `FinanceDashboardAccessLog` + map Create item in the flow | Preferred for a visible “grant” artifact |
| **B** | Dataverse table with the same fields | If you prefer Dataverse over SharePoint *(schema same; not scripted here)* |
| **C** | **Skip the write** — Teams post + `ResultMessage` only | Fastest; document the skip in the README |

### Option C (fallback — skip the write)

1. Do **not** create the list.
2. In [`flow-build-sheet.md`](./flow-build-sheet.md), omit action `Create_access_log_item`.
3. Keep `Post_Teams_Approved` / `Post_Teams_Rejected` and both Respond actions.
4. In the portfolio README, note: *Simulated grant write skipped (Option C); audit trail is the Teams channel post.*

---

## Schema (Option A)

**List display name:** `FinanceDashboardAccessLog`  
**Template:** Custom list (GenericList)  
**Suggested URL path:** `Lists/FinanceDashboardAccessLog`

| Display name | Internal name (set explicitly) | Type | Required | Notes |
| --- | --- | --- | --- | --- |
| Title | `Title` | Single line of text | Yes (built-in) | Flow sets `Access — {UserEmail} — Approved` |
| Requester | `Requester` | Single line of text | Yes | Maps from trigger `UserEmail` |
| Justification | `Justification` | Multiple lines of text | Yes | Note / Multi-line |
| Timeframe | `Timeframe` | Single line of text | Yes | |
| Decision | `Decision` | Single line of text | Yes | Literal `Approved` (or `Rejected` if you log rejects) |
| Timestamp | `Timestamp` | Date and time | Yes | Include time; flow uses `utcNow()` |

Do **not** put real employee emails into sample list items in git. Leave the list empty until live testing.

---

## PowerShell (PnP) — paste-ready script

Requires [PnP.PowerShell](https://pnp.github.io/powershell/). Run in **Windows PowerShell** or PowerShell 7 on your machine (not in this cloud agent).

Also saved as: [`create-finance-dashboard-access-log.ps1`](./create-finance-dashboard-access-log.ps1)

```powershell
# Creates list FinanceDashboardAccessLog on a SharePoint site.
# Replace SITE_URL_PLACEHOLDER only — do not commit a real URL to git.

#Requires -Modules PnP.PowerShell

param(
    [Parameter(Mandatory = $true)]
    [string]$SiteUrl = "SITE_URL_PLACEHOLDER"
)

$ErrorActionPreference = "Stop"
$ListTitle = "FinanceDashboardAccessLog"
$ListUrl = "Lists/FinanceDashboardAccessLog"

Write-Host "Connecting to $SiteUrl ..."
# Interactive device / browser login — no passwords in this script
Connect-PnPOnline -Url $SiteUrl -Interactive

$existing = Get-PnPList -Identity $ListTitle -ErrorAction SilentlyContinue
if ($existing) {
    Write-Host "List '$ListTitle' already exists. Skipping create."
} else {
    New-PnPList -Title $ListTitle -Template GenericList -Url $ListUrl -OnQuickLaunch
    Write-Host "Created list '$ListTitle'."
}

function Ensure-TextField {
    param(
        [string]$DisplayName,
        [string]$InternalName,
        [ValidateSet("Text", "Note", "DateTime")]
        [string]$Type
    )
    $field = Get-PnPField -List $ListTitle -Identity $InternalName -ErrorAction SilentlyContinue
    if ($field) {
        Write-Host "Field '$InternalName' already exists."
        return
    }
    Add-PnPField -List $ListTitle `
        -DisplayName $DisplayName `
        -InternalName $InternalName `
        -Type $Type `
        -Required `
        -AddToDefaultView
    Write-Host "Added field '$InternalName' ($Type)."
}

Ensure-TextField -DisplayName "Requester"     -InternalName "Requester"     -Type Text
Ensure-TextField -DisplayName "Justification" -InternalName "Justification" -Type Note
Ensure-TextField -DisplayName "Timeframe"     -InternalName "Timeframe"     -Type Text
Ensure-TextField -DisplayName "Decision"      -InternalName "Decision"      -Type Text
Ensure-TextField -DisplayName "Timestamp"     -InternalName "Timestamp"     -Type DateTime

Write-Host "Done. Use list name '$ListTitle' in the SharePoint Create item action."
Disconnect-PnPOnline
```

**Run example** (local only — do not paste a production URL into the repo):

```powershell
Install-Module PnP.PowerShell -Scope CurrentUser
.\create-finance-dashboard-access-log.ps1 -SiteUrl "https://YOURTENANT.sharepoint.com/sites/YOURSITE"
```

**Unverified:** `-Interactive` auth works in all Dev Program tenants; some environments need `-DeviceLogin` instead.

---

## Click-by-click fallback (no PnP)

1. Open SharePoint → site you will use for the demo (`SITE_URL_PLACEHOLDER`).
2. **New** → **List** → **Blank list**.
3. Name: `FinanceDashboardAccessLog` → Create.
4. Open the list → **+ Add column** for each custom column:

| Column | Type | More options |
| --- | --- | --- |
| Requester | Single line of text | Require that this column contains information |
| Justification | Multiple lines of text | Required |
| Timeframe | Single line of text | Required |
| Decision | Single line of text | Required |
| Timestamp | Date and time | Include time; Required |

5. Leave the built-in **Title** column as-is (the flow fills it).
6. Optional: **List settings** → verify internal names match the table above (click each column). If SharePoint mangled an internal name, either rename via List settings or update the Create item mappings in the flow to match **what SharePoint shows**.
7. Copy the site URL into the flow’s SharePoint **Site Address** field (connection auth as demo account).

---

## Wire into the flow

After the list exists, complete **§5a** in [`flow-build-sheet.md`](./flow-build-sheet.md). If Create item fails on column names, open the action’s field picker and re-select each column from the dropdown (authoritative over guessed internal names).
