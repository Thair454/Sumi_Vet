@echo off
setlocal
cd /d "%~dp0"
title Sumi Vet - Copias de seguridad diarias
if not exist "runtime\node.exe" (
 echo Falta el motor Node portatil.
 pause
 exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\instalar-respaldos-portatil.ps1"
if errorlevel 1 (
 echo No se pudo activar la tarea de Windows.
 echo Las copias al abrir Sumi Vet seguiran disponibles.
) else (
 echo Copias diarias activadas y primera copia comprobada.
)
pause
