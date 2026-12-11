SOC Analyst Casebook | Checking a Frothly sign-in
Author · Ada Niple
Course and semester · Cisco CCNA / Cybersecurity coursework, Fall 2026
Primary knowledge area · Organizational Security
Stage · Milestone 1 investigation plan, updated with evidence from my November 23, 2026 Milestone 2 draft.

I kept my original evidence IDs so another reader can check my work. For the sign-in question, start with the search counts and the one event I could verify.
1. Scope
Overview
In this lab, I looked at a sign-in for Kevin’s Office 365 account at Frothly, a fictional brewery. The log showed that Office 365 rejected the username or password. That left me with two possible explanations. An app might have used an old password, or someone else might have tried to get into the account.

My question. What clues in the August 20, 2018 sign-in records could help me tell those two explanations apart?
Part of the case	What I included
In scope	I looked at the Azure sign-in records shown in Activity 4.2 for August 20, 2018 (UTC). I started with both accounts listed under the same IP address, then read the details for Kevin’s attempt.
Out of scope	This was a course exercise. Real systems, changes to user accounts, and naming a person behind the attempt were outside its scope. My Week 5 and Week 6 labs were separate exercises.
Still unknown	Did any other attempt succeed? Was Kevin’s account active? Was the device one he usually used? Did the IP address belong to an approved network or VPN?


I used two course lessons for background, Introducing the Wonderland SOC and Putting data into context. Assigned Frothly activities
2. Evidence plan
Evidence
Source	Details I would check	What can it tell me?	What is its limit?	Do I have it?
Azure sign-in log from Activity 4.2, Through the Looking Glass	Time, IP address, account (userPrincipalName), result (loginStatus), reason (failureReason), app (appDisplayName), and device (deviceInformation)	Which accounts showed up? What happened on Kevin’s attempt?	The walkthrough shows the full details for just one of Kevin’s events.	Yes. See SPL-01 and SPL-02 in Niple_W4_Activity42.pdf, p. 1.
Activity 1.5 guide, Find Frothly Brewery’s Data!	The name of the sign-in log and the fields it contains	Where should I look for an Office 365 sign-in?	The guide tells me where to look. I still need the log to see what happened.	Yes. See “Authentication” in Niple_W3_FrothlyData.pdf, p. 1.
Account history	Account name and the date, time, and time zone of any change	Was the account turned on or off when the attempt happened?	This record can’t tell me who typed a password.	Missing from Milestone 2. I’ll check it if a later lab includes it.
Device or app history	Device name, app, account, and times it tried again	Did a familiar app keep trying at regular times?	Different devices can use the same browser and operating system.	Missing from Milestone 2. I’ll check it if assigned.
Network or VPN records	Which network was assigned the IP address and when	Did the address belong to an approved service at the time?	Several people can share one IP address.	Still needed. I haven’t confirmed who owned the address.


What I found in the walkthrough
Evidence ID	What the record showed	What I learned
SPL-01	The search showed 51 events from one IP address on August 20, 2018. 11 were for Kevin’s account and 40 were for Fyodor’s.	An event is one entry in a log. One person or app can cause several entries, so the count alone can’t tell me how many people signed in.
SPL-02	At 11:42:37 UTC on August 20, 2018, Kevin’s event showed loginStatus = Failure. The reason was an invalid username or password. It listed the Microsoft Office 365 Portal, macOS, and Chrome 67.0.3396.	I know this attempt failed. I still don’t know who made it or what happened on Kevin’s other attempts.


3. Workflow
What I did
1. Pick the right log. I used what I learned in Activity 1.5 to find the right source for this question. Azure sign-in logs record whether an Office 365 sign-in worked.
2. Read the search results. In Activity 4.2, I read the Splunk results supplied by the course. The search used the lab IP address and sourcetype=ms:aad:signin. That filter picks out Azure sign-in records. I used the results shown in the walkthrough (SPL-01).
3. Compare the two explanations. I checked the result, reason, app, and device in Kevin’s event (SPL-02). An old saved password and an outside attempt could both cause this failure. To tell them apart, I’d look for a familiar app trying again on a schedule. I’d also check for a successful sign-in from an unfamiliar device.
4. Write down what I could prove. In my notes, I gave the search totals one ID (SPL-01) and Kevin’s detailed event another (SPL-02). That way, someone reading my notes can find exactly where each fact came from.
5. Check any wording AI suggests. Before I use a sentence in my report, I’ll check its numbers and claims against the original records.
6. Pass on the open question. I’d ask the next Tier 1 analyst or the person who manages accounts to review Kevin’s other sign-ins. If the course provides the records, I’d also ask them to check his account status and whether the network was approved. These are still open checks.
AI use and verification
AI helped me organize my Milestone 2 notes, simplify the wording, and match the evidence to this plan. Here’s how I’ll check any AI help I use for the case.
Step	What I’ll do
Give AI one task	Remove private details. Share only the short observation and its evidence ID. Ask the approved tool to help word a note for the next shift.
Save the exchange	Keep my exact prompt and the original AI reply in my private course notes.
Check the facts	For example, imagine AI writes “Kevin had 11 failed logins.” I’d check both records and change that to “I counted 11 events for Kevin. I saw one confirmed failure.” SPL-01 gives the count, and SPL-02 gives the result.
Make the final call	Write down what I changed or kept and why. I’ll approve the final wording and decide whether the case needs more review.


