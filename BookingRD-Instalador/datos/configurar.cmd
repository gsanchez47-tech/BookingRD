@echo off
rem BookingRD - correo real con Gmail y asistente con IA (lo abre "CONFIGURAR BookingRD.exe").
chcp 65001 >nul
title Configurar BookingRD
if not exist "C:\BookingRD\CONFIGURAR-BookingRD.bat" (
    echo.
    echo   BookingRD todavia no esta instalado en esta version. Abre primero "ACTUALIZAR BookingRD".
    echo.
    pause
    exit /b 1
)
cd /d "C:\BookingRD"
call CONFIGURAR-BookingRD.bat
