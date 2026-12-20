# UFW Firewall Configuration

## 1. Overview

Practised firewall management on Ubuntu Server using UFW (Uncomplicated Firewall).

UFW provides a simple way to manage incoming and outgoing network traffic.

## 2. Firewall Installation

Checked UFW availability:

```bash
sudo apt update
sudo apt install ufw
```

## 3. Firewall Status

Checked the current firewall status:

```bash
sudo ufw status
sudo ufw status verbose
```

## 4. Firewall Rules

Allowed SSH traffic:

```bash
sudo ufw allow 22/tcp
```

Allowed HTTP traffic for the Nginx web server:

```bash
sudo ufw allow 80/tcp
```

Checked configured firewall rules:

```bash
sudo ufw status numbered
```

## 5. Enable and Disable Firewall

Commands practised:

```bash
sudo ufw enable
sudo ufw disable
```

**Note:** Firewall activation should be performed carefully to avoid losing remote SSH access.

## 6. Firewall Rule Management

Example commands:

```bash
sudo ufw delete allow 80/tcp
sudo ufw allow 80/tcp
```

## 7. Security Practices

- Reviewed firewall status and configured rules.
- Allowed only the required services for the lab.
- Considered SSH access before enabling firewall protection.
- Verified firewall rules after changes.

## 8. Summary

Practised basic Ubuntu firewall administration using UFW, including checking firewall status, allowing service ports, managing rules and understanding SSH access protection.