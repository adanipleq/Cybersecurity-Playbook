---
title: "Reading Telnet, SSH, and Web Traffic in Wireshark"
course: "Cisco CCNA — Fall 2026"
knowledge_area: "Connection Security"
artifact_type: "Course portfolio artifact"
status: "Corrected draft — ready to publish"
---

# Reading Telnet, SSH, and Web Traffic in Wireshark

**Course:** Cisco CCNA  
**Semester:** Fall 2026  
**Knowledge area:** Connection Security  
**Activity:** Week 5, Lab 2.4.8 — Using Wireshark to Observe Protocol Traffic

> This artifact describes controlled course lab traffic. It is not a report of an attack or investigation on a real organization.

## Question investigated

What can a SOC analyst learn from a packet capture when comparing unencrypted Telnet and HTTP traffic with encrypted SSH and HTTPS traffic? How can a display filter help isolate relevant packets without hiding useful evidence?

## Diagnostic method

I used the approved course virtual machine, **CSE-LABVM in VirtualBox**, and Wireshark. I made separate captures for browser traffic, Telnet on localhost, and SSH on localhost. The raw capture files stayed in my private course workspace.

| Activity | Context and action | Wireshark filter | What I checked |
|---|---|---|---|
| Browser traffic | Started a capture in CSE-LABVM while opening a browser page. | `http or tls` | Compared readable HTTP details with the TLS handshake and encrypted application data. |
| Telnet | Captured loopback traffic while running `telnet localhost` in the terminal. | `telnet` | Inspected Telnet packets and the stream. Sensitive login text is omitted from this public artifact. |
| SSH | Captured loopback traffic while running `ssh localhost` in the terminal. | `ssh` | Compared the handshake and key exchange with later encrypted SSH packets. |
| AI filter check | Tested a proposed filter in the approved SSH and Telnet captures, then checked the actual protocol fields in Packet Details. | Final filter: `(tcp.port == 23 && telnet.data) || (tcp.port == 22 && ssh && tcp.len > 0)` | Confirmed the filter matched the protocols and non-empty TCP payload packets in my captures. |

### Workflow

| Step | Action | Record |
|---|---|---|
| 1 | Open CSE-LABVM in VirtualBox and start Wireshark on the lab interface. | Lab environment and capture context. |
| 2 | Capture browser, localhost Telnet, and localhost SSH traffic separately. | Keep each capture separate and store raw captures privately. |
| 3 | Apply the protocol filters listed above. | Record the filter and packet count for each capture. |
| 4 | Inspect packet details and streams. | Note which fields are visible and which payloads are encrypted. Redact credentials and private details. |
| 5 | Compare results and state limits. | Draw conclusions only from the packets and context observed. |

## Telnet and SSH comparison

| Feature | Telnet lab capture | SSH lab capture |
|---|---|---|
| Lab context | `telnet localhost` on `127.0.0.1` | `ssh localhost` on `127.0.0.1` |
| Packets recorded | 633 total; 48 matched the `telnet` filter | 60 total; no dropped packets were reported |
| What Wireshark showed | Login prompts, typed commands, and terminal text were readable in the lab stream. Credentials are not reproduced here. | Version banners and key exchange were visible. After encryption was set up, the session contents were unreadable. |
| Security lesson | Telnet sends session data without encryption, so someone able to capture the traffic could read it. | SSH encrypts session contents after key exchange, which protects passwords and commands from being read in the capture. |
| What this capture cannot prove | It does not show a physical network path because the traffic stayed on localhost. | It does not show whether authentication used a password or key, whether login succeeded, or which commands were run. |

The browser capture showed a similar difference: HTTP details were readable, while TLS application data was encrypted after the handshake. The TLS handshake and some connection metadata remained visible.

## Sanitized evidence excerpts

These are short text excerpts transcribed from my lab notes. They are not raw packet captures or full screenshots.

**Evidence A — Telnet stream:**

```text
Capture: localhost Telnet lab
Filter: telnet
Displayed: 48 of 633 packets
Stream content: login prompt and typed text visible in plain text
Username: [REDACTED]   Password: [REDACTED]   Commands: [OMITTED]
```

**Evidence B — SSH packet details:**

```text
Capture: localhost SSH lab
Filter: ssh
Packets: 60; dropped: 0
Visible: SSH version banner and key exchange
After key exchange: encrypted SSH packets; session contents not readable
```

**Evidence C — Browser traffic:**

