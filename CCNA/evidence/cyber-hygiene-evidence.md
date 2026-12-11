# Organizational Security | Reading a sample vulnerability report

**Author** · Ada Niple  
**Source** · Week 6, *Evaluate Vulnerabilities*, `Niple_W6_427LAB.docx`, Part 2E, page 3. My Milestone 2 draft also names the dated sample report and reference pages used for these entries.

[Milestone 1 investigation plan](README.md)

| Milestone 2 ID | What I documented | What the source can tell me |
| --- | --- | --- |
| `VULN-01` | My Milestone 2 draft records a High Ivanti Connect Secure finding with a score of 7.8 across three hosts in the February 4, 2024 sample report. The related worksheet entry is “Vulnerability 1.” | The score and count describe that sample at that time. They don’t show the current state of those hosts. |
| `VULN-02` | In “Vulnerability 2,” I looked up the Sun ONE JSP source disclosure issue, CVE-2003-0411. | The reference explains what code could be exposed. It gives me no record of someone accessing it in this case. |
| `VULN-03` | In “Vulnerability 3,” I looked up the SSH Terrapin weakness, CVE-2023-48795. | The reference describes a weakness in SSH. A scan result alone can’t establish that anyone used it. |

**How this supports Milestone 1.** It gives me a rule I can use when writing up Kevin’s sign-in. I should name the source and say exactly what it shows. Just as a finding in a sample report can’t prove an attack, one failed sign-in can’t tell me who typed the password.

**Sources from my Milestone 2 draft** · [February 4, 2024 sample report, section 10, table 7](https://mccmeetingspublic.blob.core.usgovcloudapi.net/mangumok-meet-4e68e0eeaa63422eba40bf865ed5bbf1/ITEM-Attachment-001-53fe281a5382435b88a0fbb825f6fed9.pdf) · [Tenable reference for Sun ONE](https://www.tenable.com/plugins/nessus/11658) · [Tenable reference for SSH Terrapin](https://www.tenable.com/plugins/nessus/187315)
