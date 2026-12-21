Use W for interactive setup. The JSON files are synthetic format examples.
Do not copy ownership, producer, exclusion or policy claims into your estate.
To use a profile, edit a private copy of settings.json. Remove unused optional
paths by setting their value to "". Double backslashes inside JSON.
  dotnet .\EstateReport.dll --settings "D:\Profiles\settings.json"
The optional estate directory is an input. It can provide ownership.v0.json,
producer-evidence.v0.json, ci-hints.v1.json, scope.v0.json or repos.txt,
archived.v0.json, delta.json and peg files. A root repos.txt is also detected.
The feed field accepts semicolon-separated local archive roots. cache is a
UA compatibility JSON directory. Use git local, check or update. Use build
scan, restore or build. remote takes one anonymous HTTPS NuGet v3 index.
Network requires --online on each CLI invocation. Never store tokens.
team is an explicit assertion of ownership of every included repository
when no ownership file is present. external is a semicolon list of confirmed
external IDs when there is no producer sidecar. Leave unknown values blank.
Use --full to bypass the scan cache. See Guide.html for recovery instructions.
