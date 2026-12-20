# Linux User and Permission Management

## 1. Overview

Practised Linux user and group administration, file ownership, and permission management on Ubuntu Server.

## 2. User Management

Commands practised:

```bash
whoami
id
sudo adduser trainee
id trainee
sudo passwd trainee
```

Purpose:
- Identify the currently logged-in user.
- Display user and group information.
- Create a new Linux user.
- Check user account details.
- Set or change a user's password.

## 3. Group Management

Commands practised:

```bash
groups
sudo groupadd projectteam
sudo usermod -aG projectteam trainee
groups trainee
```

Purpose:
- View group membership.
- Create a Linux group.
- Add a user to a supplementary group.
- Verify group membership.

## 4. File Permissions

Commands practised:

```bash
ls -l
chmod 755 filename
chmod 644 filename
```

Purpose:
- View file permissions.
- Modify file permissions.
- Understand read, write, and execute permissions.

## 5. Ownership Management

Commands practised:

```bash
sudo chown trainee filename
sudo chown trainee:projectteam filename
```

Purpose:
- Change file ownership.
- Change file group ownership.

## 6. Practical Learning

Practised creating users and groups, assigning group membership, changing file permissions, and managing file ownership.

## 7. Summary

Developed practical knowledge of Linux user administration, group management, file permissions, and ownership using Ubuntu Server.