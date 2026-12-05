@echo off
rem BookingRD - instalar o actualizar a la version final (lo abre "ACTUALIZAR BookingRD.exe").
rem 1) Une y descomprime la aplicacion que esta en esta carpeta.
rem 2) Borra las versiones anteriores del proyecto en esta PC (carpetas, zips, accesos y
rem    bases de datos viejas), instala Node.js y SQL Server Express si faltan, copia la
rem    aplicacion a C:\BookingRD, crea de nuevo la base de datos BookingRD, comprueba que
rem    todo funcione y abre la pagina al terminar.
chcp 65001 >nul
title Actualizar BookingRD
cd /d "%~dp0"
rem Restos de un paquete anterior en la carpeta del instalador.
for %%F in ("%~dp0..\BookingRD-app.zip" "%~dp0..\BookingRD-app.zip.parte0" "%~dp0..\BookingRD-app.zip.parte1" "%~dp0..\BookingRD-app.zip.parte2" "%~dp0..\BookingRD-app.zip.parte3" "%~dp0..\BookingRD-app.zip.parte4" "%~dp0..\BookingRD-app.zip.parte5" "%~dp0..\BookingRD-app.zip.parte6" "%~dp0..\BookingRD-app.zip.parte7" "%~dp0..\INSTALAR BookingRD.bat" "%~dp0..\INICIAR BookingRD.bat") do if exist %%F del /q %%F
if exist "%~dp0..\app\scripts\instalar-windows.ps1" rmdir /s /q "%~dp0..\app"
if exist "%~dp0app" rmdir /s /q "%~dp0app"
if exist "%~dp0BookingRD-app.zip" del /q "%~dp0BookingRD-app.zip"
echo.
echo   Preparando BookingRD...
copy /b "%~dp0BookingRD-app.zip.parte0"+"%~dp0BookingRD-app.zip.parte1"+"%~dp0BookingRD-app.zip.parte2"+"%~dp0BookingRD-app.zip.parte3"+"%~dp0BookingRD-app.zip.parte4"+"%~dp0BookingRD-app.zip.parte5" "%~dp0BookingRD-app.zip" >nul
if errorlevel 1 goto falta
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t = Join-Path $env:TEMP 'BookingRD-descomprimir'; if (Test-Path $t) { Remove-Item $t -Recurse -Force }; Expand-Archive -LiteralPath '%~dp0BookingRD-app.zip' -DestinationPath $t -Force; Move-Item (Join-Path $t 'BookingRD-Instalador\app') '%~dp0app'; Remove-Item $t -Recurse -Force"
del /q "%~dp0BookingRD-app.zip"
if not exist "%~dp0app\scripts\instalar-windows.ps1" goto falta
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0app\scripts\instalar-windows.ps1"
exit /b
:falta
echo.
echo   Faltan archivos del instalador. Copia de nuevo la carpeta BookingRD-Instalador completa.
echo.
pause
exit /b 1
