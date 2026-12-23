@echo off
setlocal
cd /d "%~dp0"
set DOTNET_CLI_TELEMETRY_OPTOUT=1
set DOTNET_CLI_WORKLOAD_UPDATE_NOTIFY_DISABLE=1
dotnet "%~dp0EstateReport.dll" --package-evidence --configuration-batch
set "runExit=%errorlevel%"
pause
exit /b %runExit%
