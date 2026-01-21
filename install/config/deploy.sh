#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && cd ../.. && pwd)"

echo "Deploying configurations"

mkdir -p ~/.config/{hypr,waybar,rofi,kitty}
mkdir -p ~/.local/bin
mkdir -p ~/Pictures

cp -r "$SCRIPT_DIR/install/config/hypr/"* ~/.config/hypr/
echo "Hyprland configurations deployed"

cp -r "$SCRIPT_DIR/install/config/waybar/"* ~/.config/waybar/
echo "Waybar configurations deployed"

cp -r "$SCRIPT_DIR/install/config/rofi/"* ~/.config/rofi/
echo "Rofi configurations deployed"

cp -r "$SCRIPT_DIR/install/config/kitty/"* ~/.config/kitty/
echo "Kitty configurations deployed"

cp "$SCRIPT_DIR/bin/"* ~/.local/bin/
chmod +x ~/.local/bin/*
echo "Utility scripts deployed"

if [ "$SHELL" != "/bin/zsh" ]; then
  chsh -s /bin/zsh
  echo "Default shell set to ZSH"
fi

sudo systemctl enable sddm
sudo systemctl enable NetworkManager
sudo systemctl bluetooth
