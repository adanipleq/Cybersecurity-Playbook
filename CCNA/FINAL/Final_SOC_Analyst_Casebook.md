[Niple_Final_SOC_Casebook.md](https://github.com/user-attachments/files/36277901/Niple_Final_SOC_Casebook.md)
# Final SOC Analyst Casebook

**Ada Niple** · Cisco CCNA Security · Autumn 2026  
**Project** · SOC Analyst Casebook · December 13, 2026
# AI Clarification: I only used chatgpt edu to format my files into a better and more readable condition.

## 1. Project Overview

My goal was to decide what I could responsibly tell the next analyst. In the Frothly sign-in walkthrough, I could confirm that one attempt failed. In the Cisco Wireshark lab, I could read a Telnet session and identify encrypted traffic in the browser and SSH captures. Neither activity established account compromise.

The Week 6 Cyber Hygiene report is a separate research case. It describes findings at the time of a sample assessment. Week 8 Case A is a separate Splunk handoff simulation. Its disposition was Undetermined when I reviewed it. Each case has its own evidence IDs, source and decision.

## 2. Investigation 1 · Frothly sign-in review

**Investigation question.** What does the expanded sign-in event tell me about the attempt, and what else would I need before escalating it?

**Tool and purpose.** I interpreted the supplied Azure sign-in views in Splunk Activity 4.2. I used the IP-filtered view to understand the scope and the expanded event to read the outcome.

**Evidence status.** SPL-01 and SPL-02 come from a guided walkthrough. I did not run the search. The event date is August 20, 2018. My private activity record identifies the fields I read.

## 3. Investigation 2 · Cisco protocol evidence

**Investigation question.** Which parts of a session could I read in my own captures, and which questions would require a server or endpoint log?

**Tools and purpose.** I captured browser, localhost Telnet and localhost SSH traffic in CSE-LABVM for Wireshark Lab 2.4.8. I used the display filters, Packet Details and Follow TCP Stream to compare setup with session content.

**Evidence status.** WS-01 through WS-03 come from my November 22 captures. The private Week 5 worksheet shows the browser, Telnet and SSH screenshots on pages 2, 3 and 4 respectively. The Telnet and SSH sessions took place inside the VM.

## 4. Evidence Index

The original five columns and twelve entries below are carried forward from Milestone 3. Private document paths identify records in the Blackboard evidence package. Capture filenames refer to private lab originals; raw captures are excluded from the package. Week 4 uses the event date, Week 5 the collection date, Week 6 the report date and Week 8 the review date.

| ID | Source/activity and observation context | File or link | Relevant fact | Limitation |
|---|---|---|---|---|
| **SPL-01** | Week 4 Activity 4.2, supplied Splunk guided view. The walkthrough searched Azure sign-in events for `training source IP` with `sourcetype=ms:aad:signin`. | `evidence/Niple_W4_Activity42.docx` | The supplied view showed 51 events on August 20, 2018: 11 for `training account A` and 40 for `training account B`. | Counts are events, not necessarily separate sessions. I interpreted the walkthrough and did not run the search myself. The accounts are part of a fictional training scenario. |
| **SPL-02** | Week 4 Activity 4.2, expanded event for Kevin’s account in the supplied Splunk view. | `evidence/Niple_W4_Activity42.docx` | One event showed a failed sign-in at 11:42:37 UTC. The failure reason indicated an invalid username or password. The event listed the Office 365 Portal, macOS, and Chrome 67.0.3396. | It does not identify who made the attempt, prove all attempts failed, or show whether the account was later disabled. |
| **WS-01** | Week 5 Wireshark Lab 2.4.8, personally captured browser traffic in CSE-LABVM. Display filter: `http or tls`. | `evidence/Niple_W5_Wireshark-v2.docx`; raw capture `Part1_Browser_2026-11-22.pcapng` (private) | The capture had 167 packets. The TLS 1.3 handshake was visible, but application data after the handshake was encrypted. Frame 14 showed Client Hello, frame 16 showed Server Hello, and frame 20 showed encrypted Application Data (private screenshot, p. 2). | The encrypted payload does not reveal the exact webpage content or user actions. This was one lab session, not evidence of malicious activity. |
| **WS-02** | Week 5 Wireshark Lab 2.4.8, personally captured Telnet traffic on loopback `127.0.0.1`. Filter: `telnet`; Follow TCP Stream used to inspect the lab session. | `evidence/Niple_W5_Wireshark-v2.docx`; raw capture `Part2_Telnet_2026-11-22.pcapng` (private) | The capture had 633 packets; 48 matched the Telnet filter. The login text and typed commands appeared in plain text. The private stream screenshot is on p. 3. | This was localhost traffic inside a lab VM, not traffic across a physical network. The raw capture included sensitive lab credentials, which were redacted from the submitted evidence. |
| **WS-03** | Week 5 Wireshark Lab 2.4.8, personally captured SSH traffic on loopback `127.0.0.1`. Filter: `ssh`. | `evidence/Niple_W5_Wireshark-v2.docx`; raw capture `Part3_SSH_2026-11-22.pcapng` (private) | The capture had 60 packets and no dropped packets. It showed SSH version banners and key exchange, followed by encrypted traffic. Frames 4 and 6 show the banners. See the private screenshot on p. 4. | It does not show the password, commands, or whether the login succeeded. This was a local practice session. |
| **VULN-01** | Week 6 Cyber Hygiene report research. Review of the sample report dated February 4, 2024. | `evidence/Niple_W6_427LAB.docx`; [sample Cyber Hygiene report](https://mccmeetingspublic.blob.core.usgovcloudapi.net/mangumok-meet-4e68e0eeaa63422eba40bf865ed5bbf1/ITEM-Attachment-001-53fe281a5382435b88a0fbb825f6fed9.pdf) | The report lists an Ivanti Connect Secure multiple-vulnerability finding as High, with a CVSS score of 7.8, affecting three hosts. | This is a finding in a dated sample report, not evidence of a current vulnerability on a real system. In the linked PDF, the vulnerability table appears in Section 10 as Table 7; Table 6 is the severity count table. |
| **VULN-02** | Week 6 research, Tenable reference for the Sun ONE JSP source disclosure finding. | `evidence/Niple_W6_427LAB.docx`; [Tenable reference](https://www.tenable.com/plugins/nessus/11658) | Tenable lists CVE-2003-0411. A specially changed request could expose JSP source code that may contain sensitive information. | The reference applies to a specific older product. The report does not show that anyone accessed source code. |
| **VULN-03** | Week 6 research, Tenable reference for the SSH Terrapin finding. | `evidence/Niple_W6_427LAB.docx`; [Tenable reference](https://www.tenable.com/plugins/nessus/187315) | Tenable lists CVE-2023-48795. The weakness may let a man-in-the-middle attacker interfere with SSH integrity checks. Tenable recommends an update with key-exchange protections or disabling affected algorithms. | A scanner finding does not prove an attack occurred. Tenable notes that this check looks at supported algorithms and does not check software versions. |
| **E1** | Week 8 Splunk 2.6, Case A · December 11 review · Analyst Queue, Investigations filter | Private: Niple_Splunk_2_6_Private_Handoff.md | I found Case A in the filtered queue. | Queue membership alone does not establish severity. |
| **E2** | Week 8 Splunk 2.6, Case A · December 11 review · Attached findings | Private: Niple_Splunk_2_6_Private_Handoff.md | My earlier findings were visible in Case A. | The additional event search was still pending. |
| **E3** | Week 8 Splunk 2.6, Case A · December 11 review · Info panel, Status | Private: Niple_Splunk_2_6_Private_Handoff.md | In Progress at review. | Status describes the workflow stage. |
| **E4** | Week 8 Splunk 2.6, Case A · December 11 review · Info panel, Disposition | Private: Niple_Splunk_2_6_Private_Handoff.md | Undetermined at review. | A true positive had not been established. |

## 5. Investigation Findings

### 5.1 Frothly · One event has a known outcome

The IP-filtered view returned 51 records across two training accounts (SPL-01). At 11:42:37 UTC, the expanded event showed a failure because the username or password was invalid (SPL-02). Counting records could not tell me which other attempts succeeded, how many sessions occurred, or who supplied the credentials.

An application retrying an old password could produce the same failure. I would ask Tier 1 to compare the account’s surrounding sign-ins across addresses, inspect the outcome, device and application, and ask the identity administrator about approved VPN use. An unexpected success from an unfamiliar device would justify senior review. The evidence available here supports follow-up; it gives me no basis to disable the account.

### 5.2 Wireshark · Visibility depends on the session stage

The Telnet stream exposed login and terminal text (WS-02). The browser showed Client Hello in frame 14, Server Hello in frame 16, and encrypted Application Data in frame 20 (WS-01). I cannot identify a captured HTTP frame showing readable page content. The SSH banners in frames 4 and 6 were readable, while the session content after key exchange was encrypted (WS-03).

An ordinary authorized SSH session would produce that pattern too. If the question were whether a login succeeded, I would correlate the time and endpoints with the server’s authentication record. For a question about commands, I would request authorized session or endpoint logs. I would escalate a mismatch with approved activity or corroborating evidence of unauthorized access. An encrypted packet alone leaves that decision open.

### 5.3 Cyber Hygiene · Scope of the sample report

Table 7 records a High finding on three hosts at the time of the February 4, 2024 report (VULN-01). The Sun ONE and Terrapin references describe different product conditions (VULN-02–03). A host may have changed since the assessment. For a current exposure decision I would ask its owner for current inventory, the applicable configuration and a recent authorized scan. I have no current host results to rank.

## 6. Incident Response Method

| Stage | Owner and decision | What to record or verify |
|---|---|---|
| Prepare | Initial analyst defines the case question, authorized sources and time window. | Record the case ID, source, timezone and any collection gaps. |
| Preserve | Initial analyst retains the original in approved private storage and analyzes a working copy. | Record collection context, access, filter and evidence ID. Link a sanitized excerpt for public use. |
| Analyze | Initial analyst tests the alert against an individual event and a plausible alternative. | Document event outcome, contradictory evidence and the next check that could change the decision. |
| Hand off | Initial analyst retains the note until a receiving analyst accepts ownership. Senior reviewer assesses disposition. | Name the recipient, specific decision, pending checks and acceptance time when known. |
| Respond | Authorized incident lead approves scope. Identity or system owner carries out any approved change. | Log approver, action, time, expected effect and rollback condition. |
| Verify recovery | System owner tests intended access; analyst checks logging and the original symptom across an agreed observation window. | Compare with baseline. If the symptom recurs or logging fails, reopen the case. Record outstanding risk and obtain closure approval. |

These response and recovery steps describe how I would proceed if authorized. My case records end before containment or recovery.

## 7. Escalation and Analyst Handoff Example

**Week 8 · Case A only.** I own the training note. The proposed recipient is a senior SOC analyst. E1 locates the case in the queue and E2 locates the attached findings. E3 and E4 document different fields. I would keep the disposition open while asking whether nearby sign-in records support a true positive.

**Decision requested.** Compare account, timestamp and outcome around the alert time and attach relevant events. Ask the senior analyst whether those events support a change of disposition. Additional collection, handoff acceptance and any response action remained pending at the time of the simulation.

## 8. Portfolio Artifacts

[Personal repository](https://github.com/adanipleq/Cybersecurity-Playbook) · [CCNA portfolio folder](https://github.com/adanipleq/Cybersecurity-Playbook/tree/main/CCNA)

| Artifact and knowledge area | What a visitor can reuse |
|---|---|
| [Data-to-Decision · System Security](https://github.com/adanipleq/Cybersecurity-Playbook/blob/main/CCNA/week8/system-security.md) | A method for choosing sign-in data and checking how a narrow filter changes a conclusion. |
| [Protocol Evidence · Connection Security](https://github.com/adanipleq/Cybersecurity-Playbook/blob/main/CCNA/week8/connection-security-wireshark-protocol-analysis.md) | A capture comparison and a field-level test for an AI-proposed display filter. |
| [Incident Triage and Escalation Playbook · Organizational Security](https://github.com/adanipleq/Cybersecurity-Playbook/blob/main/CCNA/week8/Niple_Professional_Practice_Artifact_3.md) | A decision table for case status, uncertainty, ownership and escalation. |

These are the GitHub targets for the three Markdown filenames from my latest Milestone 3 portfolio. Signed-out access remains unverified. The public package includes local copies and a navigation page. The private package contains the course evidence and briefing record.

## 9. Week 8 AI Handoff and Verification Record

I reused the original Splunk 2.6 exchange. The assignment prompt asked ChatGPT to draft a 120-word escalation using my notes and to distinguish proposed actions from completed work. The response proposed a senior SOC analyst as recipient. The private handoff record contains the prompt, the actual response and the final note I approved.

| Claim in the draft | Check against original simulation | My judgment |
|---|---|---|
| Case A was In Progress (E3). | I compared the draft with Status in the Info panel. | Matched. I kept the workflow status. |
| Disposition was Undetermined (E4). | I separately read Disposition in the same panel. | Matched. I left the true-positive decision open. |

I accepted the draft as written. The original findings were attached. Searching for additional events was still a proposal. I had recorded how to add a response plan; my notes show no implementation.

**Other AI records.** In Week 5 I tested Gemini’s proposed Wireshark filter. It passed the syntax check and returned zero SSH matches. First I checked the protocol fields in Packet Details. Then I compared TCP segment length in SSH frames 1–3 with payload-bearing frame 4. I kept the Telnet field and changed the SSH condition to use the observed SSH protocol and positive segment length. The private worksheet, pages 5–6, contains my prompt, recorded response and corrected filter. My Week 4 analysis has traceable event checks, but the original AI query-review exchange and my decision on its suggestion remain missing. Week 6 stays a report interpretation. ChatGPT helped organize and format the casebook.

## 10. Revision Record and Final Analyst Briefing

| Feedback or review | Change and location |
|---|---|
| Milestone 2 instructor requested a frame or stream for readable HTTP. | I narrowed section 5.2 to frames 14, 16 and 20. The index points to the corresponding private screenshot. |
| Instructor requested original AI records and source checks. | Section 9 identifies the Week 5 verification record and both Week 8 checks. It keeps the Week 4 gap visible. |
| The original Artifact 2 submission pointed to threat-report work. | Section 8 links the Week 5 protocol artifact under Connection Security. The Week 6 report has its own finding in section 5.3. |
| December 11 anonymous peer review concerned AI formatting. | I split the spoken handoff into observations, uncertainty and next action. I independently clarified the decision requested from the senior analyst. |

**Final briefing · Case A · approximately 60–75 seconds**

I’m asking a senior SOC analyst to review Case A in the Splunk simulation. I found it in the Analyst Queue with the Investigations filter (E1) and confirmed that my earlier findings were attached (E2). In the Info panel, the status was In Progress (E3). The disposition was Undetermined (E4). That last field is why I’m leaving the case open.

The IP address was flagged as suspicious. I still don’t know who signed in. The account owner using that address is one possible explanation.

My next check would be to find sign-in events around the alert time, compare the account, timestamps and outcomes, and attach the relevant events. Then I would ask the senior analyst whether those events support a true-positive disposition or whether we need more evidence. At handoff, the search was still pending. Any change to the disposition or response action would need approval.

**Reviewer follow-up.** My anonymous peer gave general positive feedback and suggested changing how AI formatted the Markdown. My response was to break the script into shorter speaking paragraphs. The peer did not identify a specific unsupported inference or unclear next action, and the record contains no separate technical question from the reviewer. The dated feedback, initial script and revised script are in the private briefing document.

## 11. Final Reflection

The biggest change in my work was learning when to stop a claim. I could count 51 sign-in events, but I had to open one event to see what happened on that attempt. In Wireshark, I had written about readable HTTP because I knew what HTTP can expose. When I went back to my evidence, I could point to a TLS handshake and encrypted data. That is the conclusion I kept.

I also learned to give the next analyst a decision they can actually make. In Case A, asking someone to “review the events” was too broad. Asking whether the account, time and outcome support a true positive explains why the next check matters. It also makes clear where my work ended.

## 12. Final Production Checklist

| Item | Status and next action |
|---|---|
| Casebook, index and briefing | Final PDF and Markdown prepared. All twelve original index entries retained. Initial and revised briefing and dated peer feedback packaged privately. |
| Private records | Submit the private package in Blackboard. It includes the Week 4 activity, Week 5 worksheet with screenshots and AI checks, Week 6 research, Week 8 AI handoff and dated briefing. |
| Week 4 AI exchange | Open. Ada to retrieve the original exchange if available or disclose the gap to the instructor. |
| Public access and ownership | Ada to check the three artifact URLs from the personal account while signed out, correct any differing path, and retain the local portfolio copy. |
| Briefing evidence | The December 11 peer review is documented. If a live presentation or technical reviewer question needs separate proof, obtain that confirmation from the reviewer or instructor. |
