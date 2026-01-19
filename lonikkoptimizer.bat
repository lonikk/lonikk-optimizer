@echo off
chcp 65001 >nul
title lonikk optimizer v2
color 0A

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] ADMIN ALBO WYPIERDALAJ
    pause
    exit
)

:menu
cls
echo.
echo ██╗      ██████╗ ███╗   ██╗██╗██╗  ██╗██╗  ██╗
echo ██║     ██╔═══██╗████╗  ██║██║██║ ██╔╝██║ ██╔╝
echo ██║     ██║   ██║██╔██╗ ██║██║█████╔╝ █████╔╝ 
echo ██║     ██║   ██║██║╚██╗██║██║██╔═██╗ ██╔═██╗ 
echo ███████╗╚██████╔╝██║ ╚████║██║██║  ██╗██║  ██╗
echo ╚══════╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝╚═╝  ╚═╝
echo.
echo ================= LONIKK OPTIMIZER V2 =================
echo [1] Power Plan (Ultimate Performance)
echo [2] Registry Tweaks (Performance)
echo [3] KBM Tweaks (Low Input Delay)
echo [4] Network Tweaks
echo [5] GPU Tweaks (Low Latency)
echo [6] Services Tweaks (Disable Trash)
echo [7] Gaming Priority / Timers
echo [8] AUTO OPTIMIZE (ALL)
echo [0] Exit
echo ======================================================
echo.
set /p c=WYBIERAJ (0-8): 

if "%c%"=="1" goto power
if "%c%"=="2" goto reg
if "%c%"=="3" goto kbm
if "%c%"=="4" goto net
if "%c%"=="5" goto gpu
if "%c%"=="6" goto services
if "%c%"=="7" goto priority
if "%c%"=="8" goto all
if "%c%"=="0" exit
goto menu

:power
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 >nul
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61
powercfg.cpl
goto done

:reg
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v DisablePagingExecutive /t REG_DWORD /d 1 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v LargeSystemCache /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v NetworkThrottlingIndex /t REG_DWORD /d 4294967295 /f
goto done

:kbm
reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters" /v KeyboardDataQueueSize /t REG_DWORD /d 32 /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters" /v MouseDataQueueSize /t REG_DWORD /d 32 /f
goto done

:net
netsh int tcp set global autotuninglevel=normal
netsh int tcp set global rss=enabled
netsh int tcp set global chimney=enabled
netsh int tcp set global ecncapability=disabled
netsh int tcp set global timestamps=disabled
ipconfig /flushdns
goto done

:gpu
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v Priority /t REG_DWORD /d 6 /f
goto done

:services
sc config SysMain start= disabled
sc stop SysMain
sc config DiagTrack start= disabled
sc stop DiagTrack
sc config dmwappushservice start= disabled
sc stop dmwappushservice
sc config WSearch start= disabled
sc stop WSearch
goto done

:priority
reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" /v Win32PrioritySeparation /t REG_DWORD /d 38 /f
bcdedit /set useplatformtick yes >nul
bcdedit /set disabledynamictick yes >nul
goto done

:all
call :power
call :reg
call :kbm
call :net
call :gpu
call :services
call :priority
echo.
echo [!!!] AUTO OPTIMIZE ZROBIONE – WINDOWS ZGWAŁCONY WYDAJNOŚCIĄ
pause
goto menu

:done
echo.
echo [+] GOTOWE
pause
goto menu
