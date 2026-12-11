SOC Analyst Casebook — Milestone 3

Author: Ada Niple
Course: Cisco CCNA / Cybersecurity coursework
Status: Working analysis draft - not final product
Date: December 11, 2026 (revised from November 22)
AI USE: I used ChatGPT Edu to organize and input my work into a markdown format that could be read and used as reference with an index.

Scope notes: This draft uses evidence from separate course activities. The Splunk sign-in walkthrough, Wireshark protocol lab, and Cyber Hygiene report research are different scenarios. They are not evidence of one shared incident. Week 8 Case A appears separately as a handoff simulation.
1. Revised purpose, scope, and success criteria
Purpose
This casebook shows how an entry-level SOC analyst can review security evidence, explain what it supports, and identify what to check next. It uses course activities to practice careful analysis and clear handoffs. It does not claim that the lab activity findings describe a real attack against the student or one organization.
Scope
This draft uses three completed activities:
- Week 4 Splunk Activity 4.2: a supplied walkthrough of Azure sign-in events for fictional Frothly accounts.
- Week 5 Wireshark Lab 2.4.8: packet captures I made in the CSE-LABVM virtual machine to compare browser, Telnet, and SSH traffic.
- Week 6 Cyber Hygiene report research: findings in a sample report and related vulnerability research.
The activities stay separate. The Splunk evidence is from a vendor-provided guided view, and I did not run the searches myself. The Wireshark captures are from my own lab work. The Cyber Hygiene findings come from a sample report and public reference pages; they are not proof that a live system is currently vulnerable.
Success criteria
This casebook will be successful when it:
- Has at least six evidence items from at least two completed activities.
- Records the source, context, file or link, relevant fact, and limitation for each item.
- Connects each analysis conclusion to evidence IDs.
- Includes an alternative explanation and a next check for each analysis entry.
- Gives a cautious follow-up recommendation and identifies unresolved facts.
- Separates public, sanitized evidence from private raw files and sensitive information.
Incident-response method
1. Identify my source. I start by recording where the evidence came from and what its date means. A date on a vulnerability report tells me when the finding was reported. I still need current records to say anything about a host today.
2. Read one record closely. In Splunk, I needed the result of Kevin’s individual sign-in to tell what happened. In Wireshark, I needed to see which packets my filter actually returned.
3. Consider another explanation. I write down one other explanation that fits what I saw and the specific record I would check to tell the difference.
4. Make the next step clear. In a handoff, I say what I checked, what is still open, and who I would ask to review it. The authorized owner decides whether to change account access, contain a system, or update the disposition.
Response to Milestone 1 feedback
Milestone 1 feedback: none, I did not complete milestone 1 on time.
What I changed: I used the feedback I received on Milestone 2 to revise the Wireshark conclusion and document my AI checks. The changes are recorded in section 5. 
2. Evidence index
The filenames in this index identify private course records for Blackboard. The Week 4 date is the event date, November 22, 2026 is the Week 5 capture date, and February 4, 2024 is the Week 6 report date. My Week 4 and Week 6 review dates are unrecorded. Public portfolio drafts contain sanitized summaries.
ID	Source/activity and observation context	File or link	Relevant fact	Limitation
SPL-01	Week 4 Activity 4.2, supplied Splunk guided view. The walkthrough searched Azure sign-in events for the training source IP with sourcetype=ms:aad:signin.	Niple_W4_Activity42.docx	The supplied view showed 51 events on August 20, 2018: 11 for training account A and 40 for training account B.	Counts are events, not necessarily separate sessions. I interpreted the walkthrough and did not run the search myself. The accounts are part of a fictional training scenario.
SPL-02	Week 4 Activity 4.2, expanded event for Kevin’s account in the supplied Splunk view.	Niple_W4_Activity42.docx	One event showed a failed sign-in at 11:42:37 UTC. The failure reason indicated an invalid username or password. The event listed the Office 365 Portal, macOS, and Chrome 67.0.3396.	It does not identify who made the attempt, prove all attempts failed, or show whether the account was later disabled.
WS-01	Week 5 Wireshark Lab 2.4.8, personally captured browser traffic in CSE-LABVM. Display filter: http or tls.	Niple_W5_Wireshark-v2.docx; raw capture Part1_Browser_2026-11-22.pcapng (private)	The capture had 167 packets. Frame 14 shows Client Hello, frame 16 shows Server Hello, and frame 20 shows encrypted Application Data. See the private browser screenshot on page 2.	The encrypted payload does not reveal the exact webpage content or user actions. This was one lab session, not evidence of malicious activity.
WS-02	Week 5 Wireshark Lab 2.4.8, personally captured Telnet traffic on loopback 127.0.0.1. Filter: telnet; Follow TCP Stream used to inspect the lab session.	Niple_W5_Wireshark-v2.docx; raw capture Part2_Telnet_2026-11-22.pcapng (private)	The capture had 633 packets; 48 matched the Telnet filter. The login text and typed commands appeared in plain text. See the redacted stream on page 3.	This was localhost traffic inside a lab VM, not traffic across a physical network. The raw capture included sensitive lab credentials, which were redacted from the submitted evidence.
WS-03	Week 5 Wireshark Lab 2.4.8, personally captured SSH traffic on loopback 127.0.0.1. Filter: ssh.	Niple_W5_Wireshark-v2.docx; raw capture Part3_SSH_2026-11-22.pcapng (private)	The capture had 60 packets and no dropped packets. Frames 4 and 6 showed version banners. Frames 8, 10 and 12 showed key setup before encrypted traffic. See page 4.	It does not show the password, commands, or whether the login succeeded. This was a local practice session.
VULN-01	Week 6 Cyber Hygiene report research. Review of the sample report dated February 4, 2024.	Niple_W6_427LAB.docx; sample Cyber Hygiene report	The report lists an Ivanti Connect Secure multiple-vulnerability finding as High, with a CVSS score of 7.8, affecting three hosts.	This is a finding in a dated sample report, not evidence of a current vulnerability on a real system. In the linked PDF, the vulnerability table appears in Section 10 as Table 7; Table 6 is the severity count table.
VULN-02	Week 6 research, Tenable reference for the Sun ONE JSP source disclosure finding.	Niple_W6_427LAB.docx; Tenable reference	Tenable lists CVE-2003-0411. A specially changed request could expose JSP source code that may contain sensitive information.	The reference applies to a specific older product. The report does not show that anyone accessed source code.
VULN-03	Week 6 research, Tenable reference for the SSH Terrapin finding.	Niple_W6_427LAB.docx; Tenable reference	Tenable lists CVE-2023-48795. The weakness may let a man-in-the-middle attacker interfere with SSH integrity checks. Tenable recommends an update with key-exchange protections or disabling affected algorithms.	A scanner finding does not prove an attack occurred. Tenable notes that this check looks at supported algorithms and does not check software versions.


