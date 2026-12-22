@echo off
cd /d "%~dp0"
set APPDIR=%~dp0app
set NODE=%~dp0runtime\node.exe
if not exist "%APPDIR%\data" mkdir "%APPDIR%\data"
if not exist "%APPDIR%\uploads" mkdir "%APPDIR%\uploads"
start "" /min "%NODE%" "%APPDIR%\server.js"
timeout /t 3 /nobreak >nul
start "" "http://localhost:3000"
exit
