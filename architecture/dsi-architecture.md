# Microsoft Purview Data Security Investigations — Architecture Diagrams

## Diagram 1 — Enterprise DSI Architecture

```mermaid
flowchart TB
    subgraph Prereqs["⚙️ Tenant Prerequisites"]
        BILL["Pay-as-you-go billing\nfor data storage"]
        AI["AI capacity units"]
        ROLES["Admin / Investigator /\nReviewer roles assigned"]
    end

    subgraph Sources["📡 Evidence Sources"]
        AUDIT["📋 Audit\nExchange · SharePoint · OneDrive"]
        EDLP["💻 Endpoint DLP\nManaged device activity"]
    end

    subgraph Investigation["🔍 Investigation Workspace"]
        direction TB
        TEMPLATE["Template: Surface employee\ndata exfiltration"]
        SCOPE["Scope: Test User 1\nDate range: past 7 days"]
        TABS["Tabs: Summary · Analysis\nMitigation · Activities"]
    end

    subgraph AIAnalysis["🤖 AI-Powered Analysis"]
        CAT["Categorize\n11 categories identified"]
        SEARCH["AI Search (preview)\nNatural language Q&A"]
        EXAM["Examine\nPersonal Data / Credentials"]
    end

    subgraph Remediation["🛡️ Remediation & Audit"]
        MIT["Mitigation List /\nPurge Queue"]
        LOG["Activity History\nTimestamps · Duration · Actor"]
    end

    Prereqs --> Investigation
    AUDIT --> SCOPE
    EDLP --> SCOPE
    TEMPLATE --> SCOPE --> TABS
    TABS --> CAT --> SEARCH --> EXAM
    EXAM --> MIT
    TABS --> LOG

    style Prereqs fill:#1e1e0d,stroke:#f59e0b,color:#f0f6ff
    style Sources fill:#0d1b2a,stroke:#1e3a5f,color:#c8dff0
    style Investigation fill:#112240,stroke:#0078D4,color:#f0f6ff
    style AIAnalysis fill:#1e0d2a,stroke:#a78bfa,color:#f0f6ff
    style Remediation fill:#0d2a1a,stroke:#22c55e,color:#c8dff0
```

---

## Diagram 2 — Investigation Lifecycle Workflow

```mermaid
flowchart TD
    A["🚨 Trigger\nDeparting employee —\ninsider risk concern"] --> B["Confirm prerequisites:\nAI capacity + billing + roles"]
    B --> C["Create Investigation\nTemplate: Surface employee\ndata exfiltration"]
    C --> D["Configure scope\nUser · date range · activities"]
    D --> E["Identify → Search\nAdd data sources\nAudit + Endpoint DLP"]
    E --> F["Add to scope\nRun audit search"]
    F --> G{"Items\nprepared?"}
    G -->|Still running| F
    G -->|10/10 ready| H["Categorize with AI\n11 categories assigned"]
    H --> I["AI Search (preview)\nAsk natural-language questions"]
    I --> J["Examine highest-risk files\nPersonal Data / Credentials"]
    J --> K{"Confirmed\nhigh risk?"}
    K -->|Yes| L["Add to Mitigation list\nTrack status to Completed"]
    K -->|No| M["Dismiss / continue\ninvestigation"]
    L --> N["Export Activities + Summary\nHand off to HR/Legal"]

    style A fill:#1e0d0d,stroke:#ef4444,color:#f0f6ff
    style N fill:#0d2a1a,stroke:#22c55e,color:#4ade80
```

---

## Diagram 3 — AI Analysis Data Flow

```mermaid
sequenceDiagram
    participant Investigator as Investigator (admin365 lab)
    participant DSI as Data Security Investigations
    participant AI as Purview AI Engine
    participant Evidence as Evidence Set (10 items)

    Investigator->>DSI: Add to scope (Test User 1, mailbox + site)
    DSI->>Evidence: Run audit search
    Evidence-->>DSI: 10 items prepared for AI
    Investigator->>AI: Categorize
    AI->>Evidence: Classify each item
    AI-->>Investigator: 11 categories\n(Financial, PII, Regulated Data, etc.)
    Investigator->>AI: AI Search: "Which files contain credit card numbers?"
    AI->>Evidence: Analyze content across all items
    AI-->>Investigator: 2 matching files + relevance score + citations
    Investigator->>AI: Examine "Credit Card Number Testing.docx"\n(Personal Data)
    AI->>Evidence: Deep content extraction
    AI-->>Investigator: 9 card numbers found, all High risk
    Investigator->>DSI: Add file to Mitigation list
    DSI-->>Investigator: Status: Completed
```

---

## Diagram 4 — Data Source and Role Relationship Map

```mermaid
flowchart LR
    subgraph Roles["👤 DSI Roles"]
        ADMIN["DSI Admin\nFull configuration"]
        INVEST["Investigator\nRun investigations"]
        REVIEW["Reviewer\nReview findings"]
    end

    subgraph Sources["📡 Data Sources"]
        A1["Audit\nMailboxes + Sites"]
        A2["Endpoint DLP\nManaged devices\n(requires DLP endpoint\nevidence collection)"]
    end

    subgraph Output["📊 Investigation Output"]
        O1["Categorized Evidence Set"]
        O2["AI Search Answers"]
        O3["Examination Results\n(risk-rated findings)"]
        O4["Mitigation Status"]
    end

    ADMIN --> Sources
    INVEST --> Sources
    Sources --> Output
    REVIEW --> Output

    style Roles fill:#0d1b2a,stroke:#1e3a5f,color:#c8dff0
    style Sources fill:#112240,stroke:#0078D4,color:#f0f6ff
    style Output fill:#0d2a1a,stroke:#22c55e,color:#4ade80
```
