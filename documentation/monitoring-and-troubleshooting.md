# Linux Server Monitoring and Troubleshooting

## 1. Overview

Practised monitoring Ubuntu Server resources, checking running processes, inspecting system logs and troubleshooting Linux services.

## 2. CPU and Memory Monitoring

Commands used:

```bash
top
free -h
uptime
```

Purpose:
- Monitor CPU and memory usage.
- Identify running processes.
- Check system uptime and load averages.

## 3. Disk Usage Monitoring

Commands used:

```bash
df -h
du -sh ~
lsblk
```

Purpose:
- Check filesystem disk usage.
- Identify directory storage consumption.
- Inspect available storage devices.

## 4. Process Management

Commands used:

```bash
ps aux
pgrep nginx
```

Purpose:
- List running processes.
- Identify processes by name.

## 5. Service Monitoring

Commands used:

```bash
sudo systemctl status ssh
sudo systemctl status nginx
sudo systemctl status cron
```

Purpose:
- Check the status of important server services.
- Identify inactive or failed services.

## 6. System Log Analysis

Commands used:

```bash
sudo journalctl -n 30
sudo journalctl -u nginx -n 20
sudo journalctl -u ssh -n 20
sudo journalctl -u cron -n 20
```

Purpose:
- Inspect recent system events.
- Investigate service errors.
- Review service activity.

## 7. Troubleshooting

Practised checking service status, reviewing logs, examining resource usage and investigating service problems.

Example troubleshooting commands:

```bash
sudo systemctl restart nginx
sudo nginx -t
sudo ss -tulnp
```

## 8. Summary

Developed practical Linux monitoring and troubleshooting skills using system monitoring commands, process inspection, systemd service management and journal logs.