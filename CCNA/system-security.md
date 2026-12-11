# System Security: Choosing Security Data and Interpreting Searches

> **Review status:** Revised using Week 4 Activities 4.1–4.3. The source records describe interpretation of supplied walkthrough views, not independently executed searches. Actual lab-feedback evidence and confirmation of the required AI query-review record remain outstanding. Exact course-template alignment and public-page readability have not been verified.

## Intended reader and analyst question

**Reader:** An entry-level SOC analyst or teammate reviewing authentication activity.

**Question:** Within a defined time window, which recorded sign-in attempts failed, was a successful sign-in also recorded, and what additional evidence is needed before deciding whether the activity is suspicious?

**Purpose:** Select relevant security data, explain what a search includes and excludes, and report conclusions without overstating the evidence.

## Security data selection

| Source category | Example | Useful information | One limitation |
| --- | --- | --- | --- |
| Authentication | Microsoft Entra ID sign-in logs | Time, account, application, source IP, outcome, and failure details | A failed sign-in alone does not establish malicious intent or account compromise. |
| Endpoint | Endpoint detection and response process events | Device, process, parent process, user context, and event time | A device without functioning telemetry can leave gaps in the record. |
| Network | Firewall connection logs | Source and destination addresses, ports, time, and allowed or blocked action | A permitted connection does not establish what happened inside the application. |
| Cloud | Cloud audit logs | Actor, operation, target resource, time, and outcome | Only collected and retained operations are available for review. |

Choose authentication data first for a sign-in question. Use endpoint, network, and cloud records to test related explanations. Microsoft documents the identity, application, resource, and authentication details available in Entra sign-in records [1].

## Ordered procedure

1. **Define the question and time scope.** Write one answerable question. Record the start, end, timezone, and boundary convention, such as start inclusive and end exclusive. Use event time consistently and note delayed ingestion or clock differences.
2. **Choose the data.** Identify the relevant source, index or dataset, and event types. Confirm that collection and retention cover the period. Record unavailable sources; missing data is not evidence that no activity occurred.
3. **Inspect fields before filtering.** Read sample raw events. Verify the timestamp, account, IP address, application, event identifier, and outcome fields. Check the source's actual field names and status values rather than assuming they match a tutorial. Note null values and possible duplicate records.
4. **Explain filters and transformations.** Begin with the source and time window, then add account, IP, application, or outcome restrictions as needed. Record what each restriction excludes. Compare a narrow search with a broader one. A transformation such as `stats count by user, outcome` summarizes matching records and removes individual event detail from the displayed result [2]. Preserve a separate chronological event view.
5. **Record observations and uncertainty.** State the count, scope, and visible sequence. Separate observations from hypotheses. Say “three matching failure records” rather than “three attacks.” Consider legitimate password mistakes, automated retries, shared IP addresses, and incomplete telemetry. A zero-result search may reflect a field mismatch or missing collection.
6. **Identify corroboration or escalation.** Check related sign-ins, authentication details, device activity, and relevant cloud operations. Correlate using suitable identifiers and time, recognizing that shared addresses and timing alone are imperfect links. Escalate according to the team's policy if suspicious activity is corroborated or important uncertainty remains. Include the question, time scope, query, observations, limitations, and next requested check. Do not take disruptive action solely because failures exist.

## Original illustrative example: invented training data

**All rows below are invented.** `training-user-01`, `TrainingPortal`, and the documentation IP addresses are fictional examples. These rows are not exported lab results or vendor assessment answers.

**Scope:** November 1, 2026, from 14:00:00 UTC inclusive to 14:10:00 UTC exclusive. Each row represents one distinct simulated authentication event for `TrainingPortal`.

| Event | Time (UTC) | User | Source IP | Outcome |
| --- | --- | --- | --- | --- |
| T01 | 14:01:00 | training-user-01 | 192.0.2.10 | failure |
| T02 | 14:02:00 | training-user-01 | 192.0.2.10 | failure |
| T03 | 14:03:00 | training-user-01 | 192.0.2.10 | failure |
| T04 | 14:04:00 | training-user-01 | 192.0.2.10 | success |
| T05 | 14:05:00 | training-user-02 | 198.51.100.20 | failure |

### Filter comparison

The following is **pseudocode, not executable SPL or KQL**. `training_auth` is an invented dataset, and the field names describe only the table above. No query was run in a SIEM.

```text
BASE = training_auth events where
       event_time >= 2026-11-01T14:00:00Z and
       event_time <  2026-11-01T14:10:00Z

BROAD = BASE where user = "training-user-01"
NARROW = BROAD where outcome = "failure"
SUMMARY = count NARROW records grouped by user and source_ip
```

