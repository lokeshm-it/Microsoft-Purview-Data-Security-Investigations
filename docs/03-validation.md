# Validation — Test Cases and Results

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

## Evidence Basis

Each test case above was validated directly against the corresponding screenshot captured during the lab implementation (see `images/` and the README's phase-by-phase walkthrough). No test case result was inferred without a corresponding captured portal state.

## Notes on AI-Generated Results (TC-DSI-06, TC-DSI-07, TC-DSI-08)

The Microsoft Purview interface displays an explicit disclaimer that AI-generated content (Categorize, AI Search, Examine) may be incorrect and should be checked for accuracy. All three AI-driven test cases above were validated by confirming the AI output was internally consistent with the underlying file names and content context observed in the evidence list (e.g., "Credit Card Number Testing.docx" was correctly flagged for containing credit card numbers) — this does not constitute independent ground-truth verification of every extracted value, which is consistent with how DSI findings should be treated operationally (see Lessons Learned).
