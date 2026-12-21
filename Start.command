#!/bin/sh
cd "$(dirname "$0")" || exit 1
export PATH="/usr/local/share/dotnet:/opt/homebrew/bin:/usr/local/bin:$PATH"
export DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_CLI_WORKLOAD_UPDATE_NOTIFY_DISABLE=1
if ! dotnet --list-sdks | grep -q '^10\.'; then
  echo "Install the .NET 10 SDK on PATH before starting."
  exit 1
fi
exec dotnet ./EstateReport.dll
