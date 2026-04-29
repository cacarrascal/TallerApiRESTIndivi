@echo off
title Taller - Gestion de Usuarios

echo Starting Backend...
start "Backend Server" cmd /k "cd %~dp0backend && npm start"

timeout /nobreak /t 3 > nul

echo Starting Frontend...
start "Frontend Server" cmd /k "cd %~dp0frontend && npm run dev"

timeout /nobreak /t 5 > nul

echo Opening Browser...
start http://localhost:5173

echo.
echo === LISTO ===
echo Backend: http://localhost:3001
echo Frontend: http://localhost:5173
echo.

pause