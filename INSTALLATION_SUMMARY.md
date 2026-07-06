# Prerequisites Installation Summary

## Your Current Status

```
✅ READY FOR USE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Java 17.0.9          ✅ READY
Node.js 20.12.0      ✅ READY  
npm 10.5.0           ✅ READY
Maven 3.8.6          ✅ READY

⚠️  NEEDS INSTALLATION
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Angular CLI          ❌ 2-minute installation
MySQL 8.0+           ❌ 2-minute (Docker) or 10-minute (direct)

🎯 TOTAL TIME: 15 minutes until ready!
```

---

## Quick Start (15 minutes)

### Step 1: Install Angular CLI (2 min)

```powershell
npm install -g @angular/cli
```

### Step 2: Install MySQL (Choose One)

**Option A: Docker Method (2 min) - RECOMMENDED**
```powershell
docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
```

**Option B: Download Method (10 min)**
- Visit: https://dev.mysql.com/downloads/mysql/
- Download MySQL 8.0
- Run installer with defaults

### Step 3: Verify All Components (5 min)

```powershell
java -version      # Should show 17.0.9
node --version     # Should show 20.12.0
npm --version      # Should show 10.5.0
ng version         # Should show Angular CLI
mvn --version      # Should show 3.8.6
mysql --version    # Should show 8.0.x
```

### Step 4: Run Your Application!

```powershell
cd eCommerce-JamanasFood
docker-compose up -d
# Access at http://localhost:4200
```

---

## Helper Scripts Available

### 1. Check Prerequisites Script
```powershell
# Navigate to project folder
cd eCommerce-JamanasFood

# Run this to see what's installed:
.\install-prerequisites.ps1 -CheckOnly
```

### 2. Install Angular CLI
```powershell
.\install-prerequisites.ps1 -InstallAngularCLI
```

### 3. Install MySQL (Docker)
```powershell
.\install-prerequisites.ps1 -InstallMySQLDocker
```

### 4. Install Everything Missing
```powershell
.\install-prerequisites.ps1 -InstallAll
```

---

## Documentation Files Created

| File | Purpose | Read When |
|------|---------|-----------|
| **PREREQUISITES_CHECK.md** | Detailed prereq info | Need detailed installation guide |
| **QUICK_REFERENCE.md** | Quick copy-paste commands | Want quick reference |
| **install-prerequisites.ps1** | Automated installer | Want to automate installation |
| **install-prerequisites.bat** | Batch file checker | Using Command Prompt |
| **QUICKSTART.md** | Run the application | Ready to start the app |
| **README.md** | Full documentation | Need comprehensive guide |

---

## Individual Prerequisites

### Java 17+
```powershell
# Check
java -version

# Your Status: ✅ READY (17.0.9)
# Action: None needed
```

### Node.js 18+
```powershell
# Check
node --version

# Your Status: ✅ READY (20.12.0)
# Action: None needed
```

### npm (comes with Node.js)
```powershell
# Check
npm --version

# Your Status: ✅ READY (10.5.0)
# Action: None needed
```

### Maven 3.6+ (Build tool)
```powershell
# Check
mvn --version

# Your Status: ✅ READY (3.8.6)
# Action: None needed
```

### Angular CLI ⭐ INSTALL THIS
```powershell
# Check
ng version

# Your Status: ❌ NOT INSTALLED
# Install: npm install -g @angular/cli
# Verify: ng version
```

### MySQL 8.0+ ⭐ INSTALL THIS
```powershell
# Check
mysql --version

# Your Status: ❌ NOT INSTALLED
# Option A: docker run -d -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
# Option B: Download from https://dev.mysql.com/downloads/mysql/
# Verify: mysql --version
```

### Docker (Optional)
```powershell
# Check
docker --version

# Your Status: ⚠️ NOT INSTALLED (Optional)
# Download: https://www.docker.com/products/docker-desktop
# Note: Only needed for easy deployment
```

---

## Immediate Action Items

### ✅ You have these ready:
- Java 17
- Node.js 20
- npm 10
- Maven 3.8

