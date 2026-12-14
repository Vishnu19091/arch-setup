#!/bin/bash

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIGS_DIR="$REPO_DIR/configs"
CONFIG_DIR="$HOME/.config"

CONFIGS_ONLY=false

if [[ "${1:-}" == "--configs-only" ]]; then
    CONFIGS_ONLY=true
fi

echo "======================================"
echo "       Arch Linux Setup Script"
echo "======================================"

# Don't run the installer as root
if [[ "$EUID" -eq 0 ]]; then
    echo "ERROR: Run this script as your normal user, not root."
    exit 1
fi

echo

if [[ $# -gt 0 && "$1" != "--configs-only" ]]; then
    echo "Usage: ./install.sh [--configs-only]"
    exit 1
fi

if [[ "$CONFIGS_ONLY" == false ]]; then

    echo "[1/5] Updating system..."
    sudo pacman -Syu --noconfirm

    echo
    echo "[2/5] Installing official packages..."

    mapfile -t PACMAN_PACKAGES < <(
        grep -vE '^[[:space:]]*(#|$)' "$REPO_DIR/packages/pacman.txt"
    )

    sudo pacman -S --needed --noconfirm "${PACMAN_PACKAGES[@]}"

    echo
    echo "[3/5] Installing AUR packages..."

    mapfile -t AUR_PACKAGES < <(
        grep -vE '^[[:space:]]*(#|$)' "$REPO_DIR/packages/aur.txt"
    )

    if command -v yay &>/dev/null; then

        yay -S --needed --noconfirm "${AUR_PACKAGES[@]}"

    elif command -v paru &>/dev/null; then

        paru -S --needed --noconfirm "${AUR_PACKAGES[@]}"

    else

        echo "ERROR: Neither yay nor paru is installed."
        echo "Install an AUR helper first."
        exit 1

    fi

        echo
    echo "[4/6] Setting up MariaDB..."

    if [[ ! -d /var/lib/mysql/mysql ]]; then
        sudo mariadb-install-db \
            --user=mysql \
            --basedir=/usr \
            --datadir=/var/lib/mysql
    fi

    sudo systemctl enable --now mariadb

    echo "MariaDB setup completed!"
fi

echo
echo "[5/6] Deploying configurations..."

mkdir -p "$CONFIG_DIR"

BACKUP_DIR=""

for SOURCE_DIR in "$CONFIGS_DIR"/*/; do

    [[ -d "$SOURCE_DIR" ]] || continue

    APP_NAME="$(basename "$SOURCE_DIR")"
    TARGET_DIR="$CONFIG_DIR/$APP_NAME"

    echo "Configuring: $APP_NAME"

    # Backup existing configuration
    if [[ -e "$TARGET_DIR" || -L "$TARGET_DIR" ]]; then

        if [[ -z "$BACKUP_DIR" ]]; then
            BACKUP_DIR="$HOME/.config-backups/$(date +%Y%m%d-%H%M%S)"
            mkdir -p "$BACKUP_DIR"
        fi

        echo "  Backing up existing configuration..."

        cp -a "$TARGET_DIR" "$BACKUP_DIR/"

    fi

    # Create destination directory
    mkdir -p "$TARGET_DIR"

    # Copy all configuration files, including hidden files
    cp -a "$SOURCE_DIR/." "$TARGET_DIR/"

    echo "  Done!"
done

    echo
    echo "Deploying wallpapers..."

    WALLPAPER_SOURCE="$REPO_DIR/wallpapers"
    WALLPAPER_DEST="$HOME/Pictures/Wallpapers"

    if [[ -d "$WALLPAPER_SOURCE" ]]; then
        mkdir -p "$WALLPAPER_DEST"
        cp -an "$WALLPAPER_SOURCE/." "$WALLPAPER_DEST/"
        echo "Wallpapers deployed successfully."
    else
        echo "No wallpapers directory found. Skipping."
    fi

echo
echo "[6/6] Setup complete!"

if [[ -n "$BACKUP_DIR" ]]; then
    echo "Previous configurations backed up to:"
    echo "$BACKUP_DIR"
fi

echo
if [[ "$CONFIGS_ONLY" == true ]]; then
    echo "Configuration deployment completed."
else
    echo "Installation completed. A reboot is recommended."
fi
