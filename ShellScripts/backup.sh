#!/bin/bash
# Author: Harsh Tewatia

if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

SOURCE=$(realpath "$1")
DEST="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$DEST"

STAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$DEST/backup_$STAMP.tar.gz"

if tar -czf "$FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    echo "Backup created successfully!"
    echo "File: $FILE"
    du -h "$FILE"
    echo "$(date): Backup successful - $FILE" >> "$DEST/backup.log"
else
    echo "Backup failed."
    echo "$(date): Backup failed" >> "$DEST/backup.log"
    exit 1
fi
