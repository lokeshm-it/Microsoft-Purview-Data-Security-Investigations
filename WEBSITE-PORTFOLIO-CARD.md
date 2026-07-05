# Portfolio Materials

## Website Portfolio Card

### Icon
🕵️

### Title
Microsoft Purview Data Security Investigations

### Status
Live

### Description
Enterprise Data Security Investigations implementation in Microsoft Purview. Built an AI-powered employee data exfiltration investigation using the "Surface employee data exfiltration" template, scoped evidence collection across Audit and Endpoint DLP for a departing-employee scenario, ran AI categorization across 10 collected files (11 categories identified), used natural-language AI Search to triage evidence, and ran deep AI Examination that extracted and risk-rated 9 payment card numbers from a single high-risk document — then tracked remediation through to completion in the Mitigation workflow.

### Meta Line
Data Security Investigations · Generative AI · Insider Risk · SC-400 · SC-200

### Tags
- Microsoft Purview
- Data Security Investigations
- Generative AI
- Insider Risk Management

### HTML Card Block
```html
<!-- Microsoft Purview Data Security Investigations — Live -->
<a href="Microsoft-Purview-Data-Security-Investigations.html" class="lab-card">
  <div class="lab-card-header">
    <span class="lab-icon">🕵️</span>
    <span class="status-pill live"><span class="status-dot"></span> Live</span>
  </div>
  <h3>Microsoft Purview Data Security Investigations</h3>
  <p class="desc">AI-powered employee data exfiltration investigation — scoped evidence collection across Audit and Endpoint DLP, AI categorization of 10 files into 11 risk categories, natural-language AI Search triage, and deep AI Examination that extracted 9 payment card numbers from a single high-risk document, tracked through to mitigation completion.</p>
  <div class="tag-row">
    <span class="tag">Microsoft Purview</span>
    <span class="tag">Data Security Investigations</span>
    <span class="tag">Generative AI</span>
    <span class="tag">Insider Risk Management</span>
  </div>
  <div class="lab-card-footer">
    <span class="view-link">View project →</span>
    <span class="meta">Data Security Investigations · Generative AI · SC-400 · SC-200</span>
  </div>
</a>
```

---

## GitHub Description (copy-paste ready)

Enterprise Microsoft Purview Data Security Investigations (DSI) implementation — AI-powered employee data exfiltration investigation covering scoped evidence collection (Audit + Endpoint DLP), AI categorization, natural-language AI Search, deep content Examination of high-risk files, and mitigation tracking. Includes PowerShell audit-log automation and Mermaid architecture diagrams.

---

## Resume Bullet

Implemented Microsoft Purview Data Security Investigations for a simulated departing-employee insider-risk scenario, configuring scoped evidence collection across Exchange/SharePoint (Audit) and endpoint (Endpoint DLP) data sources, applying generative AI categorization and natural-language search to triage 10 collected files into 11 risk categories, and running deep AI content examination that identified and risk-rated 9 payment card numbers in a high-risk document — reducing manual document review time and producing a fully auditable mitigation and activity trail.

---

## LinkedIn Summary

Just finished building out Microsoft Purview Data Security Investigations (DSI) — Microsoft's newer generative AI-powered insider risk tool — for a departing-employee data exfiltration scenario in my lab tenant.

What stood out: DSI doesn't just search for keywords like eDiscovery. It collects evidence across Audit and Endpoint DLP, then layers AI on top — automatically categorizing every file into content risk categories, letting you ask plain-English questions like "which files contain credit card numbers?", and running deep AI examination that actually extracts and risk-rates the sensitive data found in a specific document.

In my build, AI Search correctly triaged 10 collected files down to the 2 that actually contained payment card data, and Examine pulled out 9 distinct card numbers from one document, all flagged High risk — all with a full, timestamped audit trail from search through mitigation.

The one thing worth calling out for anyone building this in production: Microsoft is upfront that AI-generated categorization and examination output can be wrong, and treats it as an investigative accelerant, not a final verdict. That distinction matters a lot once findings start feeding into HR or legal decisions.

Full documentation, architecture diagrams, and lab walkthrough on GitHub.

#MicrosoftPurview #DataSecurity #InsiderRisk #Microsoft365 #SC400 #Compliance

---

## Skills Demonstrated

- Microsoft Purview Data Security Investigations configuration and operation
- Insider risk / data exfiltration investigation methodology
- Generative AI-assisted content categorization and natural-language evidence search
- Deep content examination and sensitive data risk rating
- Unified Audit Log and Endpoint DLP evidence source configuration
- Investigation lifecycle management (scope → collect → analyze → mitigate → audit)
- PowerShell automation for Security & Compliance evidence gathering
- Enterprise technical documentation and Mermaid architecture diagramming

---

## Business Impact

Reduced the manual effort of a departing-employee data exfiltration investigation from hours of individually opening and reading files to minutes of AI-assisted triage and targeted deep examination, while preserving a complete, exportable, timestamped audit trail suitable for HR or legal handoff — directly supporting insider-risk detection and regulatory data-protection obligations.

---

## Project Completion Score

**9.5 / 10**

All 20 available screenshots were used, every configuration detail documented traces to a specific captured portal state, and the repository matches the established structure/quality bar of Projects 1–15. The half-point deduction reflects that PowerShell coverage of DSI's AI-powered stages (Categorize, AI Search, Examine) is inherently limited by Microsoft's current lack of published cmdlets for those specific actions — documented transparently rather than fabricated, but it means the automation story is evidence-gathering only, not full investigation lifecycle scripting.

---

## Suggestions for Improvement

- Capture a screenshot of the "Uncover risky AI interactions" or "Investigate a breached mailbox" templates to demonstrate breadth across DSI's other built-in scenarios
- Add a screenshot/log of the **Purge queue** (visible as a tab but not populated in this lab) to show the end-of-lifecycle data disposal step
- If DSI publishes official cmdlets for Categorize/AI Search/Examine in the future, update `docs/04-powershell.md` and the scripts folder accordingly
- Consider a follow-on project correlating this investigation's findings with Insider Risk Management policy matches for the same subject user, to show cross-solution integration
