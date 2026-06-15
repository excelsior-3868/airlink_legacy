# PHPMixBill System Architecture & Integration Documentation

This document provides a detailed breakdown of the system architecture, application flow, database schema connectivity, and Radius AAA integration for **PHPMixBill** (a billing and billing management application for MikroTik routers).

---

## 1. System Flow & Request Lifecycle

PHPMixBill is built as a lightweight MVC-like PHP web application that leverages a single-point-of-entry architecture, a dynamic routing engine, and a file-based template engine.

### 1.1. Directory Structure Overview
* **`index.php`**: The main entrypoint file.
* **`system/boot.php`**: The bootstrap engine that configures session, variables, database client, template engine, and handles routing.
* **`system/config.php`**: Stores credentials for database connection and application configurations.
* **`system/controllers/`**: Contains execution files representing application endpoints (e.g., `hotspot.php`, `customers.php`, `prepaid.php`).
* **`system/autoload/`**: Contains helper classes (e.g., `App.php`, `Router.php`, `Validator.php`, `Paginator.php`) dynamically loaded via the PHP autoloader.
* **`ui/theme/`**: Holds front-end HTML/Smarty templates.
* **`system/vendors/`**: Contains third-party dependencies such as the Smarty template engine, PEAR2 RouterOS API library, and mPDF.

### 1.2. Execution Path
A standard HTTP request follows this sequence:

```mermaid
graph TD
    A[Client Request] --> B[index.php]
    B --> C[system/boot.php]
    C --> D[Initialize Session & Load config.php]
    D --> E[Initialize Database ORM]
    E --> F[Load App Config from tbl_appconfig]
    F --> G[Initialize Smarty & Load Language File]
    G --> H[Register Autoloader spl_autoload_register]
    H --> I[Execute Router / Dynamic URL Parsing]
    I --> J{Does Handler file exist in controllers/?}
    J -- Yes --> K[Include system/controllers/{handler}.php]
    J -- No --> L[Output execution error and exit]
    K --> M[Process controller logic & query Database]
    M --> N[Assign parameters & Render Smarty Template]
    N --> O[Send Response to client]
```