| View | Expected matching rows | Supported interpretation |
| --- | --- | --- |
| Base | T01–T05: 5 records | The fixture contains events for two accounts. |
| Broad account filter | T01–T04: 4 records | Three failure records precede one success record for this account. |
| Narrow failure filter | T01–T03: 3 records | Three failures match; the filter excludes the successful event. |
| Summary transformation | 1 group with count 3 | Three matching failures share an account and IP; the summary does not show the later success. |

**Interpretation:** The failure-only view cannot answer whether any sign-in succeeded. The broader account view supplies that context. However, the success does not establish who controlled the account or whether the access was authorized. The original question requires both outcome types and follow-up evidence.

**Validation status:** Manual inspection of this five-row fixture gives the expected counts above. This is a fixture check performed during AI-assisted drafting, not a student-run SIEM test. Query execution, real field mapping, ingestion, and timestamp parsing remain untested.

## Reflection

### Skills

Security-source selection, time scoping, field inspection, filter interpretation, evidence labeling, uncertainty reporting, and analyst handoff writing.

### What I did

I revised the methods documented in my Week 4 activity records into a procedure another analyst can follow. In Activity 4.1, *Evidence in the cloud*, I examined how cloud audit events describe activity and how excluded action types limit what a search shows. I also noted that the visible event times do not establish the selected time range or timezone, and that inconsistent source information needs clarification before linking results to an alert.

In Activity 4.2, *Through the Looking Glass*, I used the supplied sign-in views to distinguish a failed attempt from a successful login. I considered how filtering to one account can hide related activity involving other accounts. In Activity 4.3, *Infected*, my initial prediction focused on the Windows event-log sourcetype. The walkthrough showed why I also needed to inspect the log channel and application/provider fields, then distinguish matching events from grouped host summaries.

I interpreted vendor-provided views for these activities; I did not run the searches myself. This public artifact carries forward my reasoning without reproducing the walkthrough's account names, addresses, hostnames, scores, screenshots, or answer-specific results. The example above is separately invented training data. No specific Week 3 activity is claimed here because this revision is grounded in the available Week 4 records.

### Evidence

My supporting records are Week 4 Activity 4.1, Activity 4.2, and Activity 4.3. Their reusable lessons map to this procedure as follows:

| Original work | Sanitized observation recorded in my work | Application in this playbook |
| --- | --- | --- |
| Activity 4.1: Evidence in the cloud | Excluded action categories, an unclear time scope, and inconsistent source information limited interpretation. | Steps 1, 4, and 5 require explicit boundaries, exclusions, and uncertainty. |
| Activity 4.2: Through the Looking Glass | The displayed outcome supported a failed attempt; an account-only view omitted other account activity. | Steps 3–5 require checking outcome fields and comparing narrow and broad views. |
| Activity 4.3: Infected | The source channel and provider had different roles, and grouped host rows were not event or infection counts. | Steps 2–4 require field inspection and an explanation of transformations. |

