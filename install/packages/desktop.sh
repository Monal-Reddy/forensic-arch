#!/bin/bash

echo "  → Installing Hyprland and desktop environment..."

sudo pacman -S --needed --noconfirm \
  hyprland \
  xdg-desktop-portal-hyprland \
  qt5-wayland \
  qt6-wayland \
  polkit-kde-agent

sudo pacman -S --needed --noconfirm \
  waybar \
  rofi-wayland \
  dunst \
  swaync

sudo pacman -S --needed --noconfirm \
  kitty \
  zsh \
  starship

sudo pacman -S --needed --noconfirm \
  thunar \
  thunar-archive-plugin \
  thunar-media-tags-plugin \
  gvfs \
  gvfs-mtp

sudo pacman -S --needed --noconfirm \
  grim \
  slurp \
  wl-clipboard \
  swaylock \
  swayidle \
  wlogout

sudo pacman -S --needed --noconfirm \
  pipewire \
  pipewire-pulse \
  pipewire-alsa \
  pipewire-jack \
  wireplumber \
  pavucontrol

sudo pacman -S --needed --noconfirm \
  ttf-jetbrains-mono-nerd \
  ttf-font-awesome \
  noto-fonts \
  noto-fonts-emoji \
  noto-fonts-cjk

sudo pacman -S --needed --noconfirm \
  papirus-icon-theme \
  qt5ct \
  qt6ct \
  kvantum

sudo pacman -S --needed --noconfirm \
  networkmanager \
  network-manager-applet \
  bluez \
  bluez-utils \
  blueman

echo "Desktop environment packages installed"
