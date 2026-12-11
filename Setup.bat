@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\setup.ps1"
if errorlevel 1 (
  echo.
  echo Setup failed. Read the error above, then run Setup.bat again.
  pause
  exit /b 1
)
echo.
echo Setup completed. You can now open Start-VSCode.bat.
pause
