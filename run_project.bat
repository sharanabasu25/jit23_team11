@echo off
title SPGMS Project Launcher
echo ===================================================
echo   Starting Smart Public Grievance Management System
echo ===================================================

set SCRIPT_DIR=%~dp0
cd /d "%SCRIPT_DIR%"

echo [1/3] Starting AI Service (FastAPI) on port 8001...
start "SPGMS - AI Service (Port 8001)" cmd /k "cd ai-service && .\venv\Scripts\python.exe app.py"

echo [2/3] Starting Backend API (Express) on port 5000...
start "SPGMS - Backend API (Port 5000)" cmd /k "cd backend && npm start"

echo [3/3] Starting Frontend (React / Vite) on port 5173...
start "SPGMS - Frontend (Port 5173)" cmd /k "cd client && npm run dev"

echo.
echo ===================================================
echo   All 3 services have been launched!
echo   - Frontend:   http://localhost:5173
echo   - Backend:    http://localhost:5000
echo   - AI Service: http://localhost:8001
echo.
echo   Default Credentials:
echo   - Citizen: citizen@spgms.org / citizen123
echo   - Officer: officer@spgms.org / officer123
echo ===================================================

