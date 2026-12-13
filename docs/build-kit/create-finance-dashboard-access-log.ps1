# Creates list FinanceDashboardAccessLog on a SharePoint site.
# Replace SITE_URL_PLACEHOLDER only — do not commit a real URL to git.
#
# Unverified: -Interactive vs -DeviceLogin for your Dev Program tenant / PnP version.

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