3. Analysis entries
Analysis 1 — Failed Azure sign-in event in the supplied Splunk walkthrough
- Question: What does the evidence show about the sign-in attempt for Kevin’s account from the training source IP?
- Method: Reviewed the supplied Splunk walkthrough, including the IP search and Kevin’s expanded event. The search used sourcetype=ms:aad:signin. I did not run the search myself.
- Evidence IDs: SPL-01, SPL-02.
- Supported conclusion: The supplied view shows multiple sign-in events associated with the IP on August 20, 2018. One expanded event for Kevin’s account failed because the username or password was invalid. The available event does not show a successful sign-in for Kevin.
- Alternative explanation: A saved password on an old device or application could have caused a failed attempt. The evidence does not identify who initiated it.
- Next check: Review all events for Kevin’s account around that time. Compare timestamps, results, devices, and applications. Check account status and whether the IP was an approved network or VPN. Confirm any new facts in the actual authorized log source before taking action.
Analysis 2 — What my captures show about TLS, Telnet, and SSH
- Question: Which traffic contents were readable in the lab captures, and what could an analyst infer from encrypted traffic?
- Method: Captured traffic in CSE-LABVM and used Wireshark display filters. For the browser capture I used http or tls; for the local Telnet capture I used telnet; for SSH I used ssh. I compared packet details and streams. Raw captures were kept in my private course workspace.
- Evidence IDs: WS-01, WS-02, WS-03.
- Supported conclusion: I could read the Telnet session text. In the browser capture, frames 14 and 16 showed TLS setup, and frame 20 showed encrypted application data. I could not identify a frame or stream showing a readable HTTP request. My SSH capture showed banners and key setup before the encrypted session traffic. An analyst can still observe some metadata, such as endpoints, ports, packet sizes, timing, and protocol banners, but the encrypted captures did not reveal the page contents or SSH commands.
- Alternative explanation: Encrypted traffic is normal for HTTPS and SSH. Encryption by itself is not evidence of malicious activity. The lab captures also represent controlled localhost and browser exercises, not a production incident.
- Next check: For an actual alert, correlate network metadata with authorized endpoint, authentication, or server logs. Confirm the destination, user or process, and timing before deciding whether traffic is suspicious.
4. Proposed escalation or follow-up note
Audience: Tier 1 SOC analyst or identity administrator reviewing the supplied Frothly sign-in scenario.
Reason: The supplied Splunk view shows repeated events from one IP involving two accounts, including one failed attempt for Kevin’s account.
Urgency rationale: The evidence supports timely review, but it does not show a successful sign-in or prove account compromise. Treat this as a follow-up item rather than a confirmed incident until the rest of the authorized sign-in records are checked.
Unresolved facts: Whether any sign-in succeeded; whether the events were separate sessions; who controlled the source IP; whether the device and application were expected; and whether the account was active at the time.
Suggested follow-up: Review the complete sign-in history, compare device and application details, verify account status, and check whether the source IP belongs to an approved service. Record the result and escalate further if successful or otherwise suspicious activity is found.

