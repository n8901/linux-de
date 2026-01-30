#!/bin/bash
# Setup and configure PulseAudio for optimal performance

set -e

echo "========================================="
echo "Audio System Setup"
echo "========================================="
echo ""

# Check if PulseAudio is installed
if ! command -v pulseaudio &> /dev/null; then
    echo "PulseAudio not found. Installing..."
    sudo pacman -S --needed pulseaudio pulseaudio-alsa pavucontrol
else
    echo "✓ PulseAudio is installed"
fi

echo ""

# Create PulseAudio config directory
mkdir -p ~/.config/pulse

# Create optimized daemon.conf
echo "Creating optimized PulseAudio configuration..."
cat > ~/.config/pulse/daemon.conf << 'EOF'
# PulseAudio Daemon Configuration
# Optimized for low latency and quality

# Default sample format
default-sample-format = s16le
default-sample-rate = 48000
alternate-sample-rate = 44100
default-sample-channels = 2

# Fragment size (lower = lower latency, higher CPU usage)
default-fragments = 4
default-fragment-size-msec = 5

# Resampling quality (0-10, higher = better quality)
resample-method = speex-float-5

# Disable flat volumes (better volume control)
flat-volumes = no

# Enable realtime scheduling
high-priority = yes
nice-level = -11
realtime-scheduling = yes
realtime-priority = 5

# Exit idle time (-1 = never exit)
exit-idle-time = -1
EOF

echo "✓ Created ~/.config/pulse/daemon.conf"
echo ""

# Create default.pa configuration
echo "Creating PulseAudio startup configuration..."
cat > ~/.config/pulse/default.pa << 'EOF'
#!/usr/bin/pulseaudio -nF
# PulseAudio Startup Script

# Load audio drivers
.include /etc/pulse/default.pa

# Automatically switch to newly connected devices
load-module module-switch-on-connect

# Enable echo cancellation (useful for calls/meetings)
# load-module module-echo-cancel aec_method=webrtc source_name=echocancel sink_name=echocancel1

# Increase buffer size for some applications (optional)
# load-module module-udev-detect tsched=0
EOF

echo "✓ Created ~/.config/pulse/default.pa"
echo ""

# Stop any running PulseAudio instance
echo "Restarting PulseAudio..."
pulseaudio -k 2>/dev/null || true
sleep 1

# Start PulseAudio
pulseaudio --start --exit-idle-time=-1

echo "✓ PulseAudio started"
echo ""

# Check status
if pulseaudio --check; then
    echo "✓ PulseAudio is running"
else
    echo "✗ PulseAudio failed to start"
    exit 1
fi

echo ""
echo "========================================="
echo "Audio System Setup Complete!"
echo "========================================="
echo ""
echo "Configuration:"
echo "  - Sample rate: 48000 Hz"
echo "  - Low latency mode enabled"
echo "  - Flat volumes disabled"
echo "  - Auto device switching enabled"
echo ""
echo "Tools:"
echo "  - pavucontrol: Volume control GUI"
echo "  - pactl: Command-line control"
echo "  - pacmd: Advanced control"
echo ""
echo "Useful commands:"
echo "  pactl list sinks short              # List audio outputs"
echo "  pactl set-sink-volume @DEFAULT_SINK@ +5%   # Volume up"
echo "  pactl set-sink-volume @DEFAULT_SINK@ -5%   # Volume down"
echo "  pactl set-sink-mute @DEFAULT_SINK@ toggle  # Toggle mute"
echo ""
echo "Test audio:"
echo "  speaker-test -t wav -c 2           # Test speakers"
echo ""
