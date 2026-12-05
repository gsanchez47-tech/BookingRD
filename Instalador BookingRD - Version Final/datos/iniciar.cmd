@echo off
rem BookingRD - abrir la aplicacion (lo abre "INICIAR BookingRD.exe").
rem Deja abierta la ventana negra mientras usas la pagina; para apagar BookingRD, cierrala.
chcp 65001 >nul
title BookingRD
if not exist "C:\BookingRD\INICIAR-BookingRD.bat" (
    echo.
    echo   BookingRD todavia no esta instalado. Abre primero "ACTUALIZAR BookingRD".
    echo.
    pause
    exit /b 1
)
cd /d "C:\BookingRD"
call INICIAR-BookingRD.bat
