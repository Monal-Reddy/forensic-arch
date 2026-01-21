#!/bin/bash

echo "  → Installing forensic tools..."

sudo pacman -Syu --needed --noconfirm \
  sleuthkit \
  foremost \
  testdisk \
  gpart \
  ddrescue

sudo usermod -aG wireshark $USER

echo "Forensic tools installed"
