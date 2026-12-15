@echo off
cd /d "%~dp0"

netstat -ano | findstr ":8000 " | findstr "LISTENING" >nul 2>&1
if errorlevel 1 (
    start "Aurelia Hotel Server" /min ".\.venv\Scripts\python.exe" manage.py runserver 127.0.0.1:8000
    timeout /t 3 /nobreak >nul
)

start "" "http://127.0.0.1:8000/"
