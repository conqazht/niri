#!/usr/bin/env bash
set -euo pipefail
pacman -Syu --noconfirm --needed base-devel git rust clang cairo glib2 libdisplay-info libinput libpipewire libxkbcommon mesa pango pixman seatd
useradd -m -s /bin/bash builder
chown -R builder:builder /work
su builder -s /bin/bash -c 'cd /work && makepkg --noconfirm --cleanbuild'
