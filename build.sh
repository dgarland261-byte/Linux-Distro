#!/bin/bash

set -Eeuo pipefail

cd "$(dirname "$(readlink -f "$0")")"

if ! command -v lb >/dev/null 2>&1; then
    echo "Error: live-build (lb) is not installed." >&2
    echo "Install it on an Ubuntu 24.04 host, then run ./build.sh again." >&2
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
    --mode ubuntu \
    --distribution noble \
    --parent-distribution noble \
    --parent-debian-installer-distribution noble \
    --architectures amd64 \
    --archive-areas "main restricted universe multiverse" \
    --mirror-bootstrap "http://archive.ubuntu.com/ubuntu" \
    --mirror-chroot "http://archive.ubuntu.com/ubuntu" \
    --mirror-chroot-security "http://security.ubuntu.com/ubuntu" \
    --mirror-binary "http://archive.ubuntu.com/ubuntu" \
    --mirror-binary-security "http://security.ubuntu.com/ubuntu" \
    --debian-installer false \
    --win32-loader false \
    --binary-images iso-hybrid \
    --bootappend-live "boot=casper maybe-ubiquity quiet splash username=live"

echo ""
echo "Ubuntu KDE Live configuration complete."
echo "Starting build..."

if [[ $EUID -eq 0 ]]; then
    lb build
else
    sudo lb build
fi
