#!/bin/bash

echo "Installing AUR helper (yay)..."

if command -v yay &>/dev/null; then
  echo "yay already installed"
  return
fi

cd /tmp
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si --noconfirm
cd ~
rm -rf /tmp/yay

echo "yay installed"

echo "Installing AUR packages..."

yay -S --needed --noconfirm \
  hyprpicker \
  hyprpaper \
  wlogout \
  sddm-git

yay -S --needed --noconfirm \
  volatility3

echo "AUR packages installed"
