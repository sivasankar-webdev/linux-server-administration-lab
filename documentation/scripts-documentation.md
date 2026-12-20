# Linux Server Automation Scripts

## 1. Overview

This project includes two Bash scripts developed to automate common Linux server administration tasks.

1. `backup.sh` – Creates compressed backups of important directories.
2. `server-monitor.sh` – Collects and displays basic Ubuntu server health information.

## 2. Backup Script

**Script Name:** `backup.sh`

**Purpose:**

Automates the backup of the `company-data` directory and stores the compressed backup files in the backups directory.

**Script Location:**

`/home/ubuntulab/backup.sh`

**Backup Destination:**

`/home/ubuntulab/backups/`

**Functions:**

- Checks whether the source directory exists.
- Creates the backup destination directory if it does not exist.
- Generates a timestamp for the backup filename.
- Creates a compressed `.tar.gz` backup using the tar command.
- Displays success or failure messages.

**Execution Command:**

```bash
./backup.sh
```

**Example Backup Filename:**

`company-backup-YYYY-MM-DD_HH-MM-SS.tar.gz`

## 3. Server Monitoring Script

**Script Name:** `server-monitor.sh`

**Purpose:**

Collects and displays basic Ubuntu server information and monitors important system services.

**Script Location:**

`/home/ubuntulab/server-monitor.sh`

**Information Collected:**

- Current date and time
- Server hostname
- Operating system information
- System uptime
- Memory usage
- Disk usage
- CPU information
- SSH service status
- Nginx service status
- Cron service status

**Execution Command:**

```bash
./server-monitor.sh
```

**Expected Result:**

The script displays a server report containing system information, resource usage and the status of the selected services.

## 4. Automated Backup Scheduling

The backup script is scheduled using Cron to execute automatically every day at midnight.

**Cron Schedule:**

```cron
0 0 * * * /bin/bash /home/ubuntulab/backup.sh >> /home/ubuntulab/backup.log 2>&1
```

**Explanation:**

- `0 0` – Runs at midnight.
- `* * *` – Runs every day, every month.
- `/bin/bash` – Executes the backup script using Bash.
- `>>` – Appends output to the log file.
- `2>&1` – Redirects error output to the same log file.

**Log File:**

`/home/ubuntulab/backup.log`

Note: The Ubuntu virtual machine must be running when the scheduled backup is due.

## 5. Skills Practiced

- Bash scripting
- Linux command-line administration
- Automated backup management
- Cron job scheduling
- Server resource monitoring
- Linux service monitoring
- Log management
- Script execution and troubleshooting

## 6. Conclusion

These scripts demonstrate practical Linux administration and automation skills, including backup creation, scheduled tasks, system monitoring and basic service health checks. They are part of the Linux Server Administration and Monitoring Lab.