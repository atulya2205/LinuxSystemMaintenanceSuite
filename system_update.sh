#!/bin/bash
#System update and cleanup script
#Enable strict error checking
set -e 
#Log file location
LOG_FILE="$HOME/Backups/system_update_log.txt"
#Redirect all output to console AND log
exec > >(tee -a "$LOG_FILE") 2>&1
echo "==============================="
echo "System update started at: $(date)"
echo "==============================="
# Update package lists
echo "🔄 Updating package lists..."
sudo apt update

# Upgrade installed packages
echo "⬆️ Upgrading installed packages..."
sudo apt -y upgrade

# Remove unnecessary packages
echo "🧹 Removing unnecessary packages..."
sudo apt -y autoremove

# Clean package cache
echo "🧽 Cleaning package cache..."
sudo apt clean
echo "==============================="
echo "System update finished at: $(date)"
echo "==============================="

