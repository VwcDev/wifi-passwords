@echo off
setlocal EnableExtensions EnableDelayedExpansion

:: wifi-passwords.cmd [--save]
:: Lists every Wi-Fi network this PC has saved, with its password.
:: Useful when you need the password for a new phone/laptop and
:: nobody remembers it. --save writes the list to wifi.txt.
:: Only reads profiles stored on THIS machine.

set "OUT="
if /i "%~1"=="--save" set "OUT=%~dp0wifi.txt"
if defined OUT (>"%OUT%" echo saved wifi networks on %COMPUTERNAME%  -  %date%)

set /a count=0
echo.
for /f "tokens=1,* delims=:" %%a in ('netsh wlan show profiles 2^>nul ^| findstr /c:"All User Profile"') do (
    set "ssid=%%b"
    set "ssid=!ssid:~1!"
    set "key="
    for /f "tokens=1,* delims=:" %%c in ('netsh wlan show profile name^="!ssid!" key^=clear 2^>nul ^| findstr /c:"Key Content"') do (
        set "key=%%d"
        set "key=!key:~1!"
    )
    if not defined key set "key=(open network / no key stored)"
    set "col=!ssid!                                "
    echo   !col:~0,32!  !key!
    if defined OUT (>>"%OUT%" echo !ssid!  :  !key!)
    set /a count+=1
)

if %count%==0 (
    echo   no saved wifi profiles ^(or the WLAN service is off^)
    exit /b 0
)
echo.
echo   %count% networks
if defined OUT echo   saved to %OUT%
exit /b 0
