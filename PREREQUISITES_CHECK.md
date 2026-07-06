# Prerequisites Verification Guide

## Your Current System Status

### ✅ Already Installed & Ready
- **Java 17** ✅ (version 17.0.9 - Perfect!)
- **Node.js 20.12.0** ✅ (Required: 18+ - Great!)
- **npm 10.5.0** ✅ (Included with Node.js)
- **Maven 3.8.6** ✅ (Optional but installed - Great for building!)

### ❌ Need to Install
- **Angular CLI** ❌ (Need to install)
- **MySQL 8.0+** ❌ (Need to install or use Docker)

### ⚠️ Optional (Not Required)
- **Docker** ⚠️ (Optional - for containerized deployment)

---

## Installation Instructions for Missing Requirements

### 1. Install Angular CLI

Since you already have Node.js and npm installed, installing Angular CLI is easy:

```bash
# Open PowerShell or Command Prompt and run:
npm install -g @angular/cli

# Verify installation
ng version
```

**What it does:**
- Installs Angular CLI globally on your system
- Allows you to run Angular commands like `ng serve`, `ng build`, etc.
- Required for running the Angular frontend

**Expected Output:**
```
     _                      _                 ____ _     ___
    / \   _ __   __ _ _   _| | __ _ _ __     / ___| |   |_ _|
   / △ \  | '_ \ / _` | | | | |/ _` | '__|   | |   | |    | |
  / ___ \ | | | | (_| | |_| | | (_| | |      | |___| |___ | |
 /_/   \_\|_| |_|\__, |\__,_|_|\__,_|_|       \____|_____|___|
                  |___/

Angular CLI: 17.x.x
Node: 20.12.0
Package Manager: npm 10.5.0
OS: win32 x64
```

**Time Required:** ~2 minutes

---

### 2. Install MySQL 8.0+

You have two options:

#### Option A: Download & Install MySQL (Recommended for Learning)

1. **Download:**
   - Go to: https://dev.mysql.com/downloads/mysql/
   - Download MySQL Community Server 8.0.x

2. **Install:**
   - Run the installer
   - Choose "Server" and "MySQL Workbench" (optional GUI tool)
   - Port: 3306 (default)
   - Username: root
   - Password: password (or your choice)

3. **Verify Installation:**
   ```powershell
   mysql --version
   
   # Should output: mysql  Ver 8.0.x for Windows...
   ```

4. **Start MySQL Service:**
   - Windows: Services > MySQL80 > Start
   - Or run: `net start MySQL80`

5. **Test Connection:**
   ```powershell
   mysql -u root -p
   # Enter password when prompted
   # You should see: mysql>
   # Type: exit (to exit)
   ```

**Time Required:** ~5-10 minutes

#### Option B: Use Docker (Faster & Cleaner)

If you have Docker installed or want to install it:

```bash
# Run MySQL in Docker
docker run -d \
  --name mysql-jamanas \
  -p 3306:3306 \
  -e MYSQL_ROOT_PASSWORD=password \
  mysql:8.0

# Verify it's running
docker ps

# Connect to MySQL
mysql -h localhost -u root -p
# Password: password
```

**Time Required:** ~2 minutes (if Docker already installed)

---

## Individual Prerequisite Checks

### Check Java Installation

```powershell
# Check if Java is installed
java -version

# Expected output:
# java version "17.0.x" ...
```

**Requirement:** Version 17 or higher
**Your Status:** ✅ Java 17.0.9 (Perfect!)

**If not installed:**
1. Download from: https://www.oracle.com/java/technologies/downloads/
2. Download JDK 17 (or latest LTS)
3. Run installer with default settings
4. Verify: `java -version`

---

### Check Node.js Installation

```powershell
# Check if Node.js is installed
node --version

# Check npm version
npm --version

# Expected output:
# v20.12.0
# 10.5.0
```

**Requirement:** Node.js 18+ and npm (comes with Node.js)
**Your Status:** ✅ Node.js v20.12.0 (Great!)

**If not installed:**
1. Download from: https://nodejs.org/
2. Choose "LTS" (Long Term Support) version
3. Run installer with default settings
4. Verify: `node --version` and `npm --version`

---

### Check Angular CLI Installation

```powershell
# Check if Angular CLI is installed
ng version

# Or try running a command
ng help
```

**Requirement:** Angular CLI (latest stable)
**Your Status:** ❌ Not installed yet

**To install:**
```powershell
npm install -g @angular/cli

# Verify installation
ng version
```

---

### Check MySQL Installation

```powershell
# Check if MySQL is installed
mysql --version

# Expected output:
# mysql  Ver 8.0.x for Windows on x86_64...
```

**Requirement:** MySQL 8.0 or higher
**Your Status:** ❌ Not installed (or not in PATH)

**To install:**

**Option 1: Direct Installation**
1. Download: https://dev.mysql.com/downloads/mysql/
2. Run installer
3. Follow setup wizard
4. Default port: 3306
5. Verify: `mysql --version`

**Option 2: Docker Installation**
```powershell
docker run -d -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
```

---

### Check Maven Installation

```powershell
# Check if Maven is installed
mvn --version

# Expected output:
# Apache Maven 3.8.x...
# Java version: 17.0.x...
```

**Requirement:** Maven 3.6+ (recommended)
**Your Status:** ✅ Maven 3.8.6 (Excellent!)

**If not installed (optional):**
1. Download from: https://maven.apache.org/download.cgi
2. Extract to a folder (e.g., C:\Maven)
3. Add to PATH environment variable
4. Verify: `mvn --version`

