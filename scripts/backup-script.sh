#!/bin/bash
# Simple backup script

SOURCE="$HOME/important-files"
DEST="$HOME/backup/$(date +%Y%m%d)"

if [ ! -d "$SOURCE" ]; then
    echo "Source directory not found!"
    exit 1
fi

mkdir -p "$DEST"
cp -r "$SOURCE/"* "$DEST/" 2>/dev/null

echo "Backup completed successfully!"
echo "Backed up from: $SOURCE"
echo "Backed up to: $DEST"
