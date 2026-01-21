#!/bin/bash

echo "  → Installing forensic tools..."

sudo pacman -Syu --needed --noconfirm \
  sleuthkit \
  foremost \
  testdisk \
  gpart \
  ddrescue

echo "Forensic tools installed"
