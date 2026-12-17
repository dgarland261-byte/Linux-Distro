#!/bin/bash

set -Eeuo pipefail

cd "$(dirname "$(readlink -f "$0")")"

if ! command -v lb >/dev/null 2>&1; then
    echo "Error: live-build (lb) is not installed." >&2
    echo "Install it on a Debian 13 host, then run ./build.sh again." >&2
    exit 1
fi

echo "================================"
echo "       Building OurDistro"
echo "================================"

if [[ $EUID -eq 0 ]]; then
    lb clean --purge
else
    sudo lb clean --purge
fi

lb config \
    --distribution trixie \
    --parent-distribution trixie \
    --parent-debian-installer-distribution trixie \
    --architectures amd64 \
    --archive-areas "main contrib non-free non-free-firmware" \
    --mirror-bootstrap "http://deb.debian.org/debian" \
    --mirror-chroot "http://deb.debian.org/debian" \
    --mirror-chroot-security "http://deb.debian.org/debian-security" \
    --mirror-binary "http://deb.debian.org/debian" \
    --mirror-binary-security "http://deb.debian.org/debian-security" \
    --debian-installer live \
    --win32-loader false \
    --binary-images iso-hybrid \
    --bootappend-live "boot=live components quiet splash username=live"

echo ""
echo "Debian Live configuration complete."
echo "Starting build..."

if [[ $EUID -eq 0 ]]; then
    lb build
else
    sudo lb build
fi
