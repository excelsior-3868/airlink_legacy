# PHPMixBill Complete Replication & Setup Guide

This guide details all necessary software packages, database migrations, FreeRADIUS modules, and router configuration commands to replicate this PHP MikroTik Billing system on your local PC or development server.

---

## 1. System Requirements & Software Stack

To run the complete system (Web panel, MariaDB database, and Radius AAA authentication), you will need the following stack.

### Required Software Packages (Ubuntu / Debian example)
You can install the core web and database stack using:
```bash
sudo apt update
sudo apt install -y apache2 mariadb-server php php-mysql php-gd php-xml php-mbstring php-curl freeradius freeradius-mysql
```

For **Windows** users, you can use:
* **Web & DB**: XAMPP, Laragon, or WampServer (includes Apache, PHP, and MariaDB/MySQL).
* **Radius Server**: FreeRADIUS running inside WSL (Windows Subsystem for Linux) or a virtual machine (e.g., VirtualBox with Ubuntu).

---

## 2. Step 1: Web Server & PHP Configuration

The application requires rewrite modules enabled and directory write permissions for compiled template cache.

### 2.1. Apache Configuration
Enable rewrite module:
```bash
sudo a2enmod rewrite
sudo systemctl restart apache2
```

Ensure your virtual host or Apache config allows directory override (`.htaccess` support). In `/etc/apache2/apache2.conf` or your site config:
```apache
<Directory /var/www/html/nalrd>
    Options Indexes FollowSymLinks
    AllowOverride All
    Require all granted
</Directory>
```

### 2.2. Folder Permissions
PHPMixBill dynamically compiles Smarty templates and generates reports. Ensure the web server user (`www-data` on Ubuntu) has write access to compilation directories:
```bash
sudo chown -R www-data:www-data /var/www/html/nalrd
sudo chmod -R 755 /var/www/html/nalrd
```

---

## 3. Step 2: MariaDB Database Setup & Import

Import the backup database file `nalrd_backup.sql` containing your configurations, transactions, customer records, and Radius authentication rules.

### 3.1. Create Database & User
Log into MariaDB as root:
```bash
sudo mysql -u root -p
```
Run the following SQL commands to initialize the database:
```sql
CREATE DATABASE nalrd CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE USER 'root'@'localhost' IDENTIFIED BY '8080';
GRANT ALL PRIVILEGES ON nalrd.* TO 'root'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

### 3.2. Import Backup Data
Import the backup dump file to the newly created database:
```bash
mysql -u root -p8080 nalrd < /var/www/html/nalrd/nalrd_backup.sql
```

---

## 4. Step 3: FreeRADIUS Configuration (AAA Server)

FreeRADIUS needs to be configured to look up user credentials and log accounting data in the shared MariaDB database instead of flat files.

### 4.1. Configure FreeRADIUS Database Connection
Edit `/etc/freeradius/3.0/mods-available/sql` (or `/etc/raddb/mods-available/sql` depending on OS) and update connection credentials:
```ini
sql {
    driver = "rlm_sql_mysql"
    dialect = "mysql"
    
    # Connection info
    server = "localhost"
    port = 3306
    login = "root"
    password = "8080"
    radius_db = "nalrd"
}
```

### 4.2. Enable SQL Module in FreeRADIUS
Enable the SQL module link inside FreeRADIUS:
```bash
sudo ln -s /etc/freeradius/3.0/mods-available/sql /etc/freeradius/3.0/mods-enabled/sql
```

Enable SQL queries inside the default authentication pipeline profile. Edit `/etc/freeradius/3.0/sites-enabled/default` and `/etc/freeradius/3.0/sites-enabled/inner-tunnel` to uncomment `sql` references under `authorize`, `accounting`, and `session` blocks:
```text
authorize {
    ...
    sql
    ...
}
accounting {
    ...
    sql
    ...
}
```

### 4.3. Declare MikroTik Router as a NAS Client
Open `/etc/freeradius/3.0/clients.conf` and append the configuration of your MikroTik router (Network Access Server - NAS):
```text
client mikrotik-router {
    ipaddr = 192.168.88.1          # IP address of your MikroTik Router
    secret = mysecretkey           # Shared secret key between FreeRADIUS and MikroTik
    nas_type = other
}
```

Restart FreeRADIUS to apply the changes:
```bash
sudo systemctl restart freeradius
```

---

## 5. Step 4: MikroTik RouterOS Configuration

To route client authentication through FreeRADIUS and manage users via direct API, apply the following settings on your MikroTik router.

### 5.1. Enable API Service (For Web Panel Admin Direct Control)
Open the MikroTik terminal (Winbox New Terminal) and run:
```routeros
/ip service enable api
# Default port is 8728
```
Create an administrator API account for PHPMixBill:
```routeros
/user add name=billing_api password=myapipassword group=write
```

### 5.2. Configure RADIUS AAA Client on MikroTik
Configure MikroTik to delegate authentication to the FreeRADIUS server:
```routeros
/radius add service=hotspot,ppp address=192.168.1.100 secret=mysecretkey
# Replace 192.168.1.100 with the IP address of your FreeRADIUS server
# Make sure the secret matches the key in clients.conf
```

### 5.3. Enable RADIUS on Hotspot & PPPoE Profiles
* **Hotspot**: Go to `/ip hotspot profile` and check the **Use RADIUS** box under the login tab for your server profile.
* **PPPoE**: Go to `/ppp AAA` and check **Use RADIUS**.

---

## 6. Step 5: PHPMixBill Configuration

Update the system variables to match your local network address and credentials.

### 6.1. Update config.php
Edit `system/config.php` on your local PC:
```php
<?php
    $db_host      = 'localhost';
    $db_user      = 'root';
    $db_password  = '8080';      // Set this to your local MySQL/MariaDB password
    $db_name      = 'nalrd';
    define('APP_URL', 'http://localhost/nalrd'); // Set base URL pointing to your localhost
    $_app_stage = 'Live';
```

### 6.2. Add Cron Job for Expired Accounts Throttling
Add a cron job on your server to execute the background scheduler file `system/cron.php` every minute:
```bash
# Open crontab config
crontab -e

# Add the following line:
* * * * * php /var/www/html/nalrd/system/cron.php > /dev/null 2>&1
```

---

## 7. Troubleshooting Connections

* **Radius Debug Mode**: If authentication fails, stop FreeRADIUS (`sudo systemctl stop freeradius`) and run it in debug mode (`sudo freeradius -X`) to monitor real-time packet queries.
* **API Connection Check**: Test connecting to MikroTik from your local PC using `telnet <router-ip> 8728` to ensure firewall/routing configurations aren't blocking API requests.
