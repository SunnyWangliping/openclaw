@echo off
setlocal

if not exist "%~dp0check-dev-env.ps1" (
  echo [ERROR] Cannot find check-dev-env.ps1 in: %~dp0
  echo Please make sure both files are in the same folder.
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0check-dev-env.ps1"
endlocal
