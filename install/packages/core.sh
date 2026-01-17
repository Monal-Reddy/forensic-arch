#!/bin/bash

echo "Installing core system packages"

sudo pacman -S --needed --noconfirm \
  base-devel \
  git \
  curl \
  wget \
  vim \
  htop \
  tree \
  unzip \
  zip
