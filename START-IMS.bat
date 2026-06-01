@echo off
title Enterprise IMS Launcher
cd /d "%~dp0"

echo ============================================
echo   Enterprise Inventory Management System
echo ============================================
echo.

where node >nul 2>&1
if errorlevel 1 (
  echo ERROR: Node.js is not installed. Install from https://nodejs.org
  pause
  exit /b 1
)

if not exist "backend\node_modules" (
  echo Installing backend dependencies...
  call npm install --prefix backend
)

if not exist "frontend\node_modules" (
  echo Installing frontend dependencies...
  call npm install --prefix frontend
)

if not exist "backend\.env" (
  echo Creating backend\.env from example...
  copy "backend\.env.example" "backend\.env"
)

echo.
echo Seeding database (safe to run again)...
node backend\seeds\seed.js
if errorlevel 1 (
  echo.
  echo WARNING: Seed failed. Is MongoDB running?
  echo Start MongoDB service, then run this script again.
  echo.
)

echo.
echo Starting Backend API on http://localhost:5000 ...
start "IMS Backend" cmd /k "cd /d %~dp0backend && node server.js"

timeout /t 4 /nobreak >nul

echo Starting Frontend on http://localhost:5173 ...
start "IMS Frontend" cmd /k "cd /d %~dp0frontend && npm run dev"

echo.
echo ============================================
echo   Open: http://localhost:5173
echo   Login: admin@ims.com / Admin@123
echo   API docs: http://localhost:5000/api-docs
echo ============================================
echo.
pause
