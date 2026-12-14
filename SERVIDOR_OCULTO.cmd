@echo off
cd /d "%~dp0"
if not exist "logs" mkdir "logs"
"%~dp0runtime\node.exe" "%~dp0scripts\desktop-server.mjs" >> "%~dp0logs\servidor.log" 2>&1
