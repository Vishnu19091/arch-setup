#!/bin/bash

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "======================================"
echo "       Arch Linux Setup Script"
echo "======================================"

echo
echo "[1/4] Updating system..."
sudo pacman -Syu --noconfirm

echo
echo "[2/4] Installing official packages..."

sudo pacman -S --needed --noconfirm \
    $(grep -vE '^\s*#|^\s*$' "$REPO_DIR/packages/pacman.txt")

echo
echo "[3/4] Installing AUR packages..."

if command -v yay &> /dev/null; then

    yay -S --needed --noconfirm \
        $(grep -vE '^\s*#|^\s*$' "$REPO_DIR/packages/aur.txt")

elif command -v paru &> /dev/null; then

    paru -S --needed --noconfirm \
        $(grep -vE '^\s*#|^\s*$' "$REPO_DIR/packages/aur.txt")

else

    echo "ERROR: Neither yay nor paru is installed."
    echo "Install an AUR helper first."
    exit 1

fi

echo
echo "[4/4] Setup complete!"

echo
echo "You should reboot now."
