@echo off
title Build Enterprise IMS
cd /d "%~dp0"

echo Building frontend for production...
call npm install --prefix frontend
call npm run build --prefix frontend

if errorlevel 1 (
  echo BUILD FAILED
  pause
  exit /b 1
)

echo.
echo Build complete. Output: frontend\dist
echo.
echo To run production mode:
echo   1. Start MongoDB
echo   2. node backend\server.js
echo   3. npm run preview --prefix frontend
echo.
pause
