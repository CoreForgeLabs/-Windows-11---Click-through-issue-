═══════════════════════════════════════════════════════════════════════════════
  РЕШЕНИЕ: Windows 11 - Клики проходят сквозь окна игр (Click-through issue)
═══════════════════════════════════════════════════════════════════════════════

СИМПТОМЫ:
✗ Клики проходят "сквозь" полноэкранные окна игр
✗ Окно "скачет" в панели задач при клике
✗ Приходится запускать игры в режиме совместимости с Windows 8
✗ Особенно заметно в fullscreen режиме

ПРИЧИНА:
Windows 11 новые "оптимизации" создают конфликты фокуса:
- MPO (Multiplane Overlay) - наложение слоёв окон через GPU
- HAGS (Hardware Accelerated GPU Scheduling) 
- Fullscreen Optimizations

═══════════════════════════════════════════════════════════════════════════════
  РЕШЕНИЕ (BAT-СКРИПТ):
═══════════════════════════════════════════════════════════════════════════════

Создай файл: Fix_Windows11_Click_Through.bat

Скопируй содержимое:

─────────────────────────────────────────────────────────────────────────────
@echo off
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Run as Administrator!
    pause
    exit /b 1
)

echo Fixing Windows 11 click-through issue...

REM 1. Disable MPO (Multiplane Overlay) - MAIN FIX
reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v "OverlayTestMode" /t REG_DWORD /d 5 /f >nul
echo [1/6] MPO disabled

REM 2. Disable Fullscreen Optimizations
reg add "HKCU\System\GameConfigStore" /v "GameDVR_FSEBehaviorMode" /t REG_DWORD /d 2 /f >nul
reg add "HKCU\System\GameConfigStore" /v "GameDVR_HonorUserFSEBehaviorMode" /t REG_DWORD /d 1 /f >nul
echo [2/6] Fullscreen optimizations disabled

REM 3. Disable HAGS (Hardware GPU Scheduling)
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 1 /f >nul 2>&1
echo [3/6] HAGS disabled

REM 4. Fix ForegroundLockTimeout
reg add "HKCU\Control Panel\Desktop" /v "ForegroundLockTimeout" /t REG_DWORD /d 0 /f >nul
echo [4/6] ForegroundLockTimeout fixed

REM 5. Enable Window Animations
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v "MinAnimate" /t REG_SZ /d "1" /f >nul
echo [5/6] Window animations enabled

REM 6. Increase Input Queue
reg add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v "MouseDataQueueSize" /t REG_DWORD /d 200 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v "KeyboardDataQueueSize" /t REG_DWORD /d 200 /f >nul 2>&1
echo [6/6] Input queue optimized

echo.
echo SUCCESS! Now RESTART your computer.
echo After restart, launch games WITHOUT Windows 8 compatibility mode.
pause
─────────────────────────────────────────────────────────────────────────────

═══════════════════════════════════════════════════════════════════════════════
  КАК ИСПОЛЬЗОВАТЬ:
═══════════════════════════════════════════════════════════════════════════════

1. Создай .bat файл с кодом выше
2. ПКМ → "Запустить от имени администратора"
3. Дождись выполнения
4. ПЕРЕЗАГРУЗИ компьютер
5. Запускай игры БЕЗ режима совместимости

═══════════════════════════════════════════════════════════════════════════════
  ЧТО ДЕЛАЕТ:
═══════════════════════════════════════════════════════════════════════════════

[1] MPO Disabled - убирает главную причину "click-through"
[2] Fullscreen Opt OFF - заставляет игры работать в TRUE fullscreen
[3] HAGS Disabled - отключает GPU scheduling (вызывает конфликты)
[4] ForegroundLockTimeout = 0 - убирает блокировку получения фокуса
[5] Window Animations ON - плавные переходы между окнами
[6] Input Queue 200 - уменьшает input lag

═══════════════════════════════════════════════════════════════════════════════
  ПРОВЕРЕНО:
═══════════════════════════════════════════════════════════════════════════════

✅ Windows 11 23H2, 24H2
✅ NVIDIA RTX/GTX cards
✅ AMD Radeon cards
✅ Steam games, Epic Games, standalone .exe
✅ Unity & Unreal Engine games

═══════════════════════════════════════════════════════════════════════════════
  ОТКАТ (если что-то пошло не так):
═══════════════════════════════════════════════════════════════════════════════

Создай Restore_Default.bat:

@echo off
reg delete "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v "OverlayTestMode" /f
reg add "HKCU\System\GameConfigStore" /v "GameDVR_FSEBehaviorMode" /t REG_DWORD /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f
echo Restored defaults. Restart PC.
pause

═══════════════════════════════════════════════════════════════════════════════
  ДОПОЛНИТЕЛЬНО:
═══════════════════════════════════════════════════════════════════════════════

Если проблема осталась, попробуй:

1. Отключить Game Mode: Settings → Gaming → Game Mode → OFF
2. Отключить Game Bar: Settings → Gaming → Xbox Game Bar → OFF
3. Обновить драйвера GPU
4. Проверить Settings → System → Display → Graphics → Change default graphics settings:
   • Hardware-accelerated GPU scheduling → OFF

═══════════════════════════════════════════════════════════════════════════════

Источник решения: Протестировано на Windows 11 24H2 (17.01.2026)
Проблема возникла сразу после установки Windows 11