The tables and invented fixture in this artifact demonstrate the revised method. Original screenshots, completion evidence, and full AI records belong in the private course submission. The [disclosure below](#sanitized-week-4-query-review-disclosure) identifies the checks documented in my records and separates those from unverified AI-review requirements.

### AI use and verification

ChatGPT assisted with preparing the Week 4 records and with drafting and revising this portfolio artifact. The current revision was checked against all three saved activity records. Those records support the observations summarized here, but do not by themselves establish a complete historical AI query-review exchange. See the disclosure below for the documented checks, execution limits, and remaining verification requirement.

### What I learned

Choosing the general data type is only the starting point. I also need to understand the fields, filters, time scope, and transformations. A failed sign-in does not prove that someone gained access. A group of antivirus messages does not establish how many infections occurred or whether remediation is complete. A filtered cloud search cannot show activity it deliberately excludes. These activities taught me to state what the evidence supports and identify what I would check next.

### Cybersecurity connection

These habits support authentication triage, endpoint investigation, and cloud activity review. They help me avoid turning a limited observation into an unsupported incident claim. Corroborating activity across sources is especially important before deciding that an account or endpoint is compromised.

### Professional connection

A teammate needs to know what I reviewed, what I did not test, and why I reached my conclusion. Clear source labels, reproducible scope, and accurate execution statements make the handoff easier to trust. Sanitizing this public artifact also demonstrates that I can explain my work without exposing unnecessary identifiers or private course evidence.

### Change made after feedback

**Documented revision:** My initial Activity 4.3 prediction identified the Windows event-log sourcetype as the starting point. After reviewing the walkthrough, I expanded that approach to distinguish the source channel from the application/provider and explain what the grouped output represents. This change appears in Steps 2–4 and in the evidence table.

**Feedback requirement still pending:** This is a revision after learning from the walkthrough, not a verified response to instructor or peer feedback. The available activity records do not include lab-submission feedback. Add one actual feedback point and the resulting change before claiming this requirement is complete; keep the original private feedback out of the public artifact.

## Sanitized Week 4 query-review disclosure

This disclosure links the Week 4 records to the revised procedure. It summarizes checks documented in those records without publishing account identifiers or walkthrough answer results. It does **not** claim that those checks were part of an independently verified AI query-review exchange.

| Required field | Supported record and remaining limits |
| --- | --- |
| Tool and date | ChatGPT assisted with Week 4 record preparation and this artifact on November 15, 2026 (Eastern). The exact date and tool for any separately required AI query-review exercise still need confirmation from the private course record. |
| Purpose and work reviewed | Organize interpretations of the supplied cloud, authentication, and Windows application-log views in Activities 4.1–4.3, and turn the lessons into a reusable procedure. No live operational investigation was performed. |
| Check 1: authentication interpretation | Activity 4.2 records a comparison of the login interpretation with the displayed outcome and failure reason. The evidence supports a failed attempt, not a successful login. It does not establish the outcome of every other event or the identity of the person attempting access. |
| Check 2: transformation interpretation | Activity 4.3 distinguishes matching records from grouped host rows and explains that the transformation lists distinct messages per host. It does not count infections or preserve the event timeline. The saved record supports this distinction; no student-run query is claimed. |
| Corrections reflected in the records | The interpretation separates failed attempts from successful access, event totals from host summaries, and detections from confirmed execution or remediation. Activity 4.1 also flags inconsistent source information rather than silently treating the results as a confirmed match to the alert. The records do not identify which statements, if any, corrected a specific AI response. |
| Execution status | All three activity records state that I interpreted supplied vendor views and did not run the searches myself. The original example in this artifact is an AI-assisted manual fixture check; its pseudocode was not executed in a SIEM. |
| Final analyst judgment | The views provide leads for further review, not proof of unauthorized access, malicious intent, or complete remediation. I would inspect original event details and outcomes, resolve scope or source inconsistencies, and corroborate relevant device and account activity before escalating under team procedures. |

**Remaining course-evidence requirement:** Confirm the required query-review exchange using the private Blackboard record: actual tool/date, two checks performed on the AI suggestions, any correction or rejection, and the final student judgment. The activity records contain useful verification reasoning, but they do not establish that complete exchange. This publication revision does not create or backdate that evidence, and no additional AI interaction is required solely to publish.

**Artifact-drafting verification:** During initial drafting, the assistant consulted Microsoft sign-in documentation and Splunk's aggregation documentation and checked the invented fixture manually. During this revision, the assistant read the current Activity 4.1–4.3 records and matched the reflection to their contents. These assistant checks are separate from the student's historical course verification. The final student review remains pending.

## Sources

1. Microsoft Learn. [Learn about the sign-in log activity details](https://learn.microsoft.com/en-us/entra/identity/monitoring-health/concept-sign-in-log-activity-details). Informs field inspection and authentication-context review.
2. Splunk Documentation. [stats — SPL Search Reference](https://help.splunk.com/en/splunk-enterprise/spl-search-reference/9.2/search-commands/stats). Informs the distinction between individual matching records and grouped statistical results.

3. Cisco Networking Academy / Splunk. *Data and Tools for Defense Analysts*: Activity 4.1, *Evidence in the cloud*; Activity 4.2, *Through the Looking Glass*; and Activity 4.3, *Infected*. Informed the source-selection, filter-scope, and transformation lessons summarized from my Week 4 records. Course access may require a login; vendor views and assessment content are not reproduced here.

Course references: [Portfolio artifact template](https://github.com/Hush1e/cybersecurity-playbook-template/blob/main/artifact-template.md) and [repository instructions](https://github.com/Hush1e/cybersecurity-playbook-template/blob/main/instructions.md). Exact template alignment is pending because these pages were inaccessible during drafting.

## Before publishing

- [ ] Review the reflection against my work and add an actual lab-feedback point with the resulting revision.
- [ ] Add any required Week 3 connection from my original notes; this revision currently documents Week 4 only.
- [ ] Compare the headings with the course artifact template and apply the repository instructions.
- [ ] Confirm that the Week 4 disclosure records two actual checks, corrections, and final analyst judgment.
- [ ] Review for identifiers, credentials, private feedback, assessment answers, and copied answer keys. Keep completion screenshots and full AI records in Blackboard.
- [ ] Add this content to `playbook/system-security.md`; preserve existing material if that page already exists. If stored separately, link the full artifact from the System Security page.
- [ ] Preview the tables, code block, headings, and disclosure link on the rendered GitHub Pages site.
- [ ] Open the published Pages URL in a signed-out/private browser window and confirm it is readable. Record the URL and check date privately. This has not yet been verified.
- [ ] Confirm that you control the repository and will retain access after graduation.