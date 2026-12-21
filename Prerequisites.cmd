@echo off
setlocal
set DOTNET_CLI_TELEMETRY_OPTOUT=1
set DOTNET_CLI_WORKLOAD_UPDATE_NOTIFY_DISABLE=1
echo Local prerequisite check for UA Workbench
dotnet --list-sdks
git --version
echo If .NET SDK 10 and Git are present, close this window and run Start.cmd.
echo Otherwise use your approved software center or opt into WinGet below.
echo WinGet contacts external software sources. No repository is accessed.
choice /C NY /M "Use WinGet online to install missing prerequisites"
if errorlevel 2 goto install
exit /b
:install
dotnet --list-sdks 2>nul | findstr /B /C:"10." >nul
if errorlevel 1 winget install --exact --id Microsoft.DotNet.SDK.10 --source winget
git --version >nul 2>&1
if errorlevel 1 winget install --exact --id Git.Git --source winget
echo Check installer results. Open a new terminal and run Start.cmd again.
pause
