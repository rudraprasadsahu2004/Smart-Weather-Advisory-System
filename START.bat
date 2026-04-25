@echo off
title Rudra's Weather App v2

echo.
echo  ========================================
echo   Rudra's Weather App v2 — Starting...
echo  ========================================
echo.

REM Kill anything on ports 5000 and 8001
for /f "tokens=5" %%a in ('netstat -aon ^| find ":8001" ^| find "LISTENING"') do taskkill /F /PID %%a >nul 2>&1
for /f "tokens=5" %%a in ('netstat -aon ^| find ":5000" ^| find "LISTENING"') do taskkill /F /PID %%a >nul 2>&1

echo [1/2] Starting FastAPI backend on http://localhost:8001
start "FastAPI - Rudra Weather" cmd /k "cd /d %~dp0 && uvicorn fastapi_weather:app --host 0.0.0.0 --port 8001 --reload"

echo Waiting for FastAPI to initialize...
timeout /t 3 /nobreak >nul

echo [2/2] Starting Flask frontend on http://localhost:5000
start "Flask - Rudra Frontend" cmd /k "cd /d %~dp0 && python flask_app.py"

timeout /t 2 /nobreak >nul

echo.
echo  ========================================
echo   App is running!
echo   Open: http://localhost:5000
echo   API:  http://localhost:8001/docs
echo  ========================================
echo.

start "" http://localhost:5000

pause
