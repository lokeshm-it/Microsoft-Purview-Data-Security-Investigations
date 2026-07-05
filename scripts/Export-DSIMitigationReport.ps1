<#
.SYNOPSIS
    Exports a CSV audit report summarizing a user's flagged activity, intended to
    mirror the Data Security Investigations Activities/Mitigation tabs for
    offline case documentation.

.DESCRIPTION
    Combines Unified Audit Log results for a subject user with a manually
    supplied mitigation status (since DSI's Mitigation list status is a portal
    construct with no documented direct-read cmdlet at the time of writing) into
    a single exportable CSV, suitable for attaching to an HR/Legal case file at
    investigation close.

.PARAMETER UserPrincipalName
    UPN of the subject user.

.PARAMETER StartDate
    Start of the reporting window.

.PARAMETER EndDate
    End of the reporting window. Defaults to the current date/time.

.PARAMETER MitigatedItems
    Optional array of filenames that were confirmed high-risk and added to the
    DSI Mitigation list, to be flagged in the exported report.

.PARAMETER OutputPath
    Path to write the CSV report to.

.EXAMPLE
    .\Export-DSIMitigationReport.ps1 `
        -UserPrincipalName "testuser1@securem365lsb.onmicrosoft.com" `
        -StartDate (Get-Date).AddDays(-7) `
        -MitigatedItems "Credit Card Number Testing.docx" `
        -OutputPath "C:\Reports\DSI-TestUser1-Report.csv"

.NOTES
    Author:     Lokesh M
    Version:    1.0
    Date:       2026-07-05
    Requires:   ExchangeOnlineManagement v3.x+ (Search-UnifiedAuditLog)
    Role:       View-Only Audit Logs or Audit Logs role
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$UserPrincipalName,

    [Parameter(Mandatory = $false)]
    [datetime]$StartDate,

    [Parameter(Mandatory = $false)]
    [datetime]$EndDate = (Get-Date),

    [Parameter(Mandatory = $false)]
    [string[]]$MitigatedItems = @(),

    [Parameter(Mandatory = $true)]
    [string]$OutputPath
)

if (-not $StartDate) { $StartDate = $EndDate.AddDays(-7) }

#region Helpers
function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $ts = Get-Date -Format "HH:mm:ss"
    $col = switch ($Level) { "SUCCESS" { "Green" } "WARNING" { "Yellow" } "ERROR" { "Red" } default { "Cyan" } }
    Write-Host "[$ts] [$Level] $Message" -ForegroundColor $col
}
#endregion

#region Connect
Write-Log "Connecting to Security and Compliance PowerShell..."
try {
    $conn = Get-ConnectionInformation -ErrorAction SilentlyContinue
    if (-not $conn) { Connect-IPPSSession }
    Write-Log "Connected successfully" "SUCCESS"
} catch {
    Write-Log "Connection failed: $_" "ERROR"; exit 1
}
#endregion

#region Retrieve Activity and Build Report
try {
    Write-Log "Retrieving audit activity for '$UserPrincipalName'..."
    $activity = Search-UnifiedAuditLog `
        -UserIds $UserPrincipalName `
        -StartDate $StartDate `
        -EndDate $EndDate `
        -ResultSize 5000 `
        -ErrorAction Stop

    if (-not $activity) {
        Write-Log "No audit activity found for the specified window." "WARNING"
        exit 0
    }

    $report = $activity | ForEach-Object {
        $isMitigated = $false
        foreach ($item in $MitigatedItems) {
            if ($_.AuditData -match [regex]::Escape($item)) { $isMitigated = $true }
        }
        [PSCustomObject]@{
            Timestamp        = $_.CreationDate
            User             = $_.UserIds
            Operation        = $_.Operations
            FlaggedForMitigation = $isMitigated
        }
    }

    $report | Export-Csv -Path $OutputPath -NoTypeInformation
    Write-Log "Report exported to: $OutputPath" "SUCCESS"
    Write-Log "$($report.Count) record(s) written; $(($report | Where-Object FlaggedForMitigation).Count) flagged as mitigated items." "SUCCESS"
} catch {
    Write-Log "Report generation failed: $_" "ERROR"; exit 1
}
#endregion
