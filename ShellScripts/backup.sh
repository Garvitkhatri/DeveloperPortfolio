#!/bin/bash
# Author: Garvit Khatri (Roll No. 2601660023)
# Purpose: Create a timestamped compressed backup of a folder.

# 1. An argument must be provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# 2. The folder must exist
if [ ! -d "$1" ]; then
    echo "Error: folder '$1' does not exist."
    exit 1
fi

SOURCE=$(realpath "$1")
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

# 3. Create the archive, then report and log the result
if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$ARCHIVE" | cut -f1)
    echo "Backup successful: $(basename "$ARCHIVE") (size: $SIZE)"
    echo "$TIMESTAMP | SUCCESS | $SOURCE -> $ARCHIVE" >> "$LOG_FILE"
else
    echo "Error: backup failed."
    echo "$TIMESTAMP | FAILED | $SOURCE" >> "$LOG_FILE"
    exit 1
fi
