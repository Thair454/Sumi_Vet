@echo off
cd /d "%~dp0"
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $p=(Get-Location).Path; $target=Join-Path $p 'Iniciar_Sumi_Vet.exe'; $desktop=[Environment]::GetFolderPath('Desktop'); $w=New-Object -ComObject WScript.Shell; $s=$w.CreateShortcut((Join-Path $desktop 'Sumi Vet Connect.lnk')); $s.TargetPath=$target; $s.WorkingDirectory=$p; if(Test-Path (Join-Path $p 'SumiVet.ico')){$s.IconLocation=Join-Path $p 'SumiVet.ico'}; $s.Description='Sumi Vet Connect - solo en esta laptop'; $s.Save(); Write-Host ('Acceso directo creado en: ' + $desktop)"
if errorlevel 1 (echo No se pudo crear el acceso directo.) else (echo LISTO: icono Sumi Vet Connect creado en el Escritorio.)
pause
