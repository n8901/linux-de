#!/bin/bash
# Audio Profile System - Dynamic quality/latency switching

PROFILE_DIR="$HOME/.config/pulse-profiles"
DAEMON_CONF="/etc/pulse/daemon.conf"

mkdir -p "$PROFILE_DIR"

# Create profile configurations
create_profiles() {
    # Low Latency Profile (Gaming)
    cat > "$PROFILE_DIR/lowlatency.conf" <<EOF
# Low Latency Profile - Gaming & Real-time Audio
default-sample-format = s16le
default-sample-rate = 48000
alternate-sample-rate = 44100
default-sample-channels = 2
default-fragments = 2
default-fragment-size-msec = 2
resample-method = speex-float-1
enable-lfe-remixing = no
high-priority = yes
nice-level = -11
realtime-scheduling = yes
realtime-priority = 9
rlimit-rtprio = 9
daemonize = no
exit-idle-time = -1
EOF

    # High Quality Profile (Music Production)
    cat > "$PROFILE_DIR/highquality.conf" <<EOF
# High Quality Profile - Music & Production
default-sample-format = s32le
default-sample-rate = 96000
alternate-sample-rate = 48000
default-sample-channels = 2
default-fragments = 4
default-fragment-size-msec = 10
resample-method = speex-float-10
enable-lfe-remixing = yes
high-priority = yes
nice-level = -15
realtime-scheduling = yes
realtime-priority = 9
rlimit-rtprio = 9
daemonize = no
exit-idle-time = -1
EOF

    # Balanced Profile (Default Desktop)
    cat > "$PROFILE_DIR/balanced.conf" <<EOF
# Balanced Profile - Desktop Use
default-sample-format = s24le
default-sample-rate = 48000
alternate-sample-rate = 44100
default-sample-channels = 2
default-fragments = 3
default-fragment-size-msec = 5
resample-method = speex-float-5
enable-lfe-remixing = yes
high-priority = yes
nice-level = -11
realtime-scheduling = yes
realtime-priority = 5
rlimit-rtprio = 5
daemonize = no
exit-idle-time = -1
EOF

    echo "Audio profiles created in $PROFILE_DIR"
}

# Switch audio profile
switch_profile() {
    local profile=$1
    local conf_file="$PROFILE_DIR/${profile}.conf"

    if [ ! -f "$conf_file" ]; then
        echo "Error: Profile '$profile' not found"
        echo "Available: lowlatency, highquality, balanced"
        return 1
    fi

    echo "Switching to $profile audio profile..."

    # Stop PulseAudio
    pulseaudio --kill 2>/dev/null
    sleep 1

    # Copy profile to user config
    mkdir -p ~/.config/pulse
    cp "$conf_file" ~/.config/pulse/daemon.conf

    # Start PulseAudio
    pulseaudio --start

    echo "✓ Audio profile switched to: $profile"

    # Show current settings
    case $profile in
        lowlatency)
            echo "  • Latency: 2ms (ultra-low)"
            echo "  • Quality: 16-bit/48kHz"
            echo "  • Best for: Gaming, VoIP, real-time"
            ;;
        highquality)
            echo "  • Latency: 10ms"
            echo "  • Quality: 32-bit/96kHz"
            echo "  • Best for: Music production, audiophile"
            ;;
        balanced)
            echo "  • Latency: 5ms"
            echo "  • Quality: 24-bit/48kHz"
            echo "  • Best for: General desktop use"
            ;;
    esac
}

# Show current profile
show_current() {
    if [ -f ~/.config/pulse/daemon.conf ]; then
        echo "Current audio configuration:"
        grep -E "^(default-sample-rate|default-fragment-size-msec|resample-method)" ~/.config/pulse/daemon.conf
    else
        echo "No custom profile configured (using system defaults)"
    fi
}

# Main script
case "${1:-}" in
    lowlatency|gaming)
        create_profiles
        switch_profile lowlatency
        ;;
    highquality|music)
        create_profiles
        switch_profile highquality
        ;;
    balanced|default)
        create_profiles
        switch_profile balanced
        ;;
    current|status)
        show_current
        ;;
    *)
        echo "Usage: $0 {lowlatency|highquality|balanced|current}"
        echo ""
        echo "Profiles:"
        echo "  lowlatency  - 2ms latency, gaming/VoIP (16-bit/48kHz)"
        echo "  highquality - 10ms latency, music production (32-bit/96kHz)"
        echo "  balanced    - 5ms latency, general use (24-bit/48kHz)"
        echo "  current     - Show current configuration"
        exit 1
        ;;
esac
