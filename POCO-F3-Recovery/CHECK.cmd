@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Recovery.ps1"
if errorlevel 1 echo STOP - Check the error above.
pause
