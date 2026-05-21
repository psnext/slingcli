@echo off
setlocal EnableDelayedExpansion

:: Sling Windows Installer
:: Installs @psnext/slingcli globally via npm

set "SLING_PACKAGE=@psnext/slingcli"
set "SLING_CMD=sling"

:: Check for Node.js
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo Error: Node.js is required to install Sling.
    echo.
    echo Download and install Node.js 20.6.0 or newer from:
    echo https://nodejs.org/
    echo.
    pause
    exit /b 1
)

:: Check Node.js version
for /f "tokens=*" %%v in ('node --version 2^>nul') do set NODE_VERSION=%%v
echo Found Node.js %NODE_VERSION%

:: Parse version numbers (format: v20.6.0)
set "VERSION_STR=%NODE_VERSION:~1%"
for /f "tokens=1,2,3 delims=." %%a in ("%VERSION_STR%") do (
    set NODE_MAJOR=%%a
    set NODE_MINOR=%%b
    set NODE_PATCH=%%c
)

:: Check if version is sufficient (20.6.0 or newer)
set "VERSION_OK=0"
if %NODE_MAJOR% gtr 20 set VERSION_OK=1
if %NODE_MAJOR% equ 20 (
    if %NODE_MINOR% gtr 6 set VERSION_OK=1
    if %NODE_MINOR% equ 6 set VERSION_OK=1
)

if %VERSION_OK% equ 0 (
    echo.
    echo Error: Sling requires Node.js 20.6.0 or newer. Found %NODE_VERSION%
    echo.
    echo Download the latest version from:
    echo https://nodejs.org/
    echo.
    pause
    exit /b 1
)

:: Check for npm
where npm >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo Error: npm is required to install Sling.
    echo npm should be included with Node.js. Please reinstall Node.js.
    echo.
    pause
    exit /b 1
)

:: Print header
echo.
echo ===============================
echo   Sling Installer
echo ===============================
echo   Your AI-powered development workspace.
echo.

:: Check for existing Sling installation
where sling >nul 2>&1
if %errorlevel% equ 0 (
    echo Existing sling installation found:
    for /f "tokens=*" %%p in ('where sling 2^>nul') do echo   %%p
    sling --version 2>nul
    echo.
)

:: Show what will be installed
echo This will run:
echo.
echo   npm install -g %SLING_PACKAGE%
echo.

:: Confirm installation
set /p "CONFIRM=Continue? [Y/n] "
if /i "!CONFIRM!" == "n" (
    echo.
    echo Installation cancelled.
    exit /b 0
)
if /i "!CONFIRM!" == "no" (
    echo.
    echo Installation cancelled.
    exit /b 0
)

:: Install Sling
echo.
echo Installing Sling...
echo.

npm install -g --no-fund --no-audit %SLING_PACKAGE%

if %errorlevel% neq 0 (
    echo.
    echo Installation failed.
    echo.
    pause
    exit /b %errorlevel%
)

:: Installation successful
echo.
echo ===============================
echo Sling was installed successfully.
echo ===============================
echo.

:: Verify installation
where sling >nul 2>&1
if %errorlevel% equ 0 (
    echo Run it with: sling
    echo.
    for /f "tokens=*" %%p in ('where sling 2^>nul') do (
        echo Installed to: %%p
    )
) else (
    echo Warning: sling command not found in PATH.
    echo You may need to restart your terminal or check your npm global directory.
    echo.
    for /f "tokens=*" %%p in ('npm prefix -g 2^>nul') do (
        echo npm global prefix: %%p
        echo Make sure %%p is in your PATH environment variable.
    )
)

echo.
pause
