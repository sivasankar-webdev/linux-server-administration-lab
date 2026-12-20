
#!/bin/bash

# Linux Server Monitoring Script

echo "=================================="
echo "       UBUNTU SERVER REPORT"
echo "=================================="

echo ""
echo "DATE AND TIME"
date

echo ""
echo "HOSTNAME"
hostname

echo ""
echo "OPERATING SYSTEM"
grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2

echo ""
echo "SYSTEM UPTIME"
uptime

echo ""
echo "MEMORY USAGE"
free -h

echo ""
echo "DISK USAGE"
df -h

echo ""
echo "CPU INFORMATION"
lscpu | grep "Model name" | head -n 1

echo ""
echo "SERVICE STATUS"

for service in ssh nginx cron
do
    if systemctl is-active --quiet "$service"; then
        echo "$service: RUNNING"
    else
        echo "$service: NOT RUNNING"
    fi
done

echo ""
echo "=================================="
echo "       REPORT COMPLETED"
echo "=================================="
