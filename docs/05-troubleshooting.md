# Troubleshooting — Microsoft Purview Data Security Investigations

## Common Issues and Resolutions

### Issue 1: Data Security Investigations Not Visible in Solutions Menu

**Symptom:** DSI does not appear under Microsoft Purview → Solutions.

**Cause:** Licensing does not include DSI, or the account has no assigned DSI role.

**Resolution:** Confirm E5/Purview Compliance licensing includes Data Security Investigations, then assign the account an Admin, Investigator, or Reviewer role from DSI → Overview → Setup tasks → Assign roles.

---

### Issue 2: Categorize / AI Search / Examine Buttons Disabled or Fail

**Symptom:** AI-powered actions do not run, or return an error immediately.

**Cause:** AI capacity units not provisioned, or pay-as-you-go billing not configured for data storage.

**Resolution:** Complete both required setup tasks under **DSI → Overview → Setup tasks** before attempting to use any AI-powered stage.

---

### Issue 3: Endpoint DLP Tab Shows No Data

**Symptom:** Endpoint DLP search returns nothing even for a user with known device activity.

**Cause:** Endpoint evidence collection has not been configured in Data Loss Prevention.

**Resolution:** Configure endpoint evidence collection under **Data Loss Prevention** before relying on results from the Endpoint DLP search tab in DSI.

---

### Issue 4: Items Prepared for AI Stuck at 0/0

**Symptom:** The Analysis tab continues to show 0 items long after adding a source to scope.

**Cause:** The `Audit search` and/or `Add to scope` background activities are still running.

**Resolution:** Check the **Activities** tab — both activities took several minutes in this implementation (6m10s and 4m9s respectively). Wait for both to show **Completed** before expecting items to appear.

---

### Issue 5: Examine Results Flagged as Possibly Inaccurate

**Symptom:** Examination results carry a footer disclaimer that AI-generated content may be incorrect.

**Cause:** This is expected, by-design behavior for all generative AI output in DSI.

**Resolution:** Do not treat Examine or Categorize output as final evidence. Always have a human investigator manually confirm high-stakes findings before taking HR, legal, or termination-for-cause action.

---

### Issue 6: Endpoint DLP Search Limited to 3,000 Items

**Symptom:** A broad Endpoint DLP search fails or is capped unexpectedly.

**Cause:** Endpoint DLP searches in DSI are limited to 3,000 items per search by design.

**Resolution:** Use **Review estimates** before adding to scope to confirm the expected item count is under the limit; narrow the date range or user scope if the estimate exceeds 3,000.
