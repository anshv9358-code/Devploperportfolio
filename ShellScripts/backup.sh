#!/usr/bin/env bash
# Author: Ansh Verma (Roll No: 2601010051, Section A)

if [ "$#" -lt 1 ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SRC_DIR="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
STAMP_FILE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p "$BACKUP_DIR"

if [ ! -d "$SRC_DIR" ]; then
  echo "Error: Source folder '$SRC_DIR' does not exist." >&2
  echo "[$TIMESTAMP] FAILURE Source folder '$SRC_DIR' not found." >> "$LOG_FILE"
  exit 1
fi

ARCHIVE_NAME="backup_${STAMP_FILE}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"
PARENT_DIR=$(dirname "$SRC_DIR")
BASE_NAME=$(basename "$SRC_DIR")

if tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$BASE_NAME"; then
  SIZE_HUMAN=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
  echo "Backup created successfully: $ARCHIVE_NAME (Size: $SIZE_HUMAN)"
  echo "[$TIMESTAMP] SUCCESS Created $ARCHIVE_NAME ($SIZE_HUMAN) from $SRC_DIR" >> "$LOG_FILE"
else
  echo "Error: Failed to create backup archive." >&2
  echo "[$TIMESTAMP] FAILURE Could not archive $SRC_DIR" >> "$LOG_FILE"
  exit 1
fi
