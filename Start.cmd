@echo off
setlocal
cd /d "%~dp0"
set DOTNET_CLI_TELEMETRY_OPTOUT=1
set DOTNET_CLI_WORKLOAD_UPDATE_NOTIFY_DISABLE=1
dotnet --list-runtimes 2>nul | findstr /B /C:"Microsoft.NETCore.App 10.0." >nul
if errorlevel 1 (
  echo This workbench requires the .NET 10 runtime on PATH.
  pause
  exit /b 1
)
dotnet "%~dp0EstateReport.dll"
if errorlevel 1 echo Stopped or incomplete. Check the diagnostics above.
pause
