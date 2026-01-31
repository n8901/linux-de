#!/bin/sh

# Start PulseAudio
pulseaudio --start --exit-idle-time=-1 &

# Screen layout
~/repo/misc/scripts/screen_layout.sh &

# Enhanced status bar with CPU, memory, disk, and network info
~/desktop/linux-de/statusbar.sh &

# Wallpaper rotation (James Webb images)
~/repo/misc/scripts/wallpaper_rotate.sh &

# Eye comfort mode - reduce blue light
redshift -O 2700 -b 0.6 &

# Display brightness adjustment
xrandr --output HDMI-0 --brightness 0.4 2>/dev/null

# Dmenu configuration - set colors and font
export DMENU_OPTS="-fn 'monospace-10' -nb '#1a1a1a' -nf '#cccccc' -sb '#005577' -sf '#ffffff'"

# Start DWM window manager
exec dbus-launch --exit-with-session dwm