Owner and authority. I own this training note. A Tier 1 analyst is the proposed reviewer and can request identity or VPN context from the identity administrator. I have no authority in this walkthrough to reset a password, block the address or change account access. My record ends before delivery or acceptance.
5. Feedback-response log and final-production checklist
Feedback or revision basis	Change made and location
Milestone 2 feedback asked for a frame or stream behind the browser claim.	In WS-01 and Analysis 2, I narrowed the claim to TLS frames 14, 16 and 20. I added private screenshot page references for WS-01 through WS-03.
Milestone 2 feedback requested the original AI records and both checks.	The private submission links the Wireshark worksheet and documents both checks and my correction. The Week 4 activity record supports the sign-in findings. Its AI exchange is still missing. Week 6 stays a dated report interpretation without a priority ranking.
My instructor said my Artifact 2 link opened the threat-report assignment.	I changed portfolio link 2 to the Week 5 Telnet/SSH review draft. It includes the capture workflow, two sanitized excerpts, my filter checks and reflection. The report stays in Week 6.
Milestone 2 revision plan called for traceable claims and separate activities.	Evidence index preserves all eight IDs, dates the source context and gives each case a private locator. Analysis entries connect conclusions with alternatives and next checks.
Milestone 3 requires a bounded handoff and AI record.	Sign-in analysis names the proposed reviewer and decision limits. The Week 8 summary records both field checks. The approved wording is in the private submission.
I did not complete Milestone 1 on time and received no Milestone 1 feedback.	I corrected the feedback history here and used the Milestone 2 instructor comments to revise the Wireshark analysis and evidence index.


AI record audit
- Week 4 · Query review. Artifact 1 includes an invented example checked by hand. I still need my original AI exchange to document what I asked, what the tool suggested, the two checks I made, and what I decided to keep or correct.
- Week 5 · Display filter. On November 22, I tested a Google Gemini suggestion in my lab captures. Wireshark accepted the filter, but the SSH part returned no matches. In Packet Details I found the SSH protocol and checked the TCP segment lengths. My corrected filter was (tcp.port == 23 && telnet.data) || (tcp.port == 22 && ssh && tcp.len > 0). The length check helped me select packets carrying data. It could not tell me on its own whether that data was encrypted. Artifact 2 identifies the private exchange in Blackboard.
- Week 6 · Report research. The Milestone 2 source cites the report and vulnerability references. It records no AI exchange. Confirm any separate requirement against the activity instructions.
- Week 8 · Handoff. I checked both Info panel fields and approved the private Week 8 note. I recorded that screenshots were shared. For a future handoff, I would give the tool sanitized notes.
Final-production checklist · Ada Niple

I am responsible for the items below. The last date allowed by the assignment was December 9, 2026. As of December 11, I cannot verify that these items were finished by then. December 12 and 13 are proposed dates for the remaining work and still need instructor acceptance.
Open correction	Proposed completion
Recover the original Week 4 AI exchange, both checks and analyst decision, or document the gap for the instructor.	Dec 12, 2026
Confirm instructor access in Blackboard to the linked Week 5 record, its screenshot pages, and the Week 8 approval record. Check Week 6 instructions for any further required AI record.	Dec 12, 2026
Verify instructor access to all three artifacts, replace private review links with published links where available, and test the repository/site navigation signed out.	Dec 13, 2026
Review public excerpts for identifiers and credentials, retain originals in Blackboard, and record actual completion dates and any approved late arrangement.	Dec 13, 2026


