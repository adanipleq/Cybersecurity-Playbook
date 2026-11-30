# NET 2220 Milestone 2 — Evidence 
AI USE CLARIFICATION: I used ChatGPT Edu  to organize my notes into this markdown format

This addendum records only my notes and results added to the guide. Evidence references below refer to screenshots in my edited `m2evidence.docx`. Public IP addresses and hostnames are omitted here.

## Web services

### Linux — nginx and local page

**Evidence E-01:** `nginx` was enabled and showed `active (running)`. A local `curl http://localhost` returned:

```html
<h1>YOUR-LINUX-SERVER: Team service page</h1>
```

The command output identified the logged-in account as `ec2-user` and showed the Linux host and command date. The page is working locally, but the heading still contains the `YOUR-LINUX-SERVER` placeholder and should be changed to my actual server name.

### Windows — IIS and local page

**Evidence E-02:** Installing the IIS Web-Server feature completed successfully. The local request returned:

```html
<h1>YOUR-WINDOWS-SERVER: Team service page</h1>
```

The page is working locally, but the heading still contains the `YOUR-WINDOWS-SERVER` placeholder and should be changed to my actual server name.

## Windows share tests

**Evidence E-03 — Reader attempt:** My note says the separate PowerShell window for the reader account would not accept input. In the screenshots, the commands that did run show the Administrator account, and attempts to access the Published share returned “Access is denied.” These results do not prove that the reader account can read the file or is denied write access.

**Evidence E-04 — Operator attempt:** My note says the separate PowerShell window for the operator account had the same issue. The screenshot output still shows Administrator, so the test did not establish the operator account’s share permissions or its ability to write to the share.

**Evidence E-05 — Retired account:** Attempting to start a session as `m1retired` returned an account-restrictions message and did not start the requested session.

**Status:** Reader and operator share tests need to be rerun in sessions where `whoami` confirms the intended account before recording their read/write results.

## Storage evidence

### Linux data volume

**Evidence E-06:** AWS showed a new 1 GiB gp3 volume named `linux`. On Linux, `lsblk` identified `/dev/nvme1n1` as a 1 GiB disk with no mount point, separate from the 8 GiB system disk. The volume was formatted as XFS and mounted once at `/srv/data`.

The persistence and usable-volume proof did not succeed in the captured session:

- The UUID entry for `/etc/fstab` was entered at the shell prompt rather than confirmed as a line in `/etc/fstab`.
- `findmnt /srv/data` showed no mount result after `mount -a`.
- `df -h /srv/data` showed the root filesystem (`/dev/nvme0n1p1`), not the new data disk.
- The `storage test` file was therefore written under `/srv/data` while the new volume was not mounted there.
- The reboot/start persistence check remains unverified.

**Status:** Do not treat the Linux volume as mounted persistently or the usable-volume test as passed. Correct `/etc/fstab`, verify with `findmnt /srv/data` that the source is `/dev/nvme1n1`, then repeat the write/read proof and verify again after restart.

### Windows data volume

**Evidence E-07:** AWS showed a new 1 GiB gp3 volume named `windows`. `Get-Disk` identified disk 1 as approximately 1 GiB, with `IsBoot` and `IsSystem` both `False`; its serial number corresponded to the new volume. `Get-Volume` later showed a healthy NTFS volume labeled `Data` on drive `D:`.

The captured initialize/format command returned “The disk has already been initialized.” A later test attempted to write to `X:` and failed because that drive letter did not exist. The command that succeeded wrote `C:\test.txt`, which is on the system drive, not the new `Data` volume.

**Status:** The new volume is visible as `D:`, but the evidence does not show a successful write/read test on it. Repeat the proof using `D:\test.txt` and capture the result.

## Public web access and firewall evidence

### Security group and browser results

**Evidence E-08:** The AWS security-group screenshots show inbound HTTP on TCP 80 and a remote-administration rule (SSH for Linux; RDP for Windows). The visible source fields are clipped, so these screenshots do not establish that the sources were restricted to My IP.

**Evidence E-09:** Browser screenshots for both server addresses show connection timeouts. My note says I had been disconnected from the previous session and expected the page to display the HTML page. The screenshots document the timeout, not a successful external page load.

My note also says I changed the TCP 80 source to `0.0.0.0/0`, but the page still timed out. That change did not establish a fix and does not meet the assignment’s requirement to allow HTTP only from My IP. Set HTTP back to My IP and keep SSH/RDP restricted to My IP.

### Host-firewall evidence

**Evidence E-10 — Linux:** `firewalld` was enabled. The active `public` zone listed `http` and `ssh` services as permitted. The browser timeout still occurred, so external access was not verified.

**Evidence E-11 — Windows:** The IIS HTTP inbound firewall rule was shown as enabled. The external browser test still timed out, so external access was not verified.

**Status:** The captures do not include a successful allowed HTTP result or a controlled denied-then-restored test on either server. They also do not identify the confirmed cause of the timeouts. My earlier thought that AWS inbound firewall/security-group settings might be involved is a troubleshooting hypothesis, not a verified cause or correction.

