# ╔════════════════════════════════════════════════════════════╗
# ║   JAMANAS FOOD - PREREQUISITES INSTALLER SCRIPT            ║
# ╚════════════════════════════════════════════════════════════╝

param(
    [switch]$InstallAngularCLI,
    [switch]$InstallMySQLDocker,
    [switch]$CheckOnly,
    [switch]$InstallAll
)

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   JAMANAS FOOD - PREREQUISITES INSTALLER                   ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Function to check command
function Test-CommandExists {
    param($command)
    try {
        $null = & $command 2>&1
        return $true
    } catch {
        return $false
    }
}

# Check all prerequisites
Write-Host "CHECKING PREREQUISITES:" -ForegroundColor Yellow
Write-Host "─────────────────────────────────────────────────────────" -ForegroundColor Gray

# Java Check
Write-Host ""
Write-Host "1. Java 17+" -ForegroundColor Cyan
try {
    $javaVer = (java -version 2>&1)[0]
    Write-Host "   ✅ INSTALLED: $javaVer" -ForegroundColor Green
    $javaOK = $true
} catch {
    Write-Host "   ❌ NOT INSTALLED" -ForegroundColor Red
    Write-Host "   → Download: https://www.oracle.com/java/technologies/downloads/" -ForegroundColor Yellow
    $javaOK = $false
}

# Node.js Check
Write-Host ""
Write-Host "2. Node.js 18+" -ForegroundColor Cyan
try {
    $nodeVer = node --version
    Write-Host "   ✅ INSTALLED: $nodeVer" -ForegroundColor Green
    $nodeOK = $true
} catch {
    Write-Host "   ❌ NOT INSTALLED" -ForegroundColor Red
    Write-Host "   → Download: https://nodejs.org/" -ForegroundColor Yellow
    $nodeOK = $false
}

# npm Check
Write-Host ""
Write-Host "3. npm" -ForegroundColor Cyan
try {
    $npmVer = npm --version
    Write-Host "   ✅ INSTALLED: $npmVer" -ForegroundColor Green
    $npmOK = $true
} catch {
    Write-Host "   ❌ NOT INSTALLED" -ForegroundColor Red
    $npmOK = $false
}

# Angular CLI Check
Write-Host ""
Write-Host "4. Angular CLI" -ForegroundColor Cyan
try {
    $ngVer = ng version 2>&1 | Select-Object -First 1
    if ($ngVer -match "Angular") {
        Write-Host "   ✅ INSTALLED" -ForegroundColor Green
        $ngOK = $true
    } else {
        throw "Not installed"
    }
} catch {
    Write-Host "   ❌ NOT INSTALLED" -ForegroundColor Red
    Write-Host "   → Run: npm install -g @angular/cli" -ForegroundColor Yellow
    $ngOK = $false
}

# Maven Check
Write-Host ""
Write-Host "5. Maven 3.6+" -ForegroundColor Cyan
try {
    $mvnVer = (mvn --version 2>&1 | Select-Object -First 1)
    Write-Host "   ✅ INSTALLED: $mvnVer" -ForegroundColor Green
    $mvnOK = $true
} catch {
    Write-Host "   ⚠️  NOT INSTALLED (Optional)" -ForegroundColor Yellow
    Write-Host "   → Download: https://maven.apache.org/download.cgi" -ForegroundColor Yellow
    $mvnOK = $false
}

# MySQL Check
Write-Host ""
Write-Host "6. MySQL 8.0+" -ForegroundColor Cyan
try {
    $mysqlVer = mysql --version
    Write-Host "   ✅ INSTALLED: $mysqlVer" -ForegroundColor Green
    $mysqlOK = $true
} catch {
    Write-Host "   ❌ NOT INSTALLED" -ForegroundColor Red
    Write-Host "   → Option A: Download: https://dev.mysql.com/downloads/mysql/" -ForegroundColor Yellow
    Write-Host "   → Option B: Use Docker: docker run -d -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0" -ForegroundColor Yellow
    $mysqlOK = $false
}

# Docker Check
Write-Host ""
Write-Host "7. Docker (Optional)" -ForegroundColor Cyan
try {
    $dockerVer = docker --version
    Write-Host "   ✅ INSTALLED: $dockerVer" -ForegroundColor Green
    $dockerOK = $true
} catch {
    Write-Host "   ⚠️  NOT INSTALLED (Optional)" -ForegroundColor Yellow
    Write-Host "   → Download: https://www.docker.com/products/docker-desktop" -ForegroundColor Yellow
    $dockerOK = $false
}

# Summary
Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                    SUMMARY                                 ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan

Write-Host ""
Write-Host "REQUIRED:" -ForegroundColor Yellow
Write-Host "  $(if ($javaOK) { '✅' } else { '❌' }) Java 17+"
Write-Host "  $(if ($nodeOK) { '✅' } else { '❌' }) Node.js 18+"
Write-Host "  $(if ($npmOK) { '✅' } else { '❌' }) npm"
Write-Host "  $(if ($mvnOK) { '✅' } else { '❌' }) Maven 3.6+"
Write-Host "  $(if ($ngOK) { '✅' } else { '❌' }) Angular CLI"
Write-Host "  $(if ($mysqlOK) { '✅' } else { '❌' }) MySQL 8.0+"

Write-Host ""
Write-Host "OPTIONAL:" -ForegroundColor Yellow
Write-Host "  $(if ($dockerOK) { '✅' } else { '⚠️ ' }) Docker"

Write-Host ""

# Installation Menu
if ($CheckOnly -or ($javaOK -and $nodeOK -and $npmOK -and $mvnOK -and $ngOK -and $mysqlOK)) {
    Write-Host "✅ All required components are installed!" -ForegroundColor Green
} else {
    Write-Host "INSTALLING MISSING COMPONENTS:" -ForegroundColor Yellow
    Write-Host "─────────────────────────────────────────────────────────" -ForegroundColor Gray
    
    if (-not $ngOK -and ($InstallAngularCLI -or $InstallAll)) {
        Write-Host ""
        Write-Host "Installing Angular CLI..." -ForegroundColor Cyan
        npm install -g @angular/cli
        Write-Host "Angular CLI installation complete!" -ForegroundColor Green
    }
    
    if (-not $mysqlOK -and ($InstallMySQLDocker -or $InstallAll) -and $dockerOK) {
        Write-Host ""
        Write-Host "Installing MySQL via Docker..." -ForegroundColor Cyan
        docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
        Write-Host "MySQL is starting in Docker..." -ForegroundColor Green
        Write-Host "Waiting 30 seconds for MySQL to initialize..." -ForegroundColor Gray
        Start-Sleep -Seconds 30
        Write-Host "MySQL should now be ready on localhost:3306" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "═════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "NEXT STEPS:" -ForegroundColor Yellow
Write-Host "─────────────────────────────────────────────────────────" -ForegroundColor Gray
Write-Host "1. Read QUICK_REFERENCE.md for complete installation guide"
Write-Host "2. Follow QUICKSTART.md to run the application"
Write-Host "3. Access at http://localhost:4200"
Write-Host ""
Write-Host "USAGE:" -ForegroundColor Yellow
Write-Host "  .\install-prerequisites.ps1 -CheckOnly      (Check status only)"
Write-Host "  .\install-prerequisites.ps1 -InstallAngularCLI  (Install Angular CLI)"
Write-Host "  .\install-prerequisites.ps1 -InstallMySQLDocker (Install MySQL via Docker)"
Write-Host "  .\install-prerequisites.ps1 -InstallAll      (Install all missing)"
Write-Host ""
