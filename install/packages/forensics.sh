#!/bin/bash

echo "  → Installing forensic tools..."

sudo pacman -Syu --needed --noconfirm \
  sleuthkit \
  autopsy \
  foremost \
  testdisk \
  gpart \
  ddrescue \
  dcfldd

sudo pacman -Syu --needed --noconfirm \
  wireshark-qt \
  tcpdump \
  nmap \
  ettercap \
  aircrack-ng

sudo pacman -Syu --needed --noconfirm \
  binwalk \
  hexedit \
  xxd \
  strings \
  file

sudo pacman -Syu --needed --noconfirm \
  rhash \
  md5deep

sudo pacman -Syu --needed --noconfirm \
  veracrypt \
  cryptsetup \
  gnupg

sudo pacman -Syu --needed --noconfirm \
  libreoffice-fresh \
  zathura \
  zathura-pdf-mupdf

sudo usermod -aG wireshark $USER

echo "Forensic tools installed"
