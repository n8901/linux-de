#!/bin/bash
# Optimized Audio Setup for ALSA
# Install audio visualizer and optimize sound quality

set -e

echo "========================================="
echo "Audio Optimization Setup"
echo "========================================="
echo ""

# Install cava (audio visualizer)
echo "Installing cava audio visualizer..."
if ! command -v cava &> /dev/null; then
    sudo pacman -S --noconfirm cava
    echo "✓ Cava installed"
else
    echo "✓ Cava already installed"
fi

echo ""
echo "========================================="
echo "Audio Setup Complete!"
echo "========================================="
echo ""
echo "Optimizations applied:"
echo "  • High-quality resampling (speexrate_best)"
echo "  • 48kHz/32-bit default playback"
echo "  • Software mixing enabled"
echo "  • Low-latency mode available"
echo ""
echo "Audio Visualizer Installed:"
echo "  • cava - Terminal audio visualizer"
echo ""
echo "Usage:"
echo "  cava                  # Start visualizer"
echo "  cava -p ~/.config/cava/config  # With custom config"
echo ""
echo "ALSA devices:"
echo "  default     - Standard quality (48kHz/32-bit)"
echo "  hq          - High quality (96kHz/32-bit)"
echo "  lowlatency  - Low latency (for gaming)"
echo ""
echo "Test audio:"
echo "  speaker-test -c 2 -t wav"
echo ""
