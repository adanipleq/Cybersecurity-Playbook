# Connection Security | What I could see in Wireshark

**Author** · Ada Niple  
**Source** · Week 5, Wireshark Lab 2.4.8, `Niple_W5_Wireshark-v2.docx`. I made the captures in the CSE-LABVM course virtual machine.

## Capture records

| Milestone 2 ID | Where to find it in my lab | What I checked | What I could tell |
| --- | --- | --- | --- |
| `WS-01` | Part 1, pp. 1–2 | The browser capture had 167 packets. I used `http or tls` to view web traffic and could see the start of a TLS 1.3 connection. | The handshake showed the connection starting. The encrypted data hid the page contents. |
| `WS-02` | Part 2, pp. 2–3 | I filtered my local capture with `telnet`. It showed 48 of 633 packets. In the stream I could read what was typed at login. | I could explain why Telnet exposed login text in my lab. The raw stream contains private details. |
| `WS-03` | Part 3, pp. 3–4 | My local SSH capture had 60 packets. With `ssh`, I saw the version messages, key exchange, and encrypted data. | I could see the connection start. The capture alone couldn’t tell me which commands ran or whether the login worked. |

## A check I actually made

In my November 22, 2026 lab, Google Gemini suggested a filter using `ssh.encrypted_packet`. Wireshark accepted the filter, but it returned **zero SSH matches** in my SSH capture. I opened Packet Details, checked the SSH fields and TCP length, and changed the SSH part to `tcp.port == 22 && ssh && tcp.len > 0`. The new filter showed the SSH setup and encrypted traffic. My lab records the original prompt, reply, checks, and correction on pages 5–6.

**How this supports Milestone 1.** It gives me a real example of checking an AI suggestion against the source before trusting the result. These captures came from a separate lab. The Frothly sign-in evidence comes from Activity 4.2, and the assignment still calls for my original Week 3 Activity 2.2 AI record.