### 🔴 Install these (15 minutes):

#### 1. Angular CLI (2 minutes)
```powershell
npm install -g @angular/cli
# Then verify:
ng version
```

#### 2. MySQL (2-10 minutes)

**FASTEST: Use Docker (2 min)**
```powershell
docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
```

**OR: Download & Install (10 min)**
- Visit: https://dev.mysql.com/downloads/mysql/
- Choose Community Server 8.0
- Run installer
- Port: 3306
- User: root
- Password: password

---

## Commands Cheat Sheet

### Checking Installation
```powershell
# Check everything at once
java -version & node --version & npm --version & mvn --version & ng version & mysql --version

# Check individually
java -version         # Java
node --version        # Node.js
npm --version         # npm
mvn --version         # Maven
ng version           # Angular CLI
mysql --version      # MySQL
docker --version     # Docker
```

### Installing Missing Components
```powershell
# Angular CLI
npm install -g @angular/cli

# MySQL (Docker - if Docker installed)
docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0

# MySQL (Direct - if Docker not available)
# Download from https://dev.mysql.com/downloads/mysql/ and run installer
```

### Verify Installation After Installing
```powershell
# After installing Angular CLI
ng version

# After installing MySQL (Docker)
docker ps          # Should show mysql-jamanas running
mysql -u root -p   # Should connect (password: password)

# After installing MySQL (Direct)
mysql --version    # Should show version
mysql -u root -p   # Should connect
```

---

## Troubleshooting

### Angular CLI not found after installing
```powershell
# Solution 1: Close and reopen PowerShell
# Then type: ng version

# Solution 2: Reinstall
npm uninstall -g @angular/cli
npm install -g @angular/cli
```

### MySQL won't start
```powershell
# If using Docker:
docker start mysql-jamanas

# If installed locally:
# Start MySQL80 service from Services app
# Or run: net start MySQL80
```

### Port 3306 in use
```powershell
# Docker with different port
docker run -d --name mysql-jamanas -p 3307:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0

# Then update database config to use port 3307
```

### PATH issues
```powershell
# Restart PowerShell/CMD after installations
# PATH is updated when you restart the terminal
```

---

## Next Steps After Installation

1. **Verify all components installed:**
   ```powershell
   .\install-prerequisites.ps1 -CheckOnly
   ```

2. **Read QUICKSTART.md:**
   - Fastest way to run the application
   - Just 3-5 more minutes

3. **Start the application:**
   ```powershell
   cd eCommerce-JamanasFood
   docker-compose up -d
   ```

4. **Access the application:**
   - Frontend: http://localhost:4200
   - API Gateway: http://localhost:8080
   - Eureka: http://localhost:8761

---

## Support

### Documentation Files
- **PREREQUISITES_CHECK.md** - Detailed guide for each prerequisite
- **QUICK_REFERENCE.md** - Quick copy-paste commands
- **QUICKSTART.md** - How to run the application
- **README.md** - Complete project documentation

### If You Get Stuck
1. Check the appropriate documentation file
2. Run the helper script: `.\install-prerequisites.ps1`
3. Verify using the commands in "Verification Commands" section above

---

## Summary Table

| Component | Required | Status | Time to Install | Install Command |
|-----------|----------|--------|-----------------|-----------------|
| Java 17+ | ✅ Yes | ✅ Ready | 0 min | N/A |
| Node.js 18+ | ✅ Yes | ✅ Ready | 0 min | N/A |
| npm | ✅ Yes | ✅ Ready | 0 min | N/A |
| Maven 3.6+ | ✅ Yes | ✅ Ready | 0 min | N/A |
| Angular CLI | ✅ Yes | ❌ Missing | 2 min | `npm install -g @angular/cli` |
| MySQL 8.0+ | ✅ Yes | ❌ Missing | 2-10 min | Docker or download |
| Docker | ⚠️ Optional | ❌ Missing | 5 min | https://docker.com |

**TOTAL TIME TO READY: 15 MINUTES** ⏱️

---

**You're almost there! Just 15 minutes and you'll be running the full application! 🚀**
