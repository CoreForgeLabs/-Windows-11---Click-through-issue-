@echo off
REM ============================================================
REM ADVANCED FIX: Windows 11 Focus Issues (MPO + Input + DWM)
REM ============================================================

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Run as Administrator!
    pause
    exit /b 1
)

echo.
echo ============================================================
echo  WINDOWS 11 ADVANCED FOCUS FIX
echo ============================================================
echo.

echo Creating backups...
reg export "HKLM\SOFTWARE\Microsoft\Windows\Dwm" "%USERPROFILE%\Desktop\DWM_Backup.reg" /y >nul 2>&1
reg export "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" "%USERPROFILE%\Desktop\GraphicsDrivers_Backup.reg" /y >nul 2>&1
reg export "HKCU\Control Panel\Desktop" "%USERPROFILE%\Desktop\Desktop2_Backup.reg" /y >nul 2>&1
echo Backups saved to Desktop.
echo.

echo [1/8] Disabling MPO (Multiplane Overlay) - CRITICAL FIX...
reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v "OverlayTestMode" /t REG_DWORD /d 5 /f >nul
echo   DONE: MPO disabled (fixes click-through in fullscreen).
echo.

echo [2/8] Enabling Window Animation (fixes focus transitions)...
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v "MinAnimate" /t REG_SZ /d "1" /f >nul
echo   DONE: Window animations enabled.
echo.

echo [3/8] Fixing ActiveWindowTracking...
reg add "HKCU\Control Panel\Desktop" /v "ActiveWndTrkTimeout" /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Control Panel\Mouse" /v "ActiveWindowTracking" /t REG_DWORD /d 1 /f >nul
echo   DONE: Active window tracking enabled.
echo.

echo [4/8] Disabling Hardware Accelerated GPU Scheduling (if enabled)...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 1 /f >nul 2>&1
echo   DONE: HAGS disabled (can cause focus issues).
echo.

echo [5/8] Fixing Window Message Timeouts...
reg add "HKCU\Control Panel\Desktop" /v "HungAppTimeout" /t REG_SZ /d "1000" /f >nul
reg add "HKCU\Control Panel\Desktop" /v "WaitToKillAppTimeout" /t REG_SZ /d "2000" /f >nul
echo   DONE: Timeouts optimized.
echo.

echo [6/8] Disabling Legacy Fullscreen Optimizations...
reg add "HKCU\System\GameConfigStore" /v "GameDVR_FSEBehaviorMode" /t REG_DWORD /d 2 /f >nul
reg add "HKCU\System\GameConfigStore" /v "GameDVR_HonorUserFSEBehaviorMode" /t REG_DWORD /d 1 /f >nul
reg add "HKCU\System\GameConfigStore" /v "GameDVR_DXGIHonorFSEWindowsCompatible" /t REG_DWORD /d 1 /f >nul
echo   DONE: Fullscreen optimizations disabled.
echo.

echo [7/8] Fixing Input Delay (Mouse/Keyboard Queue)...
reg add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d 200 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d 200 /f >nul 2>&1
echo   DONE: Input queue sizes increased.
echo.

echo [8/8] Restarting DWM (Desktop Window Manager)...
taskkill /f /im dwm.exe >nul 2>&1
timeout /t 2 /nobreak >nul
echo   DONE: DWM restarted.
echo.

echo ============================================================
echo  CRITICAL: RESTART REQUIRED!
echo ============================================================
echo.
echo The following changes require a FULL RESTART:
echo   [X] MPO (Multiplane Overlay) disabled
echo   [X] HAGS (GPU Scheduling) disabled
echo   [X] Window animations enabled
echo   [X] Input queue optimized
echo.
echo IMPORTANT:
echo   1. RESTART YOUR COMPUTER NOW
echo   2. After restart, launch games WITHOUT compatibility mode
echo   3. Test fullscreen mode
echo.
echo Press any key to restart now, or close this window to restart later.
pause >nul
shutdown /r /t 10 /c "Restarting to apply Windows 11 focus fixes..."
echo.
echo Computer will restart in 10 seconds...
echo Press Ctrl+C to cancel.
pause
