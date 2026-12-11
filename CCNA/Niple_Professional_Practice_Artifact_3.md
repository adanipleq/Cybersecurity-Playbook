# Triage and escalation handoff

Ada Niple | CCNA SOC Analyst | Fall 2026

Portfolio and Professional Practice Artifact 3 | Organizational Security

## My triage method

In my earlier sign-in investigation, I learned that an event count tells me how much activity a search returned. I had to read the result of an individual event to learn what happened on that attempt. I used the same approach in Splunk 2.6. I tied each statement to something I could point to in the investigation.

For a shift handoff, I keep the case label with each finding, record where I saw it, and check the workflow status separately from the disposition. This gives the incoming analyst a way to verify my observations before deciding what to do next.

## Observations during the simulation

| Evidence ID | Where I checked | What I observed in Case A |
| --- | --- | --- |
| E1 | Analyst Queue, after applying the Investigations filter | I saw the investigation in the filtered queue. |
| E2 | Investigation, after I added findings | I saw the findings I had attached earlier. |
| E3 | Info panel, Status field | The status was In Progress when I reviewed it. |
| E4 | Info panel, Disposition field | The disposition was Undetermined at the time of review. |

## Triage decision table

| Evidence available | Decision | Reason |
| --- | --- | --- |
| The case and its findings were visible (E1, E2). | Reference the attached findings in the handoff. | The next analyst can locate the material I reviewed. |
| The case was in progress and its disposition was undetermined (E3, E4). | Keep the true-positive decision open. | These fields document the stage of review. They do not establish who signed in. |
| The sign-in activity still needed review. | Propose searching near the alert time and adding relevant events for a senior SOC analyst. | The additional events could help explain why the address appeared suspicious. |

## Analyst-reviewed handoff

**Scope and evidence.** During Splunk 2.6, I located Case A in the filtered Analyst Queue (E1) and confirmed that my earlier findings were attached (E2). At review, the case was In Progress (E3), with an Undetermined disposition (E4).

**Uncertainty and alternative explanation.** I still needed to determine whether the findings supported a true positive and whether I had enough evidence to move to the next response step. One possibility was that the account owner signed in normally from an address flagged as suspicious. The observations above leave that explanation open.

**Proposed next step and receiving role.** I proposed searching for sign-in events around the alert time and adding relevant results for a senior SOC analyst to review. I had already attached the earlier findings. The follow-up search was still pending when I approved the handoff wording.

## Verification and limits

| Claim I checked | Source I used | My result |
| --- | --- | --- |
| The investigation was In Progress. | Original simulation view, Info panel, Status (E3). | Matched. I kept the wording. |
| The disposition was Undetermined. | Original simulation view, Info panel, Disposition (E4). | Matched. I kept the wording. |

I also checked the action wording. I approved the private draft as written because it described the additional search as a proposal. I recorded the steps for adding a response plan. My notes do not document applying one or a senior analyst accepting the case.

## Professional practice mapping

| Practice area | How I demonstrated it |
| --- | --- |
| Evidence analysis | I linked four observations to their sources and kept a possible explanation open for further review. |
| Incident communication | I identified the senior SOC analyst as the proposed recipient and described the search I recommended. |
| Documented response decisions | I verified two claims, recorded the pending search and approved the handoff wording. |

**Sanitized AI disclosure.** ChatGPT helped draft the handoff. I checked the two fields against the simulation and made the final decision to accept the wording. Activity screenshots appeared in the drafting conversation. This portfolio summary omits screenshots, account names and private identifiers.

**References**  ·  Ada Niple, SOC Analyst Investigation Plan, Milestones 1-2.  ·  [NIST SP 800-181 Rev. 1, NICE Workforce Framework](https://csrc.nist.gov/pubs/sp/800/181/r1/final) (basis for the task-based mapping).  ·  [Course artifact template](https://github.com/Hush1e/cybersecurity-playbook-template/blob/main/artifact-template.md).