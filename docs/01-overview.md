# Microsoft Purview Data Security Investigations — Overview

## What Is Data Security Investigations?

Microsoft Purview Data Security Investigations (DSI) is a generative AI-powered solution that helps security and compliance teams identify incident-related data, run deep content analysis on it, and produce a mitigation plan — all within a single investigation workspace. It sits alongside eDiscovery, Communication Compliance, Insider Risk Management, and Data Loss Prevention in the Purview Solutions menu, but is purpose-built for AI-assisted security/insider-risk triage rather than formal legal case management.

## Core Capabilities

| Capability | Description |
|---|---|
| Investigation Templates | Pre-built scenarios: Surface employee data exfiltration, Investigate a breached mailbox, Identify personal data, Uncover risky AI interactions, or Customize your own |
| Identify (Search) | Query builder against Audit and Endpoint DLP sources, with a Query with Copilot toggle |
| Categorize with AI | Automatically classifies every collected item into content categories |
| AI Search (preview) | Natural-language question-and-answer over the collected evidence set |
| Examine | Deep AI content extraction (e.g., Personal Data, Credentials) from specific items, with per-finding risk ratings |
| Mitigation | Dedicated tracking list and purge queue for remediation status, separate from raw evidence |
| Activities | Full audit trail of every investigation action with timestamps, duration, and performing account |

## Why DSI Matters

Manually investigating a departing employee's file and email activity across Exchange, SharePoint, OneDrive, and endpoint devices — then manually reading every collected document to determine what sensitive data it contains — does not scale. DSI automates both the evidence collection (via Audit and Endpoint DLP) and the content understanding (via AI categorization and examination), letting an investigator go from "here are 10 files this person touched" to "these 2 specific files contain payment card numbers, here they are, and here's the risk level" in minutes rather than hours.

## Setup Prerequisites

| Requirement | Why It's Needed |
|---|---|
| Pay-as-you-go billing for data storage | DSI bills separately for storage, assets, and processing units used by investigations |
| AI capacity units | Required to run Categorize, AI Search, and Examine — the AI-powered stages will not function without capacity provisioned |
| Admin / Investigator / Reviewer roles | Controls who can create investigations, run analysis, and review findings |
| Data Loss Prevention with Endpoint DLP configured | Required prerequisite before the Endpoint DLP search data source will return results |
| Microsoft Purview Audit enabled | Supports the Audit search data source used to reconstruct mailbox/file activity |

## Licensing

DSI requires Microsoft 365 E5 / Purview Compliance licensing as a base, with pay-as-you-go billing and AI capacity provisioned on top as a consumption-based cost. This differs from solutions like Audit (Standard) or Records Management that are typically included flatly within base compliance licensing. Confirm current licensing and billing details on the official Microsoft Learn documentation (see README References) before planning a production rollout.

## Navigation

```
https://compliance.microsoft.com
→ Solutions → Data Security Investigations
```

Sub-navigation within the solution: **Overview**, **Posture agent (Preview)**, **Investigations**, **Usage dashboard**.
