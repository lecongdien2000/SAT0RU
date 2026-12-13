@echo off
REM Starts the local server (if not running) and OBS with webcam access enabled for Browser Sources.
cd /d "%~dp0"

powershell -NoProfile -Command "if (-not (Get-NetTCPConnection -LocalPort 8000 -State Listen -ErrorAction SilentlyContinue)) { exit 1 }"
if errorlevel 1 (
    start "SAT0RU server" /min python -m http.server 8000 --bind 127.0.0.1
)

tasklist /FI "IMAGENAME eq obs64.exe" | find /I "obs64.exe" >nul
if not errorlevel 1 (
    echo OBS is already running. Close it first, then run this again.
    pause
    exit /b 1
)

cd /d "C:\Program Files\obs-studio\bin\64bit"
start "" obs64.exe --enable-media-stream
