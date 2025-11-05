#!/bin/bash
# System Maintenance Suite Menu

# Enable strict error checking
set -e

# Log file for menu actions
LOG_FILE="$HOME/Backups/maintenance_suite_log.txt"

# Redirect all output to console AND log
exec > >(tee -a "$LOG_FILE") 2>&1

echo "==============================="
echo "System Maintenance Suite started at: $(date)"
echo "==============================="
while true; do
    echo
    echo "Select an option:"
    echo "1) Run Backup Script"
    echo "2) Run System Update & Cleanup"
    echo "3) Exit"
    read -p "Enter your choice [1-3]: " choice

    case $choice in
        1)
            echo "Running backup script..."
            ./backup.sh
            ;;
        2)
            echo "Running system update script..."
            ./system_update.sh
            ;;
        3)
            echo "Exiting System Maintenance Suite."
            break
            ;;
        *)
            echo "Invalid option. Please enter 1, 2, or 3."
            ;;
    esac
done

echo "==============================="
echo "System Maintenance Suite finished at: $(date)"
echo "==============================="
