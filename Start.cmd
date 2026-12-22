@echo off
setlocal
cd /d "%~dp0"
set DOTNET_CLI_TELEMETRY_OPTOUT=1
set DOTNET_CLI_WORKLOAD_UPDATE_NOTIFY_DISABLE=1
dotnet --list-sdks 2>nul | findstr /B /C:"10." >nul
if errorlevel 1 goto requirements
if not exist "scanner\tracemap.dll" (
 echo Missing TraceMap. Extract the entire ZIP to a short local path.
 pause
 exit /b 1
)
dotnet "%~dp0EstateReport.dll"
set "runExit=%errorlevel%"
if not "%runExit%"=="0" (
 echo.
 echo Workbench stopped or incomplete. Exit code %runExit%.
 echo Review the error above. If a results folder was created, check UA.log and timings.json.
)
pause
exit /b %runExit%
:requirements
echo This build requires .NET SDK 10 and Git for Windows on PATH.
echo See Guide.html or run Prerequisites.cmd if software installation is approved.
pause
exit /b 1