```text
Capture: browser traffic in CSE-LABVM
Filter: http or tls
Capture size: 167 packets
Observation: TLS handshake visible; application data shown as encrypted
Endpoint addresses and browsing details: [OMITTED]
```

## Filter revision and AI-use disclosure

For the required Week 5 display-filter task, I used **Google Gemini** on November 22, 2026, for help drafting a filter with standard Telnet and SSH ports and payload checks. I did not provide the AI tool with capture files, IP addresses, or lab passwords. The actual prompt and response, along with private capture context, remain in Blackboard.

The proposed filter used a Telnet data field and an assumed SSH encrypted-packet field. Wireshark accepted the syntax, but the filter returned no SSH matches in my SSH capture. A green filter bar only confirmed valid syntax; it did not prove the filter matched the packets I needed.

I checked the suggestion against two pieces of evidence:

1. **Packet Details tree:** Telnet packets contained the `telnet.data` field. The SSHv2 packets appeared under the `ssh` protocol; the expected `ssh.encrypted_packet` field was not present in the frames I inspected.
2. **TCP Segment Len:** The SSH handshake frames had a TCP segment length of zero, while data frames had a length greater than zero. This showed how to filter out empty handshake packets while keeping SSH packets with payload.

Based on those checks, I corrected the filter to:

```wireshark
(tcp.port == 23 && telnet.data) || (tcp.port == 22 && ssh && tcp.len > 0)
```

I tested the corrected portions in the corresponding lab captures. This revision is based on what I observed in my approved captures, not on an assumption that every Wireshark version uses the same field names.

## Limitation and next check

A packet capture can show protocol metadata and whether payloads are readable, but encrypted traffic does not reveal the exact commands or webpage contents. My Telnet and SSH captures stayed on localhost, so they do not show how those services behaved across a real network. Encryption alone is not evidence of malicious activity.

For a real alert, I would next compare the capture’s timing, endpoints, and traffic volume with authorized endpoint, authentication, and server logs. I would also confirm the user, process, and expected purpose of the connection before deciding whether it is suspicious.

## Professional reflection

This lab helped me see why an analyst should not rely on packet contents alone. Telnet exposed the lab session text, while SSH and HTTPS protected their application data. I also learned to check what a filter actually matches instead of stopping when Wireshark accepts its syntax. Keeping raw captures private and removing credentials from examples makes it safer to share the analysis with other learners or employers.

## Revision after feedback

The feedback said that my submitted URL opened a threat-report analysis, which was a different topic from Portfolio Artifact 2. It asked me to submit my revised Week 5 Telnet/SSH investigation under Connection Security.

I corrected the artifact by replacing the unrelated topic with this Week 5 protocol investigation. The revised version includes the capture workflow, Telnet/SSH comparison, sanitized evidence excerpts, a limitation and next check, a professional reflection, and a summary of how I tested and corrected the AI-proposed display filter.

This revision aligns the work with the Connection Security knowledge area and makes the analysis easier to review and repeat. A separate technical correction is also documented above: I changed the filter after the approved capture and Packet Details checks showed that the proposed SSH field did not match my SSH frames.

## Publication and privacy checklist

- Publish this sanitized Markdown artifact and, if useful, redacted screenshots showing filters and packet details.
- Do not publish raw `.pcapng` files, passwords, usernames, cookies, tokens, or unredacted packet streams.
- Do not publish the complete lab answer key, private capture context, or quiz scores.
- Keep the actual AI prompt and response in Blackboard; this artifact gives a short, sanitized account of the required task and verification.
- Check screenshots for personal information and private network details before adding them.

## Link it from the portfolio

Add this file to the `artifacts/` folder in the [Cybersecurity-Playbook repository](https://github.com/adanipleq/Cybersecurity-Playbook). Then add a link from the **Connection Security** knowledge-area page and the public GitHub Pages site. If the default branch is `main`, the direct repository URL will be:

```markdown
https://github.com/adanipleq/Cybersecurity-Playbook/blob/main/artifacts/connection-security-wireshark-protocol-analysis.md
```

On the Connection Security page, use a relative link such as:

```markdown
[Reading Telnet, SSH, and Web Traffic in Wireshark](../artifacts/connection-security-wireshark-protocol-analysis.md)
```

Once GitHub Pages builds the page, copy its actual published URL into the portfolio navigation and instructor email. The Pages URL depends on the repository’s current site configuration.