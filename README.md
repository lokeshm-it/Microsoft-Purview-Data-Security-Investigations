# Microsoft Purview Data Security Investigations

> Enterprise Data Security Investigations (DSI) implementation — AI-powered departing-employee data exfiltration investigation, from scoped evidence collection through AI categorization, natural-language search, personal-data examination, and mitigation — MS-102 / SC-400 / SC-200 implementation lab

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Microsoft%20365-0078D4)](https://compliance.microsoft.com)
[![Status](https://img.shields.io/badge/Status-Live-brightgreen)]()
[![MS-102](https://img.shields.io/badge/Exam-MS--102-orange)](https://learn.microsoft.com/en-us/credentials/certifications/exams/ms-102)
[![SC-400](https://img.shields.io/badge/Exam-SC--400-orange)](https://learn.microsoft.com/en-us/credentials/certifications/exams/sc-400)
[![SC-200](https://img.shields.io/badge/Exam-SC--200-orange)](https://learn.microsoft.com/en-us/credentials/certifications/exams/sc-200)

---

## Project Overview

Microsoft Purview Data Security Investigations (DSI) is a generative AI-powered solution that lets security and compliance teams identify incident-related data, run deep content analysis against it, and produce a mitigation plan — all inside a single investigation workspace. Unlike traditional eDiscovery-style keyword search, DSI adds an AI layer on top: automatic categorization of collected content, natural-language ("AI Search preview") querying across the evidence set, and AI-driven examination that extracts and risk-rates specific data types (e.g., personal data, credentials) from individual documents.

This repository documents an end-to-end DSI investigation modeled on a real insider-risk scenario: a departing employee suspected of accessing and exfiltrating confidential data before their exit. The investigation was built using the built-in **"Surface employee data exfiltration"** template, scoped to a single user's mailbox and SharePoint/OneDrive sites, and carried through scope definition, AI categorization, natural-language search, AI examination of a specific file, and mitigation tracking.

| Attribute | Value |
|---|---|
| Tenant | Microsoft 365 lab tenant (securem365lsb.onmicrosoft.com) |
| Portal | Microsoft Purview → Solutions → Data Security Investigations |
| Investigation Name | Test User 1 - Data exfiltration investigation |
| Template | Surface employee data exfiltration |
| Investigation ID | 3fee5d40-ca6a-4f54-9e34-fdd177a2596a |
| Subject User | Test User 1 (testuser1@securem365lsb.onmicrosoft.com) |
| Investigation Context | Departing employee confidential data accessed before departure |
| Date Range Scanned | 6/28/2026 – 7/5/2026 (past 7 days) |
| Items Collected | 10 |
| Categories Identified by AI | 11 |
| High-Risk Finding | Credit Card Number Testing.docx — 9 payment card numbers, all High risk |

---

## Business Problem

| Challenge | Impact |
|---|---|
| A departing employee may have accessed, copied, or exported confidential company data before their last day | No automated way to reconstruct what that employee touched across mailbox and file storage in the exit window |
| Security teams need to know not just *that* data was touched, but *what kind* of data it is (financial, PII, credentials, IP) | Manually opening and reading every collected file to classify it does not scale |
| A single document may need deep content inspection — e.g. "does this file actually contain payment card numbers?" | Traditional keyword search confirms a document exists but not what regulated data it actually contains, at what risk level |
| Investigators need a way to ask ad-hoc questions of the evidence set without hand-building complex queries | Standard search requires precise keyword/condition logic; investigators often think in plain questions, not query syntax |
| Once risk is confirmed, the file needs to move into a mitigation/remediation workflow with an auditable status | Without a structured mitigation list, "what did we do about it" is not tracked anywhere |

---

## Business Requirements

1. **Rapid Scoping** — Stand up a targeted investigation around a specific user and time window using a pre-built template rather than building scope logic from scratch
2. **Multi-Workload Evidence Collection** — Collect Exchange (Audit) and endpoint (Endpoint DLP) evidence for the same user in one investigation
3. **AI-Assisted Categorization** — Automatically classify every collected item into content categories (Business Information, Customer Information, Financial Information, Personally Identifiable Information, etc.) without manual tagging
4. **Natural-Language Evidence Search** — Allow an investigator to ask a plain-English question (e.g., "Which files contain credit card numbers?") and get an AI-generated answer with cited evidence
5. **Deep Content Examination** — Run targeted AI examination (Personal Data, Credentials) against specific high-interest files to extract and risk-rate the actual sensitive values found
6. **Mitigation Tracking** — Move confirmed high-risk items into a mitigation list with status tracking, separate from the raw evidence set
7. **Full Auditability** — Every action (audit search, add to scope, categorize, examine) must be logged with timestamps, duration, and the performing account

---

## Microsoft Solution

Microsoft Purview Data Security Investigations addresses all requirements through a single workspace with four stages:

- **Investigation Templates** — "Surface employee data exfiltration," "Investigate a breached mailbox," "Identify personal data," "Uncover risky AI interactions," or a fully custom investigation
- **Identify (Search)** — A query builder against **Audit** and **Endpoint DLP** data sources, with a condition builder (keywords, operators) and a **Query with Copilot** toggle for natural-language query construction
- **Data Source Scoping** — "Search for sources" panel to add people/groups/sites by name, filtered by scope (tenant-wide vs. specific), with mailbox/site inclusion controlled per source in "Manage sources"
- **Endpoint DLP Search** — A dedicated tab to search content based on data-loss activity captured on managed devices (requires endpoint evidence collection configured in Data Loss Prevention first), with a 3,000-item limit per search
- **Analysis — Categorize with AI** — Runs all collected items through an AI classifier that assigns one or more content categories per item (e.g., Business Information, Financial Information, Personally Identifiable Information, Regulated Data)
- **Analysis — AI Search (preview)** — Natural-language question box over the collected item set; returns a written AI summary with citations to the specific matching files and a relevance score (High/Moderate) per result
- **Examine** — Select one or more items and run a targeted AI examination type (e.g., "Personal Data: Identify and extract personal data from the selected items," or a Credentials examination) producing a structured results table: contains personal data (Yes/No), risk level per finding, type of personal data, and the actual personal data values found
- **Mitigation** — A dedicated Mitigation list and Purge queue to track remediation status (e.g., Completed) per file, independent of the raw evidence list, with Explore insights, Update status, Delete, and Download list actions
- **Activities** — A full activity history per investigation (Audit search, Add to scope, Categorize, Examine) with created/completed timestamps, duration, and the performing account for audit purposes

---

## Environment

| Component | Detail |
|---|---|
| Portal | compliance.microsoft.com / Microsoft Purview → Solutions → Data Security Investigations |
| Setup task: Pay-as-you-go billing for data storage | Required (billed on usage for storage, assets, and processing units) |
| Setup task: AI capacity | Required (provisions AI capacity units for analysis features) |
| Setup task: Assign roles | Optional — completed (Admin/Investigator/Reviewer roles assigned) |
| Investigation Name | Test User 1 - Data exfiltration investigation |
| Subject User | Test User 1 (testuser1@securem365lsb.onmicrosoft.com) |
| Data Sources | Audit, Endpoint DLP |
| Source Scope | Mailboxes and sites (1/1 mailbox selected, 1/1 site selected) |
| Endpoint DLP Date Range | Fri Jul 03 2026 – Sun Jul 05 2026 |
| Items Collected | 10 (Word, Excel, .cmd, .zip file types) |
| Investigator/Admin Account | admin365 lab |
| Investigation Status | Active |

---

## Licensing

| License | DSI Capability |
|---|---|
| Microsoft 365 E5 / E5 Compliance add-on | Data Security Investigations base capability |
| Pay-as-you-go billing (storage, assets, processing units) | Required — DSI bills separately based on usage across storage, assets, and AI processing |
| AI capacity units | Required — must be provisioned before AI-powered features (Categorize, AI Search, Examine) can run |
| Data Loss Prevention with Endpoint DLP configured | Required prerequisite for the Endpoint DLP search data source |

> DSI is billed on a consumption basis in addition to any base Purview compliance license — confirm current licensing and billing details on the official Microsoft Learn page before planning a production rollout (see References).

---

## Prerequisites

- Microsoft 365 E5 / Purview Compliance licensing with Data Security Investigations enabled
- Pay-as-you-go billing configured for data storage
- AI capacity units provisioned
- Investigator/Admin/Reviewer roles assigned to team members before starting an investigation
- For Endpoint DLP evidence: endpoint evidence collection already configured in Data Loss Prevention
- Microsoft Purview Audit enabled (Standard or Premium) to support the Audit search data source

---

## Architecture

See [architecture/dsi-architecture.md](architecture/dsi-architecture.md) for full Mermaid diagrams. High-level flow:

```
  ┌─────────────────────────────────────────────────────────────────────────┐
  │       MICROSOFT PURVIEW DATA SECURITY INVESTIGATIONS ARCHITECTURE       │
  │                     compliance.microsoft.com / Purview                  │
  └─────────────────────────────────────────────────────────────────────────┘

  EVIDENCE SOURCES            INVESTIGATION WORKSPACE           AI ANALYSIS
  ┌──────────────┐          ┌─────────────────────────┐    ┌──────────────────────┐
  │ Audit        │─────────▶│  Investigation:         │───▶│  Categorize with AI  │
  │ (Exchange/   │          │  Test User 1 - Data     │    │  11 categories       │
  │  SharePoint) │          │  exfiltration            │    └──────────────────────┘
  └──────────────┘          │  investigation           │    ┌──────────────────────┐
  ┌──────────────┐          │                          │───▶│  AI Search (preview) │
  │ Endpoint DLP │─────────▶│  Scope: Test User 1      │    │  Natural language    │
  │ (managed     │          │  10 items collected      │    │  question → answer   │
  │  devices)    │          │                          │    └──────────────────────┘
  └──────────────┘          │  Tabs: Summary · Analysis│    ┌──────────────────────┐
                             │  Mitigation · Activities │───▶│  Examine             │
                             └─────────────────────────┘    │  Personal Data /     │
                                                              │  Credentials         │
                                                              └──────────────────────┘
                                                                       │
                                                                       ▼
                                                              ┌──────────────────────┐
                                                              │  Mitigation List /   │
                                                              │  Purge Queue         │
                                                              └──────────────────────┘
```

---

## Implementation Phases

### Phase 1 — Access Data Security Investigations in Microsoft Purview

Data Security Investigations is accessed from the Microsoft Purview portal Solutions menu, alongside Audit, Communication Compliance, Data Loss Prevention, Information Protection, Insider Risk Management, and Records Management.

![Purview Portal Solutions Menu](images/01-overview/01-purview-portal-solutions.png)

The DSI Overview page describes the solution: *"Identify incident-related data, investigate that data with generative AI-powered deep content analysis, and mitigate risk — all in one unified solution."*

![DSI Solution Overview](images/01-overview/02-dsi-solution-overview.png)

**Required setup tasks before first use:**

| Task | Requirement | Est. Time |
|---|---|---|
| Set up pay-as-you-go billing for data storage | Required | 5 min |
| Set up AI capacity | Required | 5 min |
| Assign roles to team members (Admin/Investigator/Reviewer) | Optional | 5 min |

![DSI Getting Started — Setup Tasks](images/01-overview/03-dsi-getting-started.png)

In this implementation, roles were already assigned (shown with a green checkmark); billing and AI capacity setup are Microsoft's stated requirements for the AI-powered features used later in this investigation.

### Phase 2 — Create the Investigation

The Investigations dashboard starts empty until the first investigation is created.

![Investigations Dashboard (Empty)](images/02-investigation-creation/01-investigations-dashboard-empty.png)

Selecting **Create investigation** presents a **Select a search template** dialog:

| Template | Purpose |
|---|---|
| **Surface employee data exfiltration** ← selected | Identify sensitive data accessed or moved by an employee |
| Investigate a breached mailbox | Review sensitive content in a compromised account |
| Identify personal data | Extract and review personal data from specific locations |
| Uncover risky AI interactions | Surface sensitive data exposed through Copilot interactions |
| Customize your own | Build your own investigation by scoping your org's data |

![Select Search Template](images/02-investigation-creation/02-select-search-template.png)

Selecting **Surface employee data exfiltration** opens the investigation configuration dialog:

| Field | Configured Value |
|---|---|
| Name | Test User 1 - Data exfiltration investigation |
| People | Test User 1 |
| Additional context for AI (auto-filled) | Departing employee confidential data accessed before departure |
| Date range (auto-filled) | 6/28/2026 - 7/5/2026 (Past 7 days) |
| User activities (auto-filled) | Files accessed, Files copied, Files deleted, Files downloaded, Files moved, Files renamed, Sensitivity label changed, Sensitivity label removed, Files uploaded, Emails sent |

![New Investigation Configuration](images/02-investigation-creation/03-new-investigation-configuration.png)

Selecting **Start investigating** opens the investigation workspace with four tabs: **Summary**, **Analysis**, **Mitigation**, **Activities**. Immediately after creation, the background `startauditsearchtask` begins running and the Analysis tab shows 0 items prepared for AI.

![Investigation Analysis Workspace (Initial)](images/02-investigation-creation/04-investigation-analysis-workspace.png)

### Phase 3 — Identify: Configure Search Scope and Data Sources

The **Identify → Search** tab provides a query builder against two data sources: **Audit** and **Endpoint DLP**, alongside a condition builder (Keywords / Equal / value) with a **Query with Copilot** toggle for natural-language query construction.

![Identify — Search Query Builder](images/03-identify-search/01-identify-search-query-builder.png)

Selecting **Add sources** opens **Search for sources**, where investigators search by name/alias/email/GUID and filter by scope (all tenant sources vs. people/groups only) and by location type (Mailboxes and sites / Mailboxes only / Sites only). Searching "test user 1" returned the subject account.

![Search for Sources](images/03-identify-search/02-search-for-sources.png)

**Manage sources** confirms the exact inclusion scope per source — in this case Test User 1 with both Mailboxes (1/1 selected) and Sites (1/1 selected) included.

![Manage Sources](images/03-identify-search/03-manage-sources.png)

Once a source is added, the Data sources panel shows **People (1) → Test User 1**, and the toolbar activates **Save**, **Review for purge**, **Review estimates**, and **Add to scope**.

![Condition Builder — Source Scoped](images/03-identify-search/04-condition-builder-scoped.png)

A separate **Endpoint DLP** tab allows searching content based on data-loss activity on managed devices, gated on endpoint evidence collection being configured in Data Loss Prevention, with a stated 3,000-item search limit. Configured with a date range (Jul 03 2026 – Jul 05 2026) and the same subject user.

![Endpoint DLP Search Configuration](images/03-identify-search/05-endpoint-dlp-search.png)

### Phase 4 — Analysis: Review, Categorize, and AI Search

The **Summary** tab confirms the investigation is Active, with full metadata: Investigation ID, context, creation timestamp, modifying user, members, and a live activity feed (Add to scope: In progress → later Completed; Audit search: Completed).

![Investigation Summary](images/04-analysis-categorization/01-investigation-summary.png)

Once the audit search completed and items were added to scope, the Analysis tab showed **10/10 items prepared for AI**:

| # | File | Sender/Author | Date (UTC) |
|---|---|---|---|
| 1 | GSM-Test.docx | Test User 1 | 2 Jul 2026 14:59:02 |
| 2 | GSM-Test (1).docx | Test User 1 | 2 Jul 2026 20:54:53 |
| 3 | Documents (spreadsheet) | System Account | 2 Jul 2026 14:59:19 |
| 4 | Credit Card Number Testing.docx | Test User 1 | 4 Jul 2026 09:21:46 |
| 5 | WindowsDefenderATPLocalOnboardingScript.cmd | — | 17 May 2026 21:07:21 |
| 6 | Document1.docx | Test User 1 | 4 Jul 2026 09:12:35 |
| 7 | GatewayWindowsDefenderATPOnboardingPackage.zip | admin365lab@securem365lsb.onmicrosoft.com | 17 May 2026 21:07:21 |
| 8 | Documents (spreadsheet) | System Account | 17 May 2026 16:29:21 |
| 9 | GSM Confidential Document.docx | Test User 1 | 27 Jun 2026 13:24:25 |
| 10 | GSM Confidential Document (1).docx | Test User 1 | 2 Jul 2026 20:56:28 |

![Items Prepared for AI](images/04-analysis-categorization/02-items-prepared-for-ai.png)

Selecting **Categorize** ran all 10 items through the AI classifier, producing **11 categories**:

| Category | Item Count |
|---|---|
| Business Information | 6 |
| Communications Records | 1 |
| Credentials and Access Information | 3 |
| Customer Information | 6 |
| Employee Information | 2 |
| Financial Information | 3 |
| Incident and Investigation Information | 2 |
| Intellectual Property | 3 |
| Operational Information | 6 |
| Personally Identifiable Information | 4 |
| Regulated Data | 5 |
| Health Information | 0 |
| Marketing Information | 0 |

Each file was tagged with one or more categories — e.g., **Credit Card Number Testing.docx** was tagged **Customer Information +3** additional categories.

![AI Categorization Results](images/04-analysis-categorization/03-ai-categorization-results.png)

Switching to **AI Search (preview)** allowed a natural-language question: *"Which files contain credit card numbers?"* The AI-generated response directly identified **Credit Card Number Testing.docx** and **Document1.docx** as containing card numbers spanning Visa, Mastercard, American Express, Discover, JCB, and UnionPay test data, with cited evidence and a per-result relevance score (High / Moderate).

![AI Search (Preview) — Natural Language Query](images/04-analysis-categorization/04-ai-search-preview-natural-language.png)

### Phase 5 — Examine: Deep Content Analysis of a High-Interest File

Selecting **Credit Card Number Testing.docx** and choosing **Examine** opened the Examine panel, pre-populated with the investigation context ("Departing employee confidential data accessed before departure") and an **Examination type** selector — in this case **"Personal Data: Identify and extract personal data from the selected items."**

![Examine — Configure Personal Data Examination](images/05-ai-examination/01-examine-configure-personal-data.png)

The **Examination results** view listed two completed examinations against this investigation: a **Personal Data** examination ("Review this Doc," 1 item, Successful) and a **Credentials** examination ("Review the Doc," 1 item, Successful). Opening the Personal Data result produced a structured table:

| Field | Value |
|---|---|
| Subject/Title | Credit Card Number Testing.docx |
| Contains personal data | Yes |
| Risk level | High (×9 findings) |
| Type of personal data | CreditCardNumber, DebitCardNumber |
| Personal data found | 9 distinct test card numbers spanning multiple card brands (masked test values, e.g. 4242 4242 4242 4242, 4000 0566 5566 5556, 5555 5555 5555 4444, and 6 others) |

![Examination Results Detail](images/05-ai-examination/02-examination-results-detail.png)

> **Note:** The Microsoft Purview interface displays a disclaimer that AI-generated content may be incorrect and should be checked for accuracy — this applies to both the Categorize and Examine AI outputs and is an important operational caveat (see Lessons Learned).

### Phase 6 — Mitigation and Activity Audit Trail

The confirmed high-risk file was tracked in the **Mitigation** tab's Mitigation list, separate from the raw evidence list:

| Name | Status | Type | Last Modified By | Added Date (UTC) | Last Updated (UTC) |
|---|---|---|---|---|---|
| Credit Card Number Testing.docx | Completed | Document | admin365 lab | 5 Jul 2026 08:25:28 | 5 Jul 2026 08:28:52 |

![Mitigation List](images/06-mitigation-activities/01-mitigation-list.png)

The **Activities** tab provided a full, timestamped audit trail of every action taken in the investigation:

| Activity Type | Status | Created | Completed | Duration |
|---|---|---|---|---|
| Examine | Completed | 5 Jul 2026 13:51:03 | 5 Jul 2026 13:53:08 | 2 min 4 sec |
| Examine | Completed | 5 Jul 2026 13:47:05 | 5 Jul 2026 13:48:13 | 1 min 7 sec |
| Categorize | Completed | 5 Jul 2026 13:16:19 | 5 Jul 2026 13:26:44 | 10 min 25 sec |
| Add to scope | Completed | 5 Jul 2026 12:45:20 | 5 Jul 2026 12:49:29 | 4 min 9 sec |
| Audit search | Completed | 5 Jul 2026 12:39:45 | 5 Jul 2026 12:45:55 | 6 min 10 sec |

![Investigation Activity History](images/06-mitigation-activities/02-activity-history.png)

All activities were performed by the **admin365lab@securem365lsb.onmicrosoft.com** account, giving a complete, exportable chain of custody for the investigation.

---

## Validation Results

| Test Case | Description | Result |
|---|---|---|
| TC-DSI-01 | Data Security Investigations accessible from Purview Solutions menu with setup tasks visible | ✅ Pass |
| TC-DSI-02 | Investigation created from "Surface employee data exfiltration" template with auto-filled AI context, date range, and activity list | ✅ Pass |
| TC-DSI-03 | Data source (Test User 1 — mailbox + site) added and confirmed via Manage sources | ✅ Pass |
| TC-DSI-04 | Endpoint DLP search tab configured with date range and subject user | ✅ Pass |
| TC-DSI-05 | Audit search executed; 10 items successfully added to scope and prepared for AI | ✅ Pass |
| TC-DSI-06 | AI Categorization produced 11 distinct content categories across the 10 items | ✅ Pass |
| TC-DSI-07 | AI Search (preview) correctly answered a natural-language question, citing the 2 files that actually contained credit card numbers | ✅ Pass |
| TC-DSI-08 | Examine (Personal Data) correctly extracted 9 high-risk card numbers from Credit Card Number Testing.docx with risk ratings | ✅ Pass |
| TC-DSI-09 | High-risk file successfully tracked in Mitigation list with Completed status | ✅ Pass |
| TC-DSI-10 | Full activity history available with timestamps, duration, and performing account for every action | ✅ Pass |

---

## PowerShell Automation

| Script | Purpose |
|---|---|
| `Get-DSIInvestigation.ps1` | List Purview compliance cases used as Data Security Investigations, with status |
| `Get-DSIAuditActivity.ps1` | Query the Purview Unified Audit Log for a specific user's file/email activity over a date range, mirroring the "Surface employee data exfiltration" template scope |
| `Export-DSIMitigationReport.ps1` | Export a CSV summary of investigation activity history for offline audit reporting |

```powershell
# Reconstruct the same activity window used by the "Surface employee data exfiltration" template
.\Get-DSIAuditActivity.ps1 `
  -UserPrincipalName "testuser1@securem365lsb.onmicrosoft.com" `
  -StartDate (Get-Date).AddDays(-7) `
  -EndDate (Get-Date) `
  -Operations "FileAccessed","FileCopied","FileDeleted","FileDownloaded","FileMoved","FileRenamed","FileUploaded","SensitivityLabelChanged","SensitivityLabelRemoved","Send"
```

> **Note:** Microsoft Purview Data Security Investigations' AI-powered stages (Categorize, AI Search, Examine) are portal/Copilot-driven experiences with no published direct PowerShell equivalent at the time of this implementation. The scripts in this repository automate the **evidence-gathering** side (Unified Audit Log queries that mirror what DSI's Audit data source searches), which is fully supported via Security & Compliance PowerShell / `Search-UnifiedAuditLog`, and audit reporting for the Activities tab equivalent. Do not assume a `New-DSIInvestigation`-style cmdlet exists without verifying against current module documentation.

---

## Testing

Testing followed the validation table above: each phase (template selection, source scoping, audit search execution, categorization, AI Search, Examine, mitigation tracking) was independently confirmed against the actual portal state before proceeding to the next phase, and cross-checked against the Activities tab to confirm the system's own audit record matched the observed UI behavior.

---

## Lessons Learned

1. **AI capacity and billing are hard prerequisites, not optional extras** — Categorize, AI Search, and Examine will not function without AI capacity units provisioned and pay-as-you-go billing configured; plan for this cost model before committing to DSI in production.
2. **Templates auto-fill investigation context that should be reviewed, not assumed** — The "Surface employee data exfiltration" template pre-filled a 7-day lookback window and a fixed set of user activities; for a real HR-driven investigation, confirm this window actually covers the employee's full notice period.
3. **AI-generated content carries an explicit accuracy disclaimer** — Both the Categorize and Examine outputs are flagged as AI-generated and may be incorrect; treat AI categorization and examination results as an accelerant for human review, not a final verdict, especially before taking action like termination-for-cause or legal escalation.
4. **AI Search (preview) is genuinely useful for triage** — Asking "Which files contain credit card numbers?" in plain English correctly narrowed 10 items down to the 2 that actually mattered, with a relevance score, faster than manually opening each file.
5. **Examine and Categorize are complementary, not redundant** — Categorize gives breadth (a category label per file, useful for triage across the whole set); Examine gives depth (the literal sensitive values found in one specific file, with per-finding risk level) — use Categorize first to triage, then Examine on the highest-priority hits.
6. **Mitigation tracking is a separate system of record from the evidence list** — Adding an item to Mitigation and updating its status (e.g., Completed) does not automatically alter the underlying Analysis evidence list; both need to be checked for a complete investigation picture.
7. **The Activities tab is the definitive audit trail** — Every stage (Audit search, Add to scope, Categorize, Examine) is independently logged with duration and the performing account; export this for any investigation that could become a legal or HR matter.

---

## Troubleshooting

| Issue | Cause | Resolution |
|---|---|---|
| Data Security Investigations not visible in Solutions menu | Licensing or role not yet assigned | Confirm E5/Compliance licensing includes DSI and that the account holds an Investigator/Admin/Reviewer role |
| Categorize / AI Search / Examine buttons disabled or fail | AI capacity units not provisioned, or pay-as-you-go billing not configured | Complete both required setup tasks under DSI → Overview → Setup tasks before running AI features |
| Endpoint DLP tab shows no data | Endpoint evidence collection not configured in Data Loss Prevention | Configure endpoint evidence collection under Data Loss Prevention before relying on the Endpoint DLP search tab |
| Items prepared for AI stuck at 0/0 | Audit search / Add to scope activity still in progress | Check the Activities tab — "Add to scope" and "Audit search" can take several minutes; wait for Completed status |
| Examine results flagged as possibly inaccurate | Expected behavior — AI-generated content disclaimer | Always manually verify high-stakes findings (e.g., before HR/legal action) rather than relying solely on AI output |

---

## Best Practices

- Provision AI capacity and billing **before** scheduling investigator time, to avoid a stalled investigation mid-session
- Use a purpose-built template ("Surface employee data exfiltration," "Investigate a breached mailbox") over "Customize your own" whenever the scenario matches, since templates pre-fill sensible activity/context defaults
- Scope sources as narrowly as possible (specific user, specific date range) before running Endpoint DLP searches to stay well under the 3,000-item limit
- Run **Categorize** first across the full evidence set to triage by category, then run **Examine** only on the highest-risk category matches (e.g., Financial Information, Personally Identifiable Information)
- Treat all AI-generated categorization and examination output as an investigative lead requiring human confirmation, not as final evidence
- Export the Activities tab / investigation summary for any case that may proceed to HR, legal, or law enforcement action
- Segregate investigator and reviewer roles where organizational policy requires separation of duties in insider-risk cases

---

## Operational Runbook

**Trigger:** HR or security notifies the compliance team that an employee is departing and insider-risk monitoring is warranted (e.g., resignation with notice, involuntary termination pending).

1. Confirm DSI prerequisites are already met (AI capacity, billing, role assignment) — these should be provisioned once at the tenant level, not per-investigation
2. From **Data Security Investigations → Investigations**, select **Create investigation → Surface employee data exfiltration**
3. Enter the employee's account under **People**; review and adjust the auto-filled **Additional context for AI** and **Date range** to match the actual notice period
4. Confirm the auto-filled **User activities** list matches what the investigation needs to track; select **Start investigating**
5. Under **Identify → Search**, add the employee as a data source; confirm mailbox and site inclusion in **Manage sources**
6. If endpoint activity is in scope, configure the **Endpoint DLP** tab with the same date range and user
7. Select **Add to scope** and monitor the **Activities** tab until **Audit search** and **Add to scope** both show Completed
8. On the **Analysis** tab, run **Categorize** across all prepared items
9. Use **AI Search (preview)** to ask targeted questions relevant to the case (e.g., "Which files contain [specific data type]?")
10. Select the highest-risk files identified and run **Examine** with the appropriate examination type (Personal Data, Credentials, etc.)
11. For any file confirmed as high risk, add it to the **Mitigation** list and track remediation status through to Completed
12. Before closing the investigation, export the **Activities** history and **Summary** tab content for the case file
13. Hand off findings to HR/Legal per organizational insider-risk escalation policy — do not take direct remediation action (e.g., account suspension) from within DSI without following that process

---

## Interview Questions

**Q: What is the difference between Microsoft Purview eDiscovery and Data Security Investigations?**
A: eDiscovery is built for legal case management — structured cases, custodians, legal holds, and export packages for litigation/regulatory response. DSI is built for security/insider-risk triage — it adds a generative AI layer (categorization, natural-language search, deep examination) on top of collected evidence to help an investigator quickly understand *what kind* of sensitive data is present and *how risky* it is, without necessarily being tied to a formal legal case.

**Q: Why did the investigation need both Audit and Endpoint DLP as data sources?**
A: Audit covers activity and content visible through Exchange/SharePoint/OneDrive (cloud-side), while Endpoint DLP covers data-loss activity that occurred on the managed device itself (e.g., copying to USB, printing, or actions Data Loss Prevention's endpoint policies observed locally). A thorough exfiltration investigation needs both, since a departing employee could exfiltrate data through either channel.

**Q: How do you know the AI categorization and examination results are trustworthy enough to act on?**
A: You don't take them at face value — Microsoft explicitly flags AI-generated output as potentially incorrect. The correct operational pattern is to use Categorize/AI Search/Examine to rapidly narrow a large evidence set down to the highest-risk candidates, then have a human investigator manually verify the specific files before any HR, legal, or termination-for-cause action is taken.

**Q: What licensing and cost considerations are unique to DSI compared to other Purview solutions?**
A: DSI requires pay-as-you-go billing configured for data storage and AI capacity units provisioned for the AI-powered stages — these are consumption-based costs layered on top of base Purview/E5 compliance licensing, unlike solutions such as Audit or Records Management that are typically included flatly in the base license.

**Q: What would you do differently in a production rollout versus this lab?**
A: Confirm the actual notice-period date range rather than accepting the template's default 7-day window, ensure endpoint evidence collection is already configured in DLP well before an investigation is needed, define role segregation (who can create investigations vs. who can only review/mitigate), and build an export/handoff process to HR/Legal as a standard step at investigation close, not an afterthought.

---

## Certification Mapping

| Exam | Relevance |
|---|---|
| **SC-400** (Information Protection Administrator) | Core exam objective — implement and manage data security investigations, DLP, and information protection controls |
| **MS-102** (Microsoft 365 Administrator) | Manage Microsoft Purview compliance solutions and billing/capacity setup |
| **SC-200** (Security Operations Analyst) | Related — investigation triage workflow, evidence review, and risk-based prioritization mirrors SOC investigation practice |
| **SC-300** (Identity and Access Administrator) | Related — role assignment (Admin/Investigator/Reviewer) and least-privilege access to investigation data |

---

## Repository Structure

```
Microsoft-Purview-Data-Security-Investigations/
├── README.md                                    # This document
├── LICENSE                                      # MIT License
├── .gitignore                                   # Excludes exports and credentials
├── GITHUB-METADATA.md                           # Repository metadata and push guide
├── WEBSITE-PORTFOLIO-CARD.md                    # Portfolio card, resume bullet, LinkedIn summary
├── architecture/
│   └── dsi-architecture.md                      # Mermaid architecture diagrams
├── docs/
│   ├── 01-overview.md                           # DSI overview, licensing, setup prerequisites
│   ├── 02-implementation.md                     # Full step-by-step configuration walkthrough
│   ├── 03-validation.md                         # 10 test cases
│   ├── 04-powershell.md                         # PowerShell command reference and explanations
│   ├── 05-troubleshooting.md                    # Common issues and resolutions
│   └── 06-lessons-learned.md                    # Detailed lessons and operational notes
├── images/
│   ├── 01-overview/                             # Purview portal, DSI overview, setup tasks
│   ├── 02-investigation-creation/                # Template selection, config, workspace
│   ├── 03-identify-search/                      # Query builder, sources, Endpoint DLP
│   ├── 04-analysis-categorization/               # Summary, items, categorization, AI Search
│   ├── 05-ai-examination/                       # Examine configuration and results
│   └── 06-mitigation-activities/                 # Mitigation list, activity history
└── scripts/
    ├── Get-DSIInvestigation.ps1
    ├── Get-DSIAuditActivity.ps1
    └── Export-DSIMitigationReport.ps1
```

---

## References

- [Microsoft Purview Data Security Investigations Documentation](https://learn.microsoft.com/en-us/purview/data-security-investigations)
- [Get Started with Data Security Investigations](https://learn.microsoft.com/en-us/purview/data-security-investigations-get-started)
- [Data Security Investigations Billing and Costs](https://learn.microsoft.com/en-us/purview/data-security-investigations-billing)
- [Search-UnifiedAuditLog Reference](https://learn.microsoft.com/en-us/powershell/module/exchange/search-unifiedauditlog)
- [Microsoft Purview Data Loss Prevention — Endpoint DLP](https://learn.microsoft.com/en-us/purview/endpoint-dlp-learn-about)
- [SC-400 Exam Overview](https://learn.microsoft.com/en-us/credentials/certifications/exams/sc-400)
- [MS-102 Exam Overview](https://learn.microsoft.com/en-us/credentials/certifications/exams/ms-102)
- [SC-200 Exam Overview](https://learn.microsoft.com/en-us/credentials/certifications/exams/sc-200)

---

## Future Improvements

- [ ] Extend the investigation to include "Uncover risky AI interactions" for the same subject user to check Copilot interaction history
- [ ] Automate evidence pre-collection via scheduled `Search-UnifiedAuditLog` exports triggered by an HR offboarding workflow
- [ ] Integrate Mitigation list status changes with a ticketing system (e.g., ServiceNow) for cross-team remediation tracking
- [ ] Build a Power BI report over exported Activities history for investigation SLA reporting across multiple cases
- [ ] Correlate DSI findings with Insider Risk Management policy matches for the same user for a unified risk view
- [ ] Document a formal handoff template for passing DSI findings to HR/Legal at investigation close
