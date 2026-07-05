<#
.SYNOPSIS
    Lists Microsoft Purview compliance cases used as Data Security Investigations,
    with status and creation details.

.DESCRIPTION
    Connects to Security & Compliance PowerShell and retrieves compliance cases,
    which are the underlying object model that Data Security Investigations (and
    eDiscovery) are built on. Useful for a quick inventory of active/closed
    investigations across a tenant.

.PARAMETER CaseName
    Optional. If specified, returns detail for a single named case only.

.EXAMPLE
    .\Get-DSIInvestigation.ps1

.EXAMPLE
    .\Get-DSIInvestigation.ps1 -CaseName "Test User 1 - Data exfiltration investigation"

.NOTES
    Author:     Lokesh M
    Version:    1.0
    Date:       2026-07-05
    Requires:   ExchangeOnlineManagement v3.x+
    Role:       Data Security Investigations Admin or Investigator
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$CaseName
)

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

#region Retrieve Cases
try {
    if ($CaseName) {
        Write-Log "Retrieving case: '$CaseName'..."
        $cases = Get-ComplianceCase -Identity $CaseName -ErrorAction Stop
    } else {
        Write-Log "Retrieving all compliance cases..."
        $cases = Get-ComplianceCase -ErrorAction Stop
    }

    if (-not $cases) {
        Write-Log "No compliance cases found." "WARNING"
        exit 0
    }

    $cases |
        Select-Object Name, CaseType, Status, CreatedDateTime, ClosedDateTime |
        Sort-Object CreatedDateTime -Descending |
        Format-Table -AutoSize

    Write-Log "Retrieved $($cases.Count) case(s)." "SUCCESS"
    Write-Log "Note: This cmdlet lists all compliance cases (eDiscovery and DSI). Filter by" "WARNING"
    Write-Log "naming convention or review each case's type in the compliance.microsoft.com" "WARNING"
    Write-Log "portal to confirm which cases originated from Data Security Investigations." "WARNING"
} catch {
    Write-Log "Failed to retrieve cases: $_" "ERROR"; exit 1
}
#endregion
