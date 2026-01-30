#!/bin/bash

# Wallpaper rotation script for productivity
# Cycles through wallpapers to keep things fresh

WALLPAPER_DIR="$HOME/desktop/linux-de/misc/wallpaper"
INTERVAL=1800  # 30 minutes (1800 seconds) - adjust for productivity

# Create wallpapers directory if it doesn't exist
mkdir -p "$WALLPAPER_DIR"

# Check if wallpapers exist
if [ ! "$(ls -A $WALLPAPER_DIR/*.{jpg,png} 2>/dev/null)" ]; then
    echo "No wallpapers found in $WALLPAPER_DIR"
    exit 1
fi

while true; do
    # Get random wallpaper
    WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" \) | shuf -n 1)

    if [ -n "$WALLPAPER" ]; then
        # Set wallpaper (centered on bottom right)
        xwallpaper --zoom "$WALLPAPER"
        echo "Wallpaper changed to: $(basename "$WALLPAPER")"
    fi

    sleep "$INTERVAL"
done