A check from my later work. In Week 5, an AI-suggested filter gave me zero SSH matches in my own capture. I checked the packet fields and corrected the filter. My Wireshark check

Week 3 Activity 2.2 is still open. I still need to cite my original work record and add one claim from it, the source I checked, what I changed or kept, and the wording I approved.
4. Documentation and privacy
My GitHub playbook · adanipleq/Cybersecurity-Playbook
Where it goes	What I’ll put there
Private course workspace	My working notes, original screenshots, raw packet capture files (.pcapng), and full AI exchange. My private Activity 4.2 record has the lab IP address and full account names.
Organizational Security	This overview, the event counts and time, what I found, and my note for the next analyst. I’ll leave private details out of the public copy.
System Security	My Activity 4.2 evidence note shows the search counts, field names, and result. Frothly sign-in evidence
Connection Security	My Week 5 note shows what I could see with each filter. The raw captures stay private. Wireshark lab evidence


How my Milestone 2 evidence supports this plan
Part of Milestone 1	Milestone 2 evidence	How I used it
Scope and evidence	SPL-01 and SPL-02	The count tells me which accounts appeared. The detailed event tells me the outcome for one attempt. These two records support my answer about Frothly.
Workflow and AI checks	WS-01, WS-02, and WS-03	My own Wireshark captures show how I checked what a filter included and what it left out. That is a method I can reuse when a search result looks incomplete.
Limits and success checks	VULN-01, VULN-02, and VULN-03	The dated sample report and vendor pages helped me practice limiting a claim to what its source shows. This was a separate research exercise.


5. Success checks
- [x] Each claim about the Frothly sign-in points to an evidence ID in Activity 4.2.
- [x] I gave the full date and UTC time for Kevin’s failed attempt. I kept the event count separate from the number of sign-in sessions.
- [x] My handoff says who should review the case, what else could explain the failure, and which records to check next.
- [x] My Milestone 2 casebook has eight evidence items from three activities. Each activity lists its source and what I could learn from it.
- [x] Ask another analyst to use my filter, time window, and activity record to find both Splunk views.
- [x] Add my real Activity 2.2 record. Check that it shows my prompt, the AI reply, the source I used, and the final wording I approved.
- [ ] Before I publish, test the links and check each excerpt for account details, passwords, and material meant only for class.
For Milestone 3 · Add the feedback I received on Milestone 1 and show the change I made because of it.
Learning
If I had looked only at Kevin’s account, I would have missed Fyodor’s 40 events. If I had stopped at the total, I would have missed the reason Kevin’s sign-in failed. Looking at both helped me see the whole group and still say exactly what happened in the one event I could check.
Professional connection
My note for the next shift. Kevin’s Office 365 sign-in failed at 11:42:37 UTC on August 20, 2018 (SPL-02). Please check his other events from that day (SPL-01). Look for a successful sign-in or a change in the device or app. That would help us decide whether an old password explains the attempts or the account needs a closer look.
System Security evidence
Frothly sign-in evidence

Source · Week 4, Activity 4.2, Through the Looking Glass. My activity record is Niple_W4_Activity42.pdf, page 1. Milestone 2 used the IDs below.
How I got the evidence · I read the Splunk views supplied in the walkthrough. The course showed the search and its results.

Milestone 1 investigation plan
SPL-01
What I checked. I started with the Azure sign-in records for the lab IP address on August 20, 2018. The walkthrough used sourcetype=ms:aad:signin. My private activity record contains the full IP and account names.
Account in the training scenario	Events in the supplied IP search
Kevin	11
Fyodor	40
Total	51


