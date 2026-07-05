# Implementation — Step-by-Step Configuration

## Purpose

Stand up and execute a full Data Security Investigations case using the "Surface employee data exfiltration" template against a single subject user, from scope definition through AI analysis and mitigation tracking.

## Configuration Steps

### 1. Confirm Setup Tasks

Before creating any investigation, confirm from **Data Security Investigations → Overview → Setup tasks**:

- Pay-as-you-go billing for data storage — Required
- AI capacity — Required
- Assign roles to team members — Optional but required for anyone other than the tenant admin to participate

### 2. Create the Investigation

1. Navigate to **Investigations → Create investigation**
2. Select the **Surface employee data exfiltration** template from the Select a search template dialog
3. Complete the New investigation dialog:
   - **Name:** `Test User 1 - Data exfiltration investigation`
   - **People:** `Test User 1`
4. Review the auto-filled fields under "What we filled in for you":
   - **Additional context for AI:** Departing employee confidential data accessed before departure
   - **Date range:** 6/28/2026 - 7/5/2026 (Past 7 days)
   - **User activities:** Files accessed, Files copied, Files deleted, Files downloaded, Files moved, Files renamed, Sensitivity label changed, Sensitivity label removed, Files uploaded, Emails sent
5. Select **Start investigating** (or **Customize** first if the defaults need adjustment)

### 3. Configure Data Sources (Identify → Search)

1. Under **Identify → Search → Query builder**, select **Add sources**
2. In **Search for sources**, search by name/email (e.g., "test user 1")
3. Confirm scope filters: **Scope items by** (All sources in tenant vs. people/groups only) and **Locations to include** (Mailboxes and sites / Mailboxes only / Sites only)
4. Select the matching account and confirm via **Manage sources** that both Mailboxes and Sites are selected (1/1 each in this implementation)
5. Optionally configure the **Endpoint DLP** tab with a date range and the same subject user if endpoint-side evidence is in scope (requires DLP endpoint evidence collection already configured)
6. Select **Add to scope**

### 4. Run the Audit Search and Confirm Items Prepared

1. Monitor the **Activities** tab for the `Audit search` and `Add to scope` activities to reach **Completed** status
2. Confirm the **Analysis** tab shows the expected item count under **Items prepared for AI** (10/10 in this implementation)

### 5. Categorize with AI

1. From the **Analysis** tab, select **Categorize**
2. Review the resulting category list and per-item category tags once complete (11 categories identified across 10 items in this implementation)

### 6. Use AI Search (Preview)

1. Toggle from **Standard** to **AI Search (preview)**
2. Enter a natural-language question in **Describe what you are looking for** (e.g., "Which files contain credit card numbers?")
3. Review the AI-generated summary, cited files, and per-result relevance score

### 7. Examine High-Interest Files

1. Select one or more items from the evidence list
2. Select **Examine**
3. Choose an **Examination type** (e.g., "Personal Data: Identify and extract personal data from the selected items," or a Credentials examination)
4. Select **Examine** to run the analysis
5. Open the resulting entry under **Examination results** to review the structured findings table (contains personal data, risk level, type of personal data, personal data found)

### 8. Track Mitigation

1. From the Examine results, select **Add to mitigation** for confirmed high-risk items
2. Under the **Mitigation** tab, track status (e.g., Completed) per item
3. Use **Update status**, **Delete**, **Download list**, or **Add to purge queue** as needed

### 9. Review and Export the Audit Trail

1. Open the **Activities** tab to confirm every action (Audit search, Add to scope, Categorize, Examine) is logged with Created/Completed timestamps, duration, and the performing account
2. Use **Download list** to export the activity history for the case file

## Validation

See [03-validation.md](03-validation.md) for the full test case list.

## Best Practices

See the README's Best Practices and Operational Runbook sections for the condensed, repeatable procedure.

## Security Notes

- Investigation content may include highly sensitive personal and financial data (as seen in the Examine results) — restrict investigator/reviewer role assignment under least-privilege principles
- Treat exported mitigation and activity reports as sensitive documents subject to the same handling controls as the underlying investigation data
