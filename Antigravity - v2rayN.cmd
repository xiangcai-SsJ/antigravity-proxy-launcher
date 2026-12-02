@echo off
setlocal DisableDelayedExpansion
set "APP=%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe"
if not exist "%APP%" (
    echo Antigravity.exe was not found.
    pause
    exit /b 1
)
tasklist /FI "IMAGENAME eq Antigravity.exe" /NH | findstr /I /C:"Antigravity.exe" >nul
if not errorlevel 1 (
    echo Close Antigravity completely, then run this launcher again.
    pause
    exit /b 1
)
if not defined ANTIGRAVITY_PROXY set /p "ANTIGRAVITY_PROXY=Enter your HTTP proxy URL (http://HOST:PORT): "
powershell.exe -NoProfile -NonInteractive -Command "if ($env:ANTIGRAVITY_PROXY -match '\Ahttp://(?:[a-z0-9.-]+|\[[0-9a-f:]+\]):([0-9]{1,5})\z' -and [int]$Matches[1] -ge 1 -and [int]$Matches[1] -le 65535) { exit 0 } else { exit 1 }"
if errorlevel 1 (
    echo Enter an HTTP proxy URL in the form http://HOST:PORT.
    pause
    exit /b 1
)
set "HTTP_PROXY=%ANTIGRAVITY_PROXY%"
set "HTTPS_PROXY=%ANTIGRAVITY_PROXY%"
set "ALL_PROXY=%ANTIGRAVITY_PROXY%"
set "NO_PROXY=localhost,127.0.0.1,::1"
curl.exe -q --silent --show-error --proxy "%HTTPS_PROXY%" --noproxy "" --max-time 6 --output NUL https://oauth2.googleapis.com/token
if errorlevel 1 (
    echo Cannot reach Google OAuth through the configured HTTP proxy.
    pause
    exit /b 1
)
start "" "%APP%" "--proxy-server=%ANTIGRAVITY_PROXY%"
endlocal
