# Ubuntu Server Configuration

## 1. Server Information

- **Hostname:** ubuntulab
- **Operating System:** Ubuntu 24.04.5 LTS
- **Username:** ubuntulab
- **Virtualization:** Oracle VirtualBox
- **Host Operating System:** Windows 10
- **Network Mode:** NAT

## 2. Network Configuration

The server network configuration was inspected using:

```bash
ip addr
```

## 3. System Resource Information

The following commands were used to inspect server resources:

```bash
df -h
free -h
```

- Disk usage: Checked
- Memory usage: Checked

## 4. Server Services

### SSH Service

- Service name: ssh
- Purpose: Remote server administration
- Status: active (running)
- Verification command:

```bash
sudo systemctl status ssh
```

### Nginx Service

- Service name: nginx
- Purpose: Web server and website hosting
- Status: active (running)
- Verification command:

```bash
sudo systemctl status nginx
```

## 5. Commands Practised

```bash
hostnamectl
cat /etc/os-release
whoami
ip addr
df -h
free -h
sudo systemctl status ssh
sudo systemctl status nginx
```

## 6. Summary

Configured and inspected an Ubuntu Server virtual machine, checked network and system resources, and verified SSH and Nginx services as part of a Linux server administration lab.