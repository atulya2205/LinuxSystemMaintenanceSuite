#!/bin/bash
#Enable strict error checking
set -e
#Log file location
LOG_FILE="$HOME/Backups/backup_log.txt"
#Redirect all output (stdout & stderr) to both console and log
exec > >(tee -a "$LOG_FILE") 2>&1
echo "==============================="
echo "Backup started at: $(date)"
echo "==============================="
#Simple Backup Script
#Folder to back up
SOURCE="$HOME/test_files"
#Destination folder where backups are stored
DEST="$HOME/Backups"
#Make sure destination exists
mkdir -p "$DEST"
#If the souce folder doesn't exist, create iot with sample files
if [ ! -d "$SOURCE" ]; then
      mkdir -p "$SOURCE" 
      echo "Sample file 1" > "$SOURCE/file1.txt"
      echo "Sample file 2" > "$SOURCE/file2.txt"
      echo "Created $SOURCE with sample files."
fi 
#Current date/time for backup folder name 
DATE=$(date +%Y-%m-%d_%H-%M-%S)
#Create a unique backup folder 
BACKUP_FOLDER="$DEST/backup_$DATE"
mkdir -p "$BACKUP_FOLDER"
#Copy files from SOURCE to BAckup folder
if cp -r "$SOURCE/"* "$BACKUP_FOLDER"; then
      echo "Files copied Successfully!"
else 
      echo "Error: Failed to copy files."
      exit 1 
fi
#Confirmation message
echo "Backup completed successfully!"
echo "Files from $SOURCE were copied to $BACKUP_FOLDER"
echo "Backup finished at: $(date)"
echo "==============================="
