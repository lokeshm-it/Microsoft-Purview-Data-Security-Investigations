# Lessons Learned

1. **AI capacity and billing are hard prerequisites, not optional extras.** Categorize, AI Search, and Examine will not function without AI capacity units provisioned and pay-as-you-go billing configured for data storage. Plan for this consumption-based cost model before committing to DSI in a production rollout — it is structurally different from the flat licensing of solutions like Audit or Records Management.

2. **Templates auto-fill investigation context that should be reviewed, not assumed.** The "Surface employee data exfiltration" template pre-filled a 7-day lookback window and a fixed set of user activities (files accessed/copied/deleted/downloaded/moved/renamed, sensitivity label changes, uploads, emails sent). For a real HR-driven investigation, confirm this window actually covers the employee's full notice period rather than accepting the default.

3. **AI-generated content carries an explicit accuracy disclaimer.** Both the Categorize and Examine outputs are flagged in the interface as AI-generated and possibly incorrect. Treat AI categorization and examination results as an accelerant for human review, not a final verdict — especially before taking action like termination-for-cause or legal escalation.

4. **AI Search (preview) is genuinely useful for triage.** Asking "Which files contain credit card numbers?" in plain English correctly narrowed 10 collected items down to the 2 that actually mattered (Credit Card Number Testing.docx and Document1.docx), complete with a relevance score, faster than manually opening each file to check.

5. **Examine and Categorize are complementary, not redundant.** Categorize gives breadth — a category label per file, useful for triaging across the whole evidence set (11 categories across 10 items in this case). Examine gives depth — the literal sensitive values found in one specific file, with a per-finding risk level (9 distinct card numbers, all High risk, in this case). The efficient pattern is Categorize first for triage, then Examine on the highest-priority hits.

6. **Mitigation tracking is a separate system of record from the evidence list.** Adding an item to Mitigation and updating its status (e.g., Completed) does not automatically alter the underlying Analysis evidence list — both need to be checked independently for a complete investigation picture.

7. **The Activities tab is the definitive audit trail.** Every stage (Audit search, Add to scope, Categorize, Examine) is independently logged with created/completed timestamps, duration, and the performing account (admin365lab@securem365lsb.onmicrosoft.com throughout this investigation). Export this for any investigation that could become a legal or HR matter — it is the most defensible record of what was done, when, and by whom.

8. **DSI's data source model mirrors real exfiltration risk.** Requiring both Audit (cloud-side: Exchange/SharePoint/OneDrive) and Endpoint DLP (device-side) as separate, explicitly configured data sources reflects the real-world reality that a departing employee could exfiltrate data through either channel — an investigation scoped to only one source would miss half the picture.