### 1.3. Routing and Controller Selection
Routing is managed in [system/boot.php](file:///var/www/html/nalrd/system/boot.php#L212-L224):
1. It reads the HTTP GET request parameter `_route` (e.g., `index.php?_route=hotspot/plans`).
2. The route is exploded by `/` (e.g., `['hotspot', 'plans']`).
3. The first item (`$routes['0']`) is resolved as the handler (controller file name).
4. If no route parameter is present, it defaults to the `default` controller.
5. It includes the target script: `system/controllers/{handler}.php`.

### 1.4. Security and Access Control
Controllers perform session-based verification gates to validate authorization level:
* **`_auth()`**: Validates if a standard user session (`$_SESSION['uid']`) is present. If not, redirects to login page.
* **`_admin()`**: Validates if an administrator session (`$_SESSION['aid']`) is present. If not, redirects to admin login page.
* Type-based checks within controllers check `user_type` levels (e.g., `Admin`, `Sales`, `PPPOE`, `POS`, `Regular`).

### 1.5. Background Task Automation (Cron Job)
The background engine resides in [system/cron.php](file:///var/www/html/nalrd/system/cron.php):
* Configures database connectivity independently.
* Reads active plan vouchers from `tbl_user_recharges` where `status = 'on'`.
* Compares current date/time to the expiration date.
* If a package is expired:
  * **Hotspot Users**: Disables the user, sets `limit-uptime` to `00:00:05`, and tears down active sessions via RouterOS API.
  * **PPPoE Secrets**: Disables the secret profile and deletes the active PPP tunnel session.
  * Updates the recharge status in `tbl_user_recharges` to `off`.

---

## 2. Database Connectivity & Schema

The application uses **MySQL/MariaDB** as its backend. All database queries are executed using standard PHP PDO wrapped inside the **Idiorm ORM** (defined in [system/orm.php](file:///var/www/html/nalrd/system/orm.php)).

### 2.1. Initialization & Configuration
Credentials defined in `system/config.php` are parsed on startup in [system/boot.php](file:///var/www/html/nalrd/system/boot.php#L56-L61):
```php
ORM::configure("mysql:host=$db_host;dbname=$db_name");
ORM::configure('username', $db_user);
ORM::configure('password', $db_password);
ORM::configure('driver_options', array(PDO::MYSQL_ATTR_INIT_COMMAND => 'SET NAMES utf8'));
```

### 2.2. Core Database Schema Tables
The database maintains the operational state of users, vouchers, transactions, and routers:

| Table Name | Description | Key Fields |
| :--- | :--- | :--- |
| **`tbl_appconfig`** | System settings (Theme, Currency, CoName, Timezone) | `setting`, `value` |
| **`tbl_customers`** | Customer registry (Username, Plaintext password, Plan Profile) | `username`, `password`, `fullname`, `profile` |
| **`tbl_plans`** | Service profiles (Hotspot/PPPoE, Bandwidth limits, Expiration rules) | `name_plan`, `price`, `type`, `limit_type`, `validity` |
| **`tbl_bandwidth`** | Download/Upload speed rate limits | `name_bw`, `rate_down`, `rate_up` |
| **`tbl_routers`** | RouterOS server API details (IP, login credentials) | `ip_address`, `username`, `password` |
| **`tbl_voucher`** | Voucher codes generated by administrators or distributors | `code`, `id_plan`, `routers`, `status` |
| **`tbl_user_recharges`** | Tracks currently active packages/plans recharge state | `customer_id`, `expiration`, `time`, `status` |
| **`tbl_transactions`** | Invoice transactions audit trail | `invoice`, `price`, `recharged_on`, `method` |
| **`wallet`** | Ledger system tracking distributor/POS wallet balances | `username`, `credit_balance`, `available_balance` |
| **`tbl_logs`** | System logs | `date`, `type`, `description`, `ip` |

---

## 3. Radius AAA Connection & Integration

Instead of connecting directly to Radius servers via network packets, **PHPMixBill integrates with FreeRADIUS using a Shared Database Model.**

```
+------------------+                   +--------------------+
|   PHPMixBill     |                   |    FreeRADIUS      |
|  (Web Interface) |                   |   (AAA Server)     |
+--------+---------+                   +---------+----------+
         |                                       |
         | Writes Config &                       | Queries Credentials
         | User Accounts                         | & Logs Sessions
         |                                       |
         +----------------> +-----------------+ <+
                            |  MySQL/MariaDB  |
                            |  Shared DB      |
                            +-----------------+
                                     ^
                                     | Authenticates / Accounts
                                     v
                           +------------------+
                           | MikroTik Router  |
                           |   (NAS Client)   |
                           +------------------+
```

### 3.1. How the Connection Works
1. **Shared Database**: FreeRADIUS is configured with the standard `sql` module enabled, pointing to the same MySQL/MariaDB database configuration as PHPMixBill.
2. **Web Control Plane**: PHPMixBill acts as the configuration management portal. When an administrator creates a plan, generates vouchers, or recharges a customer, the application writes the authentication parameters and usage parameters straight to FreeRADIUS tables (`radcheck`, `radreply`, `radusergroup`).
3. **AAA Data Plane**: When a client connects to the network, the MikroTik Router (acting as the Network Access Server - NAS) sends an `Access-Request` packet to FreeRADIUS. FreeRADIUS performs queries directly against the database to fetch the credentials and reply attributes.
4. **Session Log**: When a client starts/stops their connection, the router sends accounting packets to FreeRADIUS, which writes session start times, session duration, and data usage bytes straight into the `radacct` table.

### 3.2. FreeRADIUS Tables Populated by PHPMixBill

#### A. Table `radcheck` (Authentication Check Attributes)
PHPMixBill inserts user validation rules into `radcheck` to authenticate customers:
* **`Cleartext-Password`**: Stores the raw client password for verification.
* **`User-Profile`**: Maps the user to their package profile.
* **`Expire-After`**: Stores the time limit in seconds allowed for the session validity (e.g., `$validity * 24 * 60 * 60`).
* **`Total-Volume-Limit`**: The limit of total data allowed (upload + download) in bytes.
* **`Daily-Quota-Limit`**: Daily data quota allocation in bytes.

#### B. Table `radreply` (Authorization Reply Attributes)
PHPMixBill writes performance limits to `radreply` to enforce policies:
* **`Mikrotik-Rate-Limit`**: Enforces speed throttling directly on the router dynamic queue (e.g., `rate_up` + "M/" + `rate_down` + "M" -> `2M/4M`).

#### C. Table `radusergroup`
Maps usernames to their corresponding bandwidth profile group (e.g., mapping a customer to the bandwidth group `name_bw`).

### 3.3. Radius Accounting & Session Reporting (`radacct`)
PHPMixBill dynamically queries the `radacct` database table to generate reports and track real-time resource usage:
* **Data Volume Calculation**: Sums traffic using SQL aggregations:
  * Download: `SUM(radacct.acctinputoctets)`
  * Upload: `SUM(radacct.acctoutputoctets)`
* **Active Connections & MAC Throttling**: Reads active/past sessions (`acctstarttime`, `callingstationid` representing client MAC address).
* **MAC Binding Lock**: Enforces IP/MAC address binding by updating the database:
  ```sql
  UPDATE radacct SET callingstationid = '$new_mac' WHERE username = '$username';
  ```

---

## 4. Alternative Direct MikroTik RouterOS API Client

If the router is configured to run without Radius (direct RouterOS database mode) or in hybrid sync mode, PHPMixBill connects directly to the MikroTik RouterOS command shell.

### 4.1. Network Socket Connection
* **Library**: The system employs the RouterOS API class ([system/controllers/class.mikrotik.php](file:///var/www/html/nalrd/system/controllers/class.mikrotik.php)) and/or the PEAR2 RouterOS autoload utility.
* **Protocol & Port**: Opens a direct raw TCP socket stream connection to the router's API port (default **`8728`**, or **`8729`** for SSL-encrypted connections) using PHP's `stream_socket_client`.
* **Execution**: Command lines are serialized into RouterOS command packets and transmitted synchronously.

### 4.2. Executed Operations
* **Hotspot User Registration**: Adds profiles and accounts directly to the router's volatile storage:
  ```
  /ip/hotspot/user/add
    -> name = {username}
    -> profile = {name_plan}
    -> password = {password}
    -> limit-uptime = {timelimit} (For limited plans)
    -> limit-bytes-total = {datalimit} (For data volume caps)
  ```
* **Hotspot Active Sessions Management**: Deletes existing dynamic client records or removes active users to trigger immediate authentication renewal:
  ```
  /ip/hotspot/active/remove
    -> numbers = {session_id}
  ```
* **PPPoE Secrets Management**:
  ```
  /ppp/secret/add
    -> name = {username}
    -> service = pppoe
    -> profile = {name_plan}
    -> password = {password}
  ```
* **User Expired Cleanup**:
  ```
  /ppp/secret/disable
  /ppp/active/remove
  ```