---

### Check Docker Installation (Optional)

```powershell
# Check if Docker is installed
docker --version

# Check if Docker Compose is installed
docker-compose --version
```

**Requirement:** Optional (for containerized deployment)
**Your Status:** ⚠️ Not installed

**To install (optional):**
1. Download: https://www.docker.com/products/docker-desktop
2. Run installer
3. Follow setup wizard
4. Restart your computer
5. Verify: `docker --version`

---

## Quick Verification Script

Run this in PowerShell to check all prerequisites at once:

```powershell
Write-Host "Checking Prerequisites..." -ForegroundColor Cyan
Write-Host ""

# Java
$java = java -version 2>&1 | Select-Object -First 1
Write-Host "Java: $(if ($java) { '✅ ' + $java } else { '❌ Not installed' })"

# Node.js
$node = node --version 2>&1
Write-Host "Node.js: $(if ($node) { '✅ ' + $node } else { '❌ Not installed' })"

# npm
$npm = npm --version 2>&1
Write-Host "npm: $(if ($npm) { '✅ ' + $npm } else { '❌ Not installed' })"

# Angular CLI
$ng = ng version 2>&1 | Select-Object -First 1
Write-Host "Angular CLI: $(if ($ng -match 'Angular') { '✅ Installed' } else { '❌ Not installed' })"

# Maven
$mvn = mvn --version 2>&1 | Select-Object -First 1
Write-Host "Maven: $(if ($mvn -match 'Apache Maven') { '✅ Installed' } else { '⚠️ Not installed (optional)' })"

# MySQL
$mysql = mysql --version 2>&1
Write-Host "MySQL: $(if ($mysql -match '8.0') { '✅ ' + $mysql } else { '❌ Not installed' })"

# Docker
$docker = docker --version 2>&1
Write-Host "Docker: $(if ($docker) { '✅ ' + $docker } else { '⚠️ Not installed (optional)' })"
```

---

## Installation Summary

### Must Install (Required)
| Tool | Status | Action |
|------|--------|--------|
| Java 17+ | ✅ Ready | None needed |
| Node.js 18+ | ✅ Ready | None needed |
| npm | ✅ Ready | None needed |
| Maven 3.6+ | ✅ Ready | None needed |
| Angular CLI | ❌ Missing | Run: `npm install -g @angular/cli` |
| MySQL 8.0+ | ❌ Missing | See installation instructions below |

### Timeline to Ready

1. **Install Angular CLI** - 2 minutes
   ```bash
   npm install -g @angular/cli
   ```

2. **Install MySQL** - 5-10 minutes
   - Option A: Download installer
   - Option B: Use Docker (2 minutes if Docker available)

3. **Total Time:** 10-15 minutes

---

## Troubleshooting Common Issues

### Angular CLI not found after installation

**Solution:**
```powershell
# Restart PowerShell/CMD and try again
# If still not working, reinstall:
npm uninstall -g @angular/cli
npm install -g @angular/cli

# Verify
ng version
```

### MySQL connection refused

**Solution:**
```powershell
# Check if MySQL service is running (Windows)
Get-Service MySQL80

# Start the service if stopped
Start-Service MySQL80

# Or use Docker instead
docker run -d -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
```

### "mysql command not found"

**Solution:**
- MySQL is installed but not in PATH
- Either:
  1. Add MySQL bin folder to PATH environment variable
  2. Use full path: `C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql`
  3. Use Docker instead

### Java version mismatch

**Solution:**
```powershell
# Verify Java version
java -version

# Should be 17 or higher
# If not, download and install Java 17 LTS
```

---

## Next Steps After Prerequisites are Installed

1. **Install Angular CLI**
   ```bash
   npm install -g @angular/cli
   ```

2. **Install MySQL**
   - Option A: Direct installation
   - Option B: Docker

3. **Navigate to project**
   ```bash
   cd eCommerce-JamanasFood
   ```

4. **Follow QUICKSTART.md**
   - Either use Docker Compose (easiest)
   - Or manual startup of services

5. **Access the application**
   - Frontend: http://localhost:4200
   - API Gateway: http://localhost:8080
   - Eureka: http://localhost:8761

---

## System Requirements Summary

| Component | Version | Status | Action |
|-----------|---------|--------|--------|
| Java | 17+ | ✅ 17.0.9 | Ready |
| Node.js | 18+ | ✅ 20.12.0 | Ready |
| npm | Latest | ✅ 10.5.0 | Ready |
| Maven | 3.6+ | ✅ 3.8.6 | Ready |
| Angular CLI | Latest | ❌ Missing | Install now |
| MySQL | 8.0+ | ❌ Missing | Install now |
| Docker | Latest | ⚠️ Optional | Install if needed |

---

## Download Links

- **Java 17 LTS**: https://www.oracle.com/java/technologies/downloads/
- **Node.js**: https://nodejs.org/
- **MySQL**: https://dev.mysql.com/downloads/mysql/
- **Maven**: https://maven.apache.org/download.cgi
- **Angular CLI**: `npm install -g @angular/cli`
- **Docker**: https://www.docker.com/products/docker-desktop

---

## Questions?

If you encounter any issues:
1. Check the Troubleshooting section above
2. Verify PATH environment variables are set correctly
3. Restart your terminal after installations
4. Use Docker for faster, cleaner setup

---

**Last Updated**: 2024
**Your System**: Windows 11
