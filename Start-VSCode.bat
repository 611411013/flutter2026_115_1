@echo off
setlocal
set "TOOLS=%~dp0..\PortableDev-tools"
if not exist "%TOOLS%\vscode\Code.exe" goto missing
if not exist "%TOOLS%\vscode\data\" goto missing
if not exist "%TOOLS%\git\cmd\git.exe" goto missing
if not exist "%TOOLS%\flutter\bin\flutter.bat" goto missing
if not exist "%TOOLS%\python\python.exe" goto missing
set "FLUTTER_ROOT=%TOOLS%\flutter"
set "PUB_CACHE=%TOOLS%\pub-cache"
set "PATH=%TOOLS%\git\cmd;%TOOLS%\flutter\bin;%TOOLS%\python;%TOOLS%\python\Scripts;%PATH%"
start "" "%TOOLS%\vscode\Code.exe" "%~dp0"
exit /b
:missing
  echo Portable tools not found. Run Setup.bat first.
  pause
  exit /b 1
