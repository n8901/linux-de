#!/bin/bash
# Install recommended applications for optimized suckless setup

set -e  # Exit on error

echo "Installing recommended applications for suckless environment..."
echo "This will use pacman to install packages."
echo ""

# Core application groups
APPS=(
    # Audio system
    pulseaudio pulseaudio-alsa pavucontrol

    # Media viewers
    mpv sxiv

    # Screenshots
    flameshot maim slop xclip

    # PDF viewer
    zathura zathura-pdf-mupdf

    # System utilities
    htop

    # Screen lock
    slock

    # File manager
    pcmanfm

    # Wallpaper setter
    xwallpaper

    # JSON parser for NASA API
    jq

    # Brightness control (for laptops)
    brightnessctl

    # Additional useful tools
    curl wget git
)

echo "The following packages will be installed:"
printf '%s\n' "${APPS[@]}"
echo ""

read -p "Continue with installation? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Installation cancelled."
    exit 0
fi

echo ""
echo "Installing packages..."
sudo pacman -S --needed "${APPS[@]}"

echo ""
echo "Installation complete!"
echo ""
echo "Installed applications:"
echo "  - PulseAudio (audio system)"
echo "  - MPV (video player)"
echo "  - SXIV (image viewer)"
echo "  - Flameshot/Maim (screenshots)"
echo "  - Zathura (PDF viewer)"
echo "  - htop (system monitor)"
echo "  - slock (screen lock)"
echo "  - PCManFM (file manager)"
echo "  - xwallpaper (wallpaper setter)"
echo "  - jq (JSON parser)"
echo "  - brightnessctl (brightness control)"
echo ""
echo "Start PulseAudio with: pulseaudio --start --exit-idle-time=-1"
