@echo off
setlocal enabledelayedexpansion

:: ==============================================================================
:: Script: Reset-MicrosoftPeripherals.bat
:: Description: Dynamically discovers and restarts Microsoft wireless HID devices.
::              Fixes "Drive not found" errors by normalizing execution context.
:: ==============================================================================

:: --- UAC ELEVATION BLOCK ---
:: Relanches the script as Admin if needed, preserving the original path context
set "params=%*"
cd /d "%~dp0" && ( if exist "%temp%\getadmin.vbs" del "%temp%\getadmin.vbs" ) && fsutil dirty query %systemdrive% 1>nul 2>nul || (  echo Set UAC = CreateObject^("Shell.Application"^) : UAC.ShellExecute "cmd.exe", "/k cd /d ""%~dp0"" && ""%~s0"" %params%", "", "runas", 1 >> "%temp%\getadmin.vbs" && "%temp%\getadmin.vbs" && exit /B )

:: --- CONFIGURATION ---
set "VENDOR_ID=VID_045E"
set "CLASSES=Mouse Keyboard"
set "LOG_PREFIX=[HID-RESET]"
set "SYS_PATH=%SystemRoot%\System32"

echo ====================================================
echo   MICROSOFT PERIPHERAL DYNAMIC RESTART
echo ====================================================
echo.

:: --- CONTEXT STABILIZATION ---
:: Move to System32 to prevent "The system cannot find the drive specified" 
:: which occurs when sub-shells fail to initialize in the script's local directory.
pushd "%SYS_PATH%"

:: --- MAIN LOGIC ---
for %%C in (%CLASSES%) do (
    echo %LOG_PREFIX% Searching for connected %%C devices...
    
    :: Logic: Run pnputil, filter by Vendor ID, and parse the Instance ID
    for /f "tokens=2 delims=:" %%A in ('pnputil.exe /enum-devices /class %%C /connected ^| findstr /i "%VENDOR_ID%"') do (
        set "RAW_ID=%%A"
        
        :: Trimming leading whitespace from the ID
        for /f "tokens=* delims= " %%B in ("!RAW_ID!") do set "INSTANCE_ID=%%B"
        
        if not "!INSTANCE_ID!"=="" (
            echo %LOG_PREFIX% Restarting: !INSTANCE_ID!
            
            :: Execute restart
            pnputil.exe /restart-device "!INSTANCE_ID!" >nul 2>&1
            
            if !errorlevel! equ 0 (
                echo %LOG_PREFIX% Success: %%C restarted.
            ) else (
                echo %LOG_PREFIX% Error: Failed to restart %%C.
            )
        )
    )
)

:: Restore original directory context
popd

echo %LOG_PREFIX% Operation completed.
echo.

pause
exit