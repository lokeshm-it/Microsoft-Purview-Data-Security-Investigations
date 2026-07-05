# PowerShell Command Reference

## Overview

Microsoft Purview Data Security Investigations' AI-powered stages (Categorize, AI Search, Examine) are portal/Copilot-driven experiences and, at the time of this implementation, have no published direct PowerShell equivalent. The scripts in this repository instead automate the parts of the DSI workflow that map cleanly onto existing, documented Security & Compliance PowerShell capability: reconstructing the same evidence that DSI's Audit data source searches, and exporting activity/mitigation data for offline reporting.

## Script Reference

### Get-DSIInvestigation.ps1

Lists Microsoft Purview compliance cases (the underlying object model DSI investigations are built on) with status, for a quick inventory of active/closed investigations.

```powershell
Get-ComplianceCase | Select-Object Name, CaseType, Status, CreatedDateTime
```

| Command | Explanation |
|---|---|
| `Get-ComplianceCase` | Retrieves all compliance cases in the tenant (eDiscovery, DSI, and other case-backed solutions) |
| `Select-Object Name, CaseType, Status, CreatedDateTime` | Projects only the fields relevant to a quick investigation inventory |

### Get-DSIAuditActivity.ps1

Reconstructs the same activity window the "Surface employee data exfiltration" template searches (files accessed, copied, deleted, downloaded, moved, renamed, sensitivity label changed/removed, uploaded, emails sent) using `Search-UnifiedAuditLog`.

```powershell
Search-UnifiedAuditLog `
    -UserIds $UserPrincipalName `
    -StartDate $StartDate `
    -EndDate $EndDate `
    -Operations $Operations `
    -ResultSize 5000
```

| Parameter | Explanation |
|---|---|
| `-UserIds` | The subject user's UPN — equivalent to the "People" field in the DSI investigation dialog |
| `-StartDate` / `-EndDate` | Equivalent to the DSI "Date range" field (defaults to a 7-day lookback, matching the template default) |
| `-Operations` | The specific audit operations equivalent to DSI's auto-filled "User activities" list |
| `-ResultSize` | Increased from the 100-record default to avoid truncating results for an active investigation |

### Export-DSIMitigationReport.ps1

Exports a CSV summary intended to mirror the DSI Activities tab and Mitigation list for offline audit reporting, populated from data retrieved via `Search-UnifiedAuditLog` and manually supplied mitigation status (since Mitigation list status is not exposed via a documented cmdlet).

```powershell
$results | Export-Csv -Path $OutputPath -NoTypeInformation
```

## Explanation of Design Choices

- All scripts use `Connect-IPPSSession` (Security & Compliance PowerShell) rather than the standard Exchange Online Management endpoint, since `Search-UnifiedAuditLog` and `Get-ComplianceCase` are Security & Compliance cmdlets
- Structured logging (`Write-Log`) with timestamps and color-coded severity is used consistently across all scripts for operational clarity when run interactively or from a scheduled task
- Every script validates the connection state before attempting cmdlets, and fails fast with a clear error rather than silently returning empty results

## Full Script Listing

See the `scripts/` directory:
- `Get-DSIInvestigation.ps1`
- `Get-DSIAuditActivity.ps1`
- `Export-DSIMitigationReport.ps1`
