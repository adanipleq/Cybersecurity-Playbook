# System Security | Frothly sign-in evidence

**Author** · Ada Niple  
**Source** · Week 4, Activity 4.2, *Through the Looking Glass*. My activity record is `Niple_W4_Activity42.pdf`, page 1. Milestone 2 used the IDs below.  
**How I got the evidence** · I read the Splunk views supplied in the walkthrough. The course showed the search and its results.

[Milestone 1 investigation plan](../organizational-security/milestone-1/README.md)

## SPL-01

**What I checked.** I started with the Azure sign-in records for the lab IP address on August 20, 2018. The walkthrough used `sourcetype=ms:aad:signin`. My private activity record contains the full IP and account names.

| Account in the training scenario | Events in the supplied IP search |
| --- | ---: |
| Kevin | 11 |
| Fyodor | 40 |
| Total | 51 |

**From my activity record**, page 1, “What I observed”

> These are event counts, not necessarily separate sessions.

**How this supports Milestone 1.** Starting with the IP helped me see both accounts. If I had started with Kevin’s account, I would have missed 40 events. The total tells me how many entries to look through. It doesn’t tell me how many people signed in, how many attempts failed, or who used the IP.

## SPL-02

**What I checked.** I read the expanded event for Kevin’s account. Someone else can find the same entry in the supplied view using the date, time, and app below.

| Detail in the expanded event | Value I recorded |
| --- | --- |
| Sign-in time | August 20, 2018, 11:42:37 UTC |
| Sign-in result (`loginStatus`) | `Failure` |
| Reason (`failureReason`, in my words) | The username or password was invalid. |
| Application (`appDisplayName`) | Microsoft Office 365 Portal |
| Device details (`deviceInformation`) | macOS and Chrome 67.0.3396 |

**From my activity record**, page 1, “What I observed”

> In Kevin's expanded event, loginStatus is Failure, and failureReason says the username or password was invalid.

**How this supports Milestone 1.** I can report one failed attempt. Both an app using an old password and someone trying to get into the account could explain that result. The event doesn’t tell me which happened.

**Next check.** Look through Kevin’s other events for the same day. Compare the time, result, app, and device. If the course supplies account history or VPN records, check whether the account was active and the source network was approved. Those checks are still open.
