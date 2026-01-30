#!/bin/bash
# Fetch and set NASA James Webb Space Telescope wallpapers

API_KEY="DEMO_KEY"  # NASA's demo key, rate-limited (30 req/hour)
API_URL="https://api.nasa.gov/planetary/apod"
CACHE_DIR="$HOME/.cache/jwst-wallpapers"
CURRENT_LINK="$CACHE_DIR/current.jpg"

# Create cache directory if it doesn't exist
mkdir -p "$CACHE_DIR"

# Fetch latest JWST/NASA image
fetch_nasa_image() {
    local date=$(date +%Y-%m-%d)
    local response=$(curl -s "${API_URL}?api_key=${API_KEY}&date=${date}")

    # Check if response is valid
    if [ -z "$response" ]; then
        echo "Failed to fetch from NASA API"
        return 1
    fi

    # Parse JSON for image URL (prefer jq, fallback to grep/sed)
    local image_url=""
    if command -v jq &> /dev/null; then
        image_url=$(echo "$response" | jq -r '.hdurl // .url // empty')
    else
        # Fallback to grep/sed if jq not available
        image_url=$(echo "$response" | grep -oP '"hdurl"\s*:\s*"\K[^"]+' || echo "$response" | grep -oP '"url"\s*:\s*"\K[^"]+')
    fi

    # Check if we got a valid image URL
    if [ -n "$image_url" ] && [[ "$image_url" == http* ]]; then
        # Only download if it's an image file
        if [[ "$image_url" =~ \.(jpg|jpeg|png)$ ]]; then
            echo "Downloading image from: $image_url"
            curl -s "$image_url" -o "$CACHE_DIR/nasa-${date}.jpg"
            ln -sf "$CACHE_DIR/nasa-${date}.jpg" "$CURRENT_LINK"
            return 0
        else
            echo "APOD for today is not an image (might be video)"
            return 1
        fi
    else
        echo "No valid image URL found"
        return 1
    fi
}

# Set wallpaper using xwallpaper
set_wallpaper() {
    if [ -f "$CURRENT_LINK" ]; then
        echo "Setting wallpaper: $CURRENT_LINK"
        xwallpaper --zoom "$CURRENT_LINK"
        return 0
    else
        echo "No wallpaper found in cache"
        # Fallback to default wallpaper if it exists
        if [ -f "$HOME/desktop/linux-de/misc/wallpaper/wallpaper.jpg" ]; then
            echo "Using fallback wallpaper"
            xwallpaper --zoom "$HOME/desktop/linux-de/misc/wallpaper/wallpaper.jpg"
        fi
        return 1
    fi
}

# Main logic
echo "NASA Wallpaper Fetcher - $(date)"

# Try to fetch new image, but don't fail if it doesn't work
if ! fetch_nasa_image; then
    echo "Using cached or fallback wallpaper"
fi

# Always try to set a wallpaper
set_wallpaper
