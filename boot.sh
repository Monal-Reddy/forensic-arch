#!/bin/bash
set -e

echo "═══════════════════════════════════════"
echo "  FORENSIC ARCH INSTALLER"
echo "═══════════════════════════════════════"
echo ""

INSTALL_DIR="$HOME/.local/share/forensic-arch"

if [ ! -d "$INSTALL_DIR" ]; then
  echo "Cloning Forensic Arch Repository"
  git clone https://github.com/OSPI-26/forensic-arch "$INSTALL_DIR"
else
  echo "Updating Forensic Arch Repository"
  cd "$INSTALL_DIR"
  git pull
fi

cd "$INSTALL_DIR"

echo ""
echo "Starting installation"
bash install.sh
