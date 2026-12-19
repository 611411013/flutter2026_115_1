@echo off
setlocal
set "TOOLS=%~dp0..\PortableDev-tools"
if not exist "%TOOLS%\git\cmd\git.exe" (
  echo Portable tools not found. Run Setup.bat first.
  pause
  exit /b 1
)
set "FLUTTER_ROOT=%TOOLS%\flutter"
set "PUB_CACHE=%TOOLS%\pub-cache"
set "PATH=%TOOLS%\git\cmd;%TOOLS%\flutter\bin;%TOOLS%\python;%TOOLS%\python\Scripts;%PATH%"
cd /d "%~dp0"
cmd /k
cd ..
git clone https://github.com/611411013/flutter2026_115_1.git
