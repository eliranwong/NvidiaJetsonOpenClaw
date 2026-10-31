#!/usr/bin/env bash
# Rebuild and install the hid-magicmouse module after a kernel update.
# Run this from an interactive terminal — it needs the sudo password.
set -euo pipefail

cd "$(dirname "$0")"

echo "Running kernel: $(uname -r)"
echo "Module vermagic: $(modinfo ./hid-magicmouse.ko 2>/dev/null | awk '/^vermagic/{print $2}')"

echo "==> Compiling module..."
make

echo "==> Installing module..."
sudo cp hid-magicmouse.ko "/lib/modules/$(uname -r)/kernel/drivers/hid/"
sudo depmod -a

echo "==> Loading module..."
sudo modprobe hid-magicmouse

echo "==> Done. Unplug and replug the trackpad now."
lsmod | grep magicmouse || echo "WARNING: module not loaded — check for errors above."
