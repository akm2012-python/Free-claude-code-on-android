#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "=========================================="
echo " Claude Code on Android - Termux Setup"
echo "=========================================="

if [ "$(uname -m)" != "aarch64" ]; then
    echo "WARNING: This guide is designed for ARM64/aarch64."
    echo "Detected architecture: $(uname -m)"
fi

echo
echo "[1/4] Updating Termux..."
pkg update -y
pkg upgrade -y

echo
echo "[2/4] Installing required Termux packages..."
pkg install -y proot-distro git curl

echo
echo "[3/4] Checking Ubuntu..."

if proot-distro list | grep -qE '^  ubuntu([[:space:]]|:)'; then
    echo "Ubuntu is already installed."
else
    echo "Installing Ubuntu..."
    proot-distro install ubuntu
fi

echo
echo "[4/4] Done!"
echo
echo "Enter Ubuntu with:"
echo
echo "  proot-distro login ubuntu"
echo
echo "Then run:"
echo
echo "  bash ubuntu-install.sh"
echo
echo "IMPORTANT:"
echo "Run the next commands inside Ubuntu, not directly in Termux."
