#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "=========================================="
echo "🚀 Starting System Post-Installation Script"
echo "=========================================="

# 1. Full system upgrade first (avoids partial-upgrade breakage)
sudo pacman -Syu --noconfirm

# 2. Ensure yay is available for AUR packages in the list
if ! command -v yay >/dev/null 2>&1; then
  echo "📦 Installing yay-bin..."
  sudo pacman -S --needed --noconfirm base-devel git
  tmp=$(mktemp -d)
  git clone https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin"
  (cd "$tmp/yay-bin" && makepkg -si --noconfirm)
  rm -rf "$tmp"
fi

# 3. Install all packages (official + AUR) from the saved list
if [ -f "$HOME/.pkglist" ]; then
  echo "📦 Installing $(wc -l < "$HOME/.pkglist") packages..."
  yay -S --needed --noconfirm - < "$HOME/.pkglist"
else
  echo "⚠️ Warning: $HOME/.pkglist not found! Skipping package installation."
fi

# 4. Enable saved systemd units
if [ -f "$HOME/.systemd-units.txt" ]; then
  mapfile -t units < "$HOME/.systemd-units.txt"
  if [ "${#units[@]}" -gt 0 ]; then
    echo "⚙️ Enabling ${#units[@]} systemd units..."
    sudo systemctl enable "${units[@]}"
  fi
else
  echo "⚠️ Warning: $HOME/.systemd-units.txt not found! Skipping systemd units."
fi

echo "✅ System bootstrap complete! Your configs, packages, and services match."
