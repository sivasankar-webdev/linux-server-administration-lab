# SSH Remote Administration Configuration

## 1. Overview

Configured and tested SSH (Secure Shell) to remotely access and administer an Ubuntu Server virtual machine from a Windows computer.

## 2. SSH Installation and Service

SSH server package:

```bash
sudo apt update
sudo apt install openssh-server
```

Enable and start the SSH service:

```bash
sudo systemctl enable ssh
sudo systemctl start ssh
sudo systemctl status ssh
```

## 3. SSH Network Configuration

VirtualBox network mode: NAT

Port forwarding configuration:

| Setting | Value |
|---|---|
| Protocol | TCP |
| Host IP | 127.0.0.1 |
| Host Port | 2222 |
| Guest IP | Blank |
| Guest Port | 22 |

## 4. Remote Connection from Windows

Connected to Ubuntu Server using Windows PowerShell:

```powershell
ssh -p 2222 ubuntulab@127.0.0.1
```

## 5. SSH Key-Based Authentication

Generated an Ed25519 SSH key pair on Windows and configured the public key on Ubuntu Server.

Public key location on Windows:

```text
%USERPROFILE%\.ssh\id_ed25519.pub
```

Ubuntu authorized keys location:

```text
~/.ssh/authorized_keys
```

The private key remains on the Windows computer and must never be shared.

## 6. SSH Verification

Commands used:

```bash
sudo systemctl status ssh
whoami
hostnamectl
```

## 7. Security Practices

- Used SSH for remote server administration.
- Configured public-key authentication.
- Kept the private SSH key confidential.
- Used appropriate permissions for the SSH directory and authorized_keys file.

## 8. Summary

Practised remote Linux server administration using OpenSSH, VirtualBox NAT port forwarding, and Ed25519 public-key authentication.