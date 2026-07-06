@echo off
REM Install Missing Prerequisites Script
REM This script will help install Angular CLI and MySQL using Docker

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║   JAMANAS FOOD - PREREQUISITES INSTALLER                   ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

echo Checking prerequisites...
echo.

REM Check Java
echo Checking Java...
java -version >nul 2>&1
if %errorlevel% equ 0 (
    echo [✓] Java is installed
) else (
    echo [X] Java is NOT installed - Please install from https://www.oracle.com/java/technologies/downloads/
    pause
    exit /b 1
)

REM Check Node.js
echo Checking Node.js...
node --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [✓] Node.js is installed
) else (
    echo [X] Node.js is NOT installed - Please install from https://nodejs.org/
    pause
    exit /b 1
)

REM Check npm
echo Checking npm...
npm --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [✓] npm is installed
) else (
    echo [X] npm is NOT installed
    pause
    exit /b 1
)

REM Check Maven
echo Checking Maven...
mvn --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [✓] Maven is installed
) else (
    echo [!] Maven is NOT installed (optional)
)

echo.
echo ═══════════════════════════════════════════════════════════
echo INSTALLING MISSING COMPONENTS
echo ═══════════════════════════════════════════════════════════
echo.

REM Check and install Angular CLI
echo Checking Angular CLI...
ng version >nul 2>&1
if %errorlevel% equ 0 (
    echo [✓] Angular CLI is already installed
) else (
    echo [!] Angular CLI not found
    echo Installing Angular CLI...
    call npm install -g @angular/cli
    if %errorlevel% equ 0 (
        echo [✓] Angular CLI installed successfully
    ) else (
        echo [X] Failed to install Angular CLI
        pause
        exit /b 1
    )
)

echo.
echo ═══════════════════════════════════════════════════════════
echo DATABASE SETUP
echo ═══════════════════════════════════════════════════════════
echo.
echo Two options for MySQL:
echo.
echo Option 1: Use Docker (Recommended - Fastest)
echo   Command: docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
echo.
echo Option 2: Install MySQL locally
echo   Download from: https://dev.mysql.com/downloads/mysql/
echo.

echo.
REM Check if MySQL is accessible
mysql --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [✓] MySQL is installed locally
) else (
    echo [!] MySQL not found locally
    echo.
    echo Checking Docker...
    docker --version >nul 2>&1
    if %errorlevel% equ 0 (
        echo [✓] Docker is available
        echo.
        echo Would you like to start MySQL using Docker? (Y/N)
        set /p choice=
        if /i "%choice%"=="Y" (
            echo Starting MySQL in Docker...
            docker run -d --name mysql-jamanas -p 3306:3306 -e MYSQL_ROOT_PASSWORD=password mysql:8.0
            echo.
            echo Waiting for MySQL to start (30 seconds)...
            timeout /t 30 /nobreak
            echo MySQL should now be running on port 3306
        )
    ) else (
        echo [!] Docker is not installed
        echo Please install MySQL from: https://dev.mysql.com/downloads/mysql/
    )
)

echo.
echo ═══════════════════════════════════════════════════════════
echo INSTALLATION COMPLETE
echo ═══════════════════════════════════════════════════════════
echo.
echo Next steps:
echo 1. Verify all components:
echo    - java -version
echo    - node --version
echo    - npm --version
echo    - ng version
echo    - mysql --version
echo.
echo 2. Run the application:
echo    cd eCommerce-JamanasFood
echo    docker-compose up -d
echo.
echo Or follow QUICKSTART.md for manual setup
echo.
pause
