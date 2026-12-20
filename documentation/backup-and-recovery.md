# Linux Backup and Recovery

## 1. Overview

Practised Linux file backup, archive creation, scheduled backup automation, and file recovery on Ubuntu Server.

## 2. Manual Backup

Used the tar command to create compressed backup archives.

```bash
tar -czvf backup.tar.gz /path/to/source/
```

Options:
- `c`: Create an archive.
- `z`: Compress using gzip.
- `v`: Display processed files.
- `f`: Specify the archive filename.

## 3. Verify Backup Files

Listed backup archive contents:

```bash
tar -tzvf backup.tar.gz
```

Checked backup file size:

```bash
ls -lh backup.tar.gz
```

## 4. Backup Automation Using Bash

Created a Bash script to automate backup creation.

Example script:

```bash
#!/bin/bash

SOURCE="$HOME/backup-demo"
DEST="$HOME/backups"

mkdir -p "$DEST"

DATE=$(date +%Y-%m-%d_%H-%M-%S)

tar -czf "$DEST/backup_$DATE.tar.gz" -C "$HOME" backup-demo

echo "Backup completed: $DEST/backup_$DATE.tar.gz"
```

## 5. Scheduled Backups Using Cron

Used cron to schedule automatic backup execution.

Opened the cron configuration:

```bash
crontab -e
```

Example schedule (daily at 2:00 AM):

```cron
0 2 * * * /path/to/backup.sh
```

Checked scheduled cron jobs:

```bash
crontab -l
```

## 6. Backup Recovery

Listed files inside a backup archive:

```bash
tar -tzf backup.tar.gz
```

Restored files from an archive:

```bash
tar -xzf backup.tar.gz -C /path/to/restore/
```

## 7. Backup Verification

Checked backup archive availability and contents before restoring files.

## 8. Summary

Practised manual backup creation, compressed archives, Bash backup automation, cron scheduling, backup verification, and file recovery on Ubuntu Server.