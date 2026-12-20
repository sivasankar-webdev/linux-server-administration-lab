
#!/bin/bash

# Backup source and destination directories
SOURCE="$HOME/company-data"
DEST="$HOME/backups"

# Create backup directory if it does not exist
mkdir -p "$DEST"

# Check whether source directory exists
if [ ! -d "$SOURCE" ]; then
    echo "ERROR: Source directory does not exist: $SOURCE"
    exit 1
fi

# Generate timestamp
DATE=$(date +%Y-%m-%d_%H-%M-%S)

# Create compressed backup
BACKUP_FILE="$DEST/company-backup-$DATE.tar.gz"

if tar -czf "$BACKUP_FILE" -C "$HOME" company-data; then
    echo "SUCCESS: Backup completed"
    echo "Backup file: $BACKUP_FILE"
else
    echo "ERROR: Backup failed"
    exit 1
fi

