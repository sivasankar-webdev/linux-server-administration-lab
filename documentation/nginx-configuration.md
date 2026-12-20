# Nginx Web Server Configuration

## 1. Overview

Installed and configured Nginx on Ubuntu Server to host a simple website and practise basic web server administration.

## 2. Nginx Installation

Commands used:

```bash
sudo apt update
sudo apt install nginx
```

## 3. Nginx Service Management

Started and enabled the Nginx service:

```bash
sudo systemctl start nginx
sudo systemctl enable nginx
sudo systemctl status nginx
```

Other service management commands:

```bash
sudo systemctl restart nginx
sudo systemctl reload nginx
sudo systemctl stop nginx
```

## 4. Website Configuration

Default website directory:

```text
/var/www/html/
```

Default website file:

```text
/var/www/html/index.nginx-debian.html
```

Website content was managed using Linux file-editing commands.

## 5. Configuration Testing

Checked Nginx configuration syntax:

```bash
sudo nginx -t
```

Checked HTTP response:

```bash
curl -I http://localhost
```

## 6. Port Verification

Checked whether Nginx was listening on HTTP port 80:

```bash
sudo ss -tulnp | grep :80
```

## 7. Logs and Troubleshooting

Nginx access log:

```bash
sudo tail -n 20 /var/log/nginx/access.log
```

Nginx error log:

```bash
sudo tail -n 20 /var/log/nginx/error.log
```

Service logs:

```bash
sudo journalctl -u nginx -n 20
```

## 8. Summary

Practised installing and managing Nginx, hosting a basic website, testing web server configuration, checking HTTP responses, inspecting listening ports and troubleshooting service logs.