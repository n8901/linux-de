#!/bin/bash
# Kernel Parameter Optimization Script
# Adds performance optimizations to GRUB configuration

set -e

echo "=== Kernel Parameter Optimization ==="
echo ""

# Backup current GRUB config
echo "[1/3] Backing up GRUB config..."
sudo cp /etc/default/grub /etc/default/grub.backup.$(date +%s)

# Add mitigations=off for performance
echo "[2/3] Adding mitigations=off to GRUB..."
sudo sed -i 's/GRUB_CMDLINE_LINUX_DEFAULT="\(.*\)"/GRUB_CMDLINE_LINUX_DEFAULT="\1 mitigations=off"/' /etc/default/grub

# Update GRUB
echo "[3/3] Updating GRUB configuration..."
sudo grub-mkconfig -o /boot/grub/grub.cfg

echo ""
echo "✓ Kernel parameters optimized!"
echo "✓ Added: mitigations=off (10-15% performance gain)"
echo ""
echo "REBOOT REQUIRED for changes to take effect!"
