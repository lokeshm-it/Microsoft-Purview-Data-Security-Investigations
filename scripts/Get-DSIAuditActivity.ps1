<#
.SYNOPSIS
    Reconstructs a user's file and email activity over a date range, mirroring the
    scope of the "Surface employee data exfiltration" Data Security Investigations
    template.

.DESCRIPTION
    Queries the Microsoft Purview Unified Audit Log via Search-UnifiedAuditLog for
    a specific user and set of operations equivalent to DSI's auto-filled "User
    activities" list (files accessed, copied, deleted, downloaded, moved, renamed,
    sensitivity label changed/removed, uploaded, and emails sent). Useful for
    pre-collecting evidence before opening a formal DSI investigation, or for
    producing a PowerShell-native equivalent of the same audit search DSI runs.

.PARAMETER UserPrincipalName
    UPN of the subject user to investigate (equivalent to the "People" field in
    the DSI investigation dialog).

.PARAMETER StartDate
    Start of the activity window. Defaults to 7 days before EndDate, matching
    the DSI template's default lookback window.

.PARAMETER EndDate
    End of the activity window. Defaults to the current date/time.

.PARAMETER Operations
    Array of audit operations to search for. Defaults to the same set DSI's
    "Surface employee data exfiltration" template pre-fills.

.EXAMPLE
    .\Get-DSIAuditActivity.ps1 -UserPrincipalName "testuser1@securem365lsb.onmicrosoft.com"

.EXAMPLE
    .\Get-DSIAuditActivity.ps1 `
        -UserPrincipalName "testuser1@securem365lsb.onmicrosoft.com" `
        -StartDate (Get-Date).AddDays(-30) `
        -EndDate (Get-Date)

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
    [string[]]$Operations = @(
        "FileAccessed", "FileCopied", "FileDeleted", "FileDownloaded",
        "FileMoved", "FileRenamed", "FileUploaded",
        "SensitivityLabelApplied", "SensitivityLabelRemoved", "Send"
    )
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

#region Query Unified Audit Log
Write-Log "Querying audit log for '$UserPrincipalName' from $StartDate to $EndDate..."
try {
    $results = Search-UnifiedAuditLog `
        -UserIds $UserPrincipalName `
        -StartDate $StartDate `
        -EndDate $EndDate `
        -Operations $Operations `
        -ResultSize 5000 `
        -ErrorAction Stop

    if (-not $results) {
        Write-Log "No matching audit activity found for the specified window." "WARNING"
        exit 0
    }

    $results |
        Select-Object CreationDate, Operations, UserIds, @{N = "Detail"; E = { $_.AuditData } } |
        Sort-Object CreationDate -Descending |
        Format-Table CreationDate, Operations, UserIds -AutoSize

    Write-Log "Retrieved $($results.Count) audit record(s)." "SUCCESS"
    Write-Log "This mirrors the evidence DSI's Audit data source would collect for the" "WARNING"
    Write-Log "same user/date range under the 'Surface employee data exfiltration' template." "WARNING"
} catch {
    Write-Log "Audit query failed: $_" "ERROR"; exit 1
}
#endregion
