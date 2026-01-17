#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "$EUID" -eq 0 ]; then
  echo "Do not run this script as root"
  exit 1
fi

echo "[1/5] Installing Core Packages"
source "$SCRIPT_DIR/install/packages/core.sh"

echo "[2/5] Installing Desktop Environment"
source "$SCRIPT_DIR/install/packages/desktop.sh"

echo "[3/5] Installing Forensic Tools"
source "$SCRIPT_DIR/install/packages/forensics.sh"

echo "[4/5] Installing AUR Packages"
source "$SCRIPT_DIR/install/packages/aur.sh"

echo "[5/5] Deploying Changes"
source "$SCRIPT_DIR/install/config/deploy.sh"

echo "Installation complete"
echo "Reboot to start using Forensic Arch"
