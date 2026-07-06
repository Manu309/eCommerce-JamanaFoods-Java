# Quick Reference: Check Prerequisites

## Your Current Status ✅

```
╔═══════════════════════════════════════════════════════════════╗
║               SYSTEM REQUIREMENTS CHECK                        ║
╚═══════════════════════════════════════════════════════════════╝

REQUIRED COMPONENTS:
┌─────────────────────────────────────────────────────────────┐
│ Java 17+              │ ✅ READY (17.0.9)                    │
├─────────────────────────────────────────────────────────────┤
│ Node.js 18+           │ ✅ READY (20.12.0)                   │
├─────────────────────────────────────────────────────────────┤
│ npm                   │ ✅ READY (10.5.0)                    │
├─────────────────────────────────────────────────────────────┤
│ Maven 3.6+            │ ✅ READY (3.8.6)                     │
├─────────────────────────────────────────────────────────────┤
│ Angular CLI           │ ❌ MISSING - Install with:           │
│                       │    npm install -g @angular/cli       │
├─────────────────────────────────────────────────────────────┤
│ MySQL 8.0+            │ ❌ MISSING - Install from:           │
│                       │    https://dev.mysql.com/downloads   │
│                       │    OR use Docker                      │
└─────────────────────────────────────────────────────────────┘

OPTIONAL COMPONENTS:
┌─────────────────────────────────────────────────────────────┐
│ Docker                │ ⚠️  NOT INSTALLED (Optional)         │
├─────────────────────────────────────────────────────────────┤
│ Docker Compose        │ ⚠️  NOT INSTALLED (Optional)         │
└─────────────────────────────────────────────────────────────┘
```

---

## Installation Commands (Copy & Paste)

### 1️⃣ Install Angular CLI (2 minutes)

```powershell
# Copy this and paste in PowerShell:
npm install -g @angular/cli

# Verify:
ng version
```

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
```

---

### 2️⃣ Install MySQL (Choose One Option)

#### Option A: Using Docker (Fastest - 2 minutes)

```powershell
# If Docker is installed, run this:
docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0

# Verify MySQL is running:
docker ps

# Connect to MySQL:
mysql -h localhost -u root -p
# Password: password
```

#### Option B: Direct Installation (10 minutes)

1. Download: https://dev.mysql.com/downloads/mysql/
2. Run installer (Choose Community Server 8.0.x)
3. Choose port: 3306
4. Choose user: root
5. Choose password: password (or your choice)
6. Complete installation

```powershell
# Verify:
mysql --version

# Connect to test:
mysql -u root -p
# Type: exit (to exit)
```

---

## Verification Commands (Run These to Test)

### Test Java
```powershell
java -version
# Expected: java version "17.0.x" ...
```

### Test Node.js
```powershell
node --version
# Expected: v20.12.0 or higher
```

### Test npm
```powershell
npm --version
# Expected: 10.5.0 or higher
```

### Test Angular CLI
```powershell
ng version
# Expected: Angular CLI information displayed
```

### Test Maven
```powershell
mvn --version
# Expected: Apache Maven 3.8.6 ...
```

### Test MySQL
```powershell
mysql --version
# Expected: mysql  Ver 8.0.x for Windows...

# Or test connection:
mysql -u root -p
# Type your password and exit with "exit"
```

---

## Automated Check (All at Once)

### PowerShell Script - Copy & Run

Create a file called `check-prerequisites.ps1` with this content:

```powershell
Write-Host "╔════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║         PREREQUISITES CHECK                        ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$requirements = @(
    @{ Name = "Java 17+"; Command = "java -version"; Version = "17" },
    @{ Name = "Node.js 18+"; Command = "node --version"; Version = "18" },
    @{ Name = "npm"; Command = "npm --version"; Version = "latest" },
    @{ Name = "Angular CLI"; Command = "ng version"; Version = "latest" },
    @{ Name = "Maven 3.6+"; Command = "mvn --version"; Version = "3.6" },
    @{ Name = "MySQL 8.0+"; Command = "mysql --version"; Version = "8.0" }
)

