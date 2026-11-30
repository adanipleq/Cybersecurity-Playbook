#!/usr/bin/env bash
# NET 2220 Milestone 2 Linux read-only health check
# Reports identity, nginx/sshd status, free space, and listening TCP ports.
# This script does not change services, disks, firewall rules, or files.

set -u

section() {
    printf '\n=== %s ===\n' "$1"
}

section "Identity and timestamp"
id
hostname
date

section "Required service status"
for service in nginx sshd; do
    state="$(systemctl is-active "$service" 2>&1 || true)"
    enabled="$(systemctl is-enabled "$service" 2>/dev/null || true)"
    printf '%s: status=%s enabled=%s\n' "$service" "$state" "${enabled:-unknown}"
    systemctl status "$service" --no-pager --full 2>&1 || true
done

section "Mount status and free space"
if mountpoint -q /srv/data; then
    printf '/srv/data is mounted.\n'
else
    printf 'WARNING: /srv/data is not a mount point.\n'
fi
df -hP / /srv/data 2>&1

section "Listening TCP ports"
if command -v ss >/dev/null 2>&1; then
    ss -ltn
    if ss -ltnH 'sport = :80' 2>/dev/null | grep -q .; then
        printf 'HTTP check: a listener on TCP port 80 was found.\n'
    else
        printf 'HTTP check: no listener on TCP port 80 was found.\n'
    fi
else
    printf 'The ss command is not available; listening ports were not reported.\n'
fi
