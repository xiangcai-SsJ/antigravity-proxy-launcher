@echo off
setlocal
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
set "HTTP_PROXY=http://127.0.0.1:10808"
set "HTTPS_PROXY=http://127.0.0.1:10808"
set "ALL_PROXY=http://127.0.0.1:10808"
set "NO_PROXY=localhost,127.0.0.1,::1"
curl.exe -s --proxy "%HTTPS_PROXY%" --noproxy "" --max-time 6 -o NUL https://oauth2.googleapis.com/token
if errorlevel 1 (
    echo Cannot reach Google OAuth through v2rayN on port 10808.
    pause
    exit /b 1
)
start "" "%APP%" --proxy-server=http://127.0.0.1:10808
endlocal