From my activity record, page 1, “What I observed”
These are event counts, not necessarily separate sessions.

How this supports Milestone 1. Starting with the IP helped me see both accounts. If I had started with Kevin’s account, I would have missed 40 events. The total tells me how many entries to look through. It doesn’t tell me how many people signed in, how many attempts failed, or who used the IP.
SPL-02
What I checked. I read the expanded event for Kevin’s account. Someone else can find the same entry in the supplied view using the date, time, and app below.
Detail in the expanded event	Value I recorded
Sign-in time	August 20, 2018, 11:42:37 UTC
Sign-in result (loginStatus)	Failure
Reason (failureReason, in my words)	The username or password was invalid.
Application (appDisplayName)	Microsoft Office 365 Portal
Device details (deviceInformation)	macOS and Chrome 67.0.3396


From my activity record, page 1, “What I observed”
In Kevin's expanded event, loginStatus is Failure, and failureReason says the username or password was invalid.

How this supports Milestone 1. I can report one failed attempt. Both an app using an old password and someone trying to get into the account could explain that result. The event doesn’t tell me which happened.

Next check. Look through Kevin’s other events for the same day. Compare the time, result, app, and device. If the course supplies account history or VPN records, check whether the account was active and the source network was approved. Those checks are still open.
Connection Security evidence
What I could see in Wireshark

Source · Week 5, Wireshark Lab 2.4.8, Niple_W5_Wireshark-v2.docx. I made the captures in the CSE-LABVM course virtual machine.

Milestone 1 investigation plan
Capture records
Milestone 2 ID	Where to find it in my lab	What I checked	What I could tell
WS-01	Part 1, pp. 1–2	The browser capture had 167 packets. I used http or tls to view web traffic and could see the start of a TLS 1.3 connection.	The handshake showed the connection starting. The encrypted data hid the page contents.
WS-02	Part 2, pp. 2–3	I filtered my local capture with telnet. It showed 48 of 633 packets. In the stream I could read what was typed at login.	I could explain why Telnet exposed login text in my lab. The raw stream contains private details.
WS-03	Part 3, pp. 3–4	My local SSH capture had 60 packets. With ssh, I saw the version messages, key exchange, and encrypted data.	I could see the connection start. The capture alone couldn’t tell me which commands ran or whether the login worked.


A check I actually made
In my November 22, 2026 lab, Google Gemini suggested a filter using ssh.encrypted_packet. Wireshark accepted the filter, but it returned zero SSH matches in my SSH capture. I opened Packet Details, checked the SSH fields and TCP length, and changed the SSH part to tcp.port == 22 && ssh && tcp.len > 0. The new filter showed the SSH setup and encrypted traffic. My lab records the original prompt, reply, checks, and correction on pages 5–6.

How this supports Milestone 1. It gives me a real example of checking an AI suggestion against the source before trusting the result. These captures came from a separate lab. The Frothly sign-in evidence comes from Activity 4.2, and the assignment still calls for my original Week 3 Activity 2.2 AI record.
Cyber Hygiene evidence
Reading a sample vulnerability report

Source · Week 6, Evaluate Vulnerabilities, Niple_W6_427LAB.docx, Part 2E, page 3. My Milestone 2 draft also names the dated sample report and reference pages used for these entries.

Milestone 1 investigation plan
Milestone 2 ID	What I documented	What the source can tell me
VULN-01	My Milestone 2 draft records a High Ivanti Connect Secure finding with a score of 7.8 across three hosts in the February 4, 2024 sample report. The related worksheet entry is “Vulnerability 1.”	The score and count describe that sample at that time. They don’t show the current state of those hosts.
VULN-02	In “Vulnerability 2,” I looked up the Sun ONE JSP source disclosure issue, CVE-2003-0411.	The reference explains what code could be exposed. It gives me no record of someone accessing it in this case.
VULN-03	In “Vulnerability 3,” I looked up the SSH Terrapin weakness, CVE-2023-48795.	The reference describes a weakness in SSH. A scan result alone can’t establish that anyone used it.


How this supports Milestone 1. It gives me a rule I can use when writing up Kevin’s sign-in. I should name the source and say exactly what it shows. Just as a finding in a sample report can’t prove an attack, one failed sign-in can’t tell me who typed the password.

Sources from my Milestone 2 draft · February 4, 2024 sample report, section 10, table 7 · Tenable reference for Sun ONE · Tenable reference for SSH Terrapin