AI verification summaries for the scoped cases
Week 4 · Splunk query review
My Activity 4.2 record documents two checks a reviewer can retrace on page 1. First, the IP-filtered view showed 11 events for Kevin’s account and 40 for the other account (SPL-01). Second, Kevin’s expanded event showed Failure in loginStatus and an invalid username or password in failureReason (SPL-02). Those checks support my sign-in analysis. The available record does not contain the original AI prompt, response or my judgment on its suggestion. Retrieving that exchange remains on my checklist.
Week 5 · Wireshark display-filter review
My original prompt and the recorded Gemini response are in the private Week 5 worksheet, pages 5–6. I asked for a filter for Telnet and SSH packets carrying data. The suggested SSH field returned zero matches. I checked the protocol fields in Packet Details, then checked TCP Segment Len in SSH frames 1–4. Frames 1–3 were empty and frame 4 carried a banner. I kept the Telnet field and changed the SSH condition to select SSH packets with a positive TCP payload length. That includes setup traffic as well as encrypted packets.
Week 8 AI handoff record
Separate simulation · Splunk 2.6, Case A · Analyst review December 11, 2026
Private source: Niple_Splunk_2_6_Private_Handoff.md and the original simulation view. Public-facing summary: Artifact 3.
ID	Simulation source	Supported observation and limit
E1	Analyst Queue, Investigations filter	Case A appeared in the queue. Queue membership gives workflow context.
E2	Findings attached to the investigation	Earlier findings were present. Additional event collection remained pending.
E3	Info panel, Status	In Progress at review. This describes workflow stage.
E4	Info panel, Disposition	Undetermined at review. A true-positive decision remained open.


Analyst-approved handoff summary. I used ChatGPT to draft a note for a senior SOC analyst. I checked the Status and Disposition fields separately in the simulation. Both matched the draft, so I accepted its wording. I had already attached findings. Searching for sign-in events around the alert time was still a proposed next step. An ordinary sign-in from a flagged address remained possible. I recorded how to add a response plan. My notes do not confirm that a plan was applied, the disposition changed, or a senior analyst accepted the handoff. The private Week 8 record contains the prompt, response, checks and approved note.
Portfolio and evidence locations
Portfolio review drafts · These links open the identified drafts for account-authorized review. Original evidence and full private AI exchanges belong in Blackboard.
1. System Security · Choosing Security Data and Interpreting Searches
2. Connection Security · Reading Telnet, SSH, and Web Traffic in Wireshark
3. Organizational Security · Triage and Escalation Handoff
Repository URL supplied for the portfolio: github.com/adanipleq/Cybersecurity-Playbook.
Public/private evidence map
Evidence	Public repository use	Keep private or remove
Week 4 Splunk activity	A sanitized summary of the supplied view, clearly labeled as vendor-provided walkthrough evidence.	Any unredacted screenshots, private course information, or account data not needed for the analysis.
Week 5 browser capture	A short sanitized summary or redacted screenshot showing the filter and relevant packet details.	Raw browser capture, including any cookies, tokens or browsing details.
Week 5 Telnet capture	A sanitized explanation that Telnet exposed lab session text; credentials must remain hidden.	Raw .pcapng, passwords, username, and unredacted Follow TCP Stream output.
Week 5 SSH capture	A sanitized summary or redacted screenshot showing the SSH filter and encrypted packet details.	Raw capture and any local credentials or private host details.
Week 6 report research	Public report link and concise findings with source links and report date.	Any private instructor notes or course-only comments. Do not present sample report findings as live organizational exposure.
Milestone feedback	Include only a brief summary of feedback relevant to the revision, if permitted.	Private peer messages or classmates’ work unless permission is given.


Source files used
- Niple_W4_Activity42.docx — Week 4 Splunk guided-view record.
- Niple_W5_Wireshark-v2.docx — Week 5 personally performed Wireshark lab and verification notes.
- Niple_W6_427LAB.docx — Week 6 Cyber Hygiene report research.

Review public excerpts for identifiers and credentials, retain originals in Blackboard, and record actual completion dates.

Dec 11, 2026
