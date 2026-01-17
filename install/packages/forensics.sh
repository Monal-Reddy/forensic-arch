#!/bin/bash

echo "  → Installing forensic tools..."

sudo pacman -S --needed --noconfirm \
  sleuthkit \
  autopsy \
  foremost \
  testdisk \
  gpart \
  ddrescue \
  dcfldd

sudo pacman -S --needed --noconfirm \
  wireshark-qt \
  tcpdump \
  nmap \
  ettercap \
  aircrack-ng

sudo pacman -S --needed --noconfirm \
  binwalk \
  hexedit \
  xxd \
  strings \
  file

sudo pacman -S --needed --noconfirm \
  rhash \
  md5deep

sudo pacman -S --needed --noconfirm \
  veracrypt \
  cryptsetup \
  gnupg

sudo pacman -S --needed --noconfirm \
  libreoffice-fresh \
  zathura \
  zathura-pdf-mupdf

sudo usermod -aG wireshark $USER

echo "  ✓ Forensic tools installed"