foreach ($req in $requirements) {
    try {
        $output = & ([scriptblock]::Create($req.Command)) 2>&1
        Write-Host "✅ $($req.Name)" -ForegroundColor Green
        Write-Host "   $($output[0])" -ForegroundColor Gray
    } catch {
        Write-Host "❌ $($req.Name) - NOT INSTALLED" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║              CHECK COMPLETE                        ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════╝" -ForegroundColor Cyan
```

Then run it:
```powershell
# Run the script:
.\check-prerequisites.ps1
```

---

## Batch Script - Windows Only

Create a file called `check-prerequisites.bat` with this content:

```batch
@echo off
echo.
echo ════════════════════════════════════════════════════
echo              PREREQUISITES CHECK
echo ════════════════════════════════════════════════════
echo.

echo Checking Java...
java -version >nul 2>&1 && echo [✓] Java is installed || echo [X] Java NOT installed

echo Checking Node.js...
node --version >nul 2>&1 && echo [✓] Node.js is installed || echo [X] Node.js NOT installed

echo Checking npm...
npm --version >nul 2>&1 && echo [✓] npm is installed || echo [X] npm NOT installed

echo Checking Angular CLI...
ng version >nul 2>&1 && echo [✓] Angular CLI is installed || echo [X] Angular CLI NOT installed

echo Checking Maven...
mvn --version >nul 2>&1 && echo [✓] Maven is installed || echo [!] Maven is optional

echo Checking MySQL...
mysql --version >nul 2>&1 && echo [✓] MySQL is installed || echo [X] MySQL NOT installed

echo Checking Docker...
docker --version >nul 2>&1 && echo [✓] Docker is installed || echo [!] Docker is optional

echo.
pause
```

Then run it:
```powershell
# In PowerShell:
.\check-prerequisites.bat
```

---

## Step-by-Step Installation Plan

### Step 1: Verify Current Setup (5 minutes)
```powershell
# Copy and run in PowerShell:
java -version
node --version
npm --version
mvn --version
```

### Step 2: Install Angular CLI (2 minutes)
```powershell
npm install -g @angular/cli
ng version
```

### Step 3: Install MySQL (Choose A or B)

**3A: Docker Method (2 minutes) - RECOMMENDED**
```powershell
docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
```

**3B: Direct Installation (10 minutes)**
- Download from: https://dev.mysql.com/downloads/mysql/
- Run installer
- Port: 3306
- User: root
- Password: password

### Step 4: Verify Everything (5 minutes)
```powershell
java -version          # Should show 17.x
node --version         # Should show 20.x
npm --version          # Should show 10.x
ng version            # Should show Angular CLI
mvn --version         # Should show 3.8.x
mysql --version       # Should show 8.0.x
```

### Step 5: You're Ready! (0 minutes)
```powershell
cd eCommerce-JamanasFood
# Follow QUICKSTART.md
```

---

## Total Installation Time

| Component | Time | Status |
|-----------|------|--------|
| Angular CLI | 2 min | Quick |
| MySQL (Docker) | 2 min | Super Fast |
| MySQL (Direct) | 10 min | Moderate |
| Verification | 5 min | Automatic |
| **TOTAL** | **9-17 min** | Ready! |

---

## Troubleshooting

### Angular CLI not found after install
```powershell
# Close and reopen PowerShell, then:
ng version

# If still not working:
npm uninstall -g @angular/cli
npm install -g @angular/cli
```

### MySQL connection refused
```powershell
# If using Docker:
docker start mysql-jamanas

# If installed locally:
net start MySQL80
# Or use Services app to start MySQL80 service
```

### Port 3306 already in use
```powershell
# Check what's using port 3306:
netstat -ano | findstr :3306

# Kill the process (if needed):
taskkill /PID <PID> /F

# Or use Docker with different port:
docker run -d --name mysql-jamanas -p 3307:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
```

### ng command not found
```powershell
# Make sure npm is in PATH
npm --version

# Reinstall Angular CLI
npm install -g @angular/cli

# Verify installation
ng version
```

---

## After Installation - Run Application

Once all prerequisites are installed:

```powershell
# Navigate to project
cd eCommerce-JamanasFood

# Option 1: Fastest (using Docker Compose)
docker-compose up -d

# Option 2: Follow manual steps in QUICKSTART.md

# Access at:
# http://localhost:4200  (Angular Frontend)
# http://localhost:8080  (API Gateway)
# http://localhost:8761  (Eureka Dashboard)
```

---

## Quick Links

| Tool | Download | Verify |
|------|----------|--------|
| Java 17 | https://oracle.com/java/technologies/downloads/ | `java -version` |
| Node.js | https://nodejs.org/ | `node --version` |
| MySQL | https://dev.mysql.com/downloads/mysql/ | `mysql --version` |
| Maven | https://maven.apache.org/download.cgi | `mvn --version` |
| Docker | https://docker.com/products/docker-desktop | `docker --version` |
| Angular CLI | `npm install -g @angular/cli` | `ng version` |

---

**Your system is 80% ready - Just 2 more installs! 🎉**
