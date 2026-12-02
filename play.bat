@echo off
rem Start the table and the bots, open the page, and stop everything when you press Enter.
rem Double-click this file, or run it from a terminal. It uses port 8090, or the next free one.
cd /d "%~dp0"
if "%PORT%"=="" set PORT=8090

docker info >nul 2>&1
if errorlevel 1 goto nodocker

rem Stop a copy that is already running (from this folder or another one), then start fresh.
docker compose down --remove-orphans >nul 2>&1
docker compose build
if errorlevel 1 goto nobuild

rem A port taken by another program: try the next ones.
set TRIES=0
:try
docker compose up -d
if not errorlevel 1 goto started
docker compose down --remove-orphans >nul 2>&1
set /a TRIES+=1
if %TRIES% geq 10 goto failed
set /a PORT+=1
echo.
echo That port is not free: trying %PORT%...
goto try

:started
timeout /t 3 /nobreak >nul
start "" http://localhost:%PORT%
echo.
echo Playing on http://localhost:%PORT%
echo Press Enter here to stop.
pause >nul
docker compose down
exit /b 0

:nodocker
echo Docker Desktop is not running. Start it, wait until it is ready, then run this again.
pause
exit /b 1

:nobuild
echo.
echo The build failed. Check your internet connection and run this again.
pause
exit /b 1

:failed
echo.
echo It did not start: see the error above.
pause
exit /b 1
