Synthetic examples only. Never reuse these ownership, publication,
external classification or policy assertions on real projects.
W asks for these settings and saves them. No file editing is required.
For a repeatable configuration, copy settings.json outside the package
and change all paths, exclusions and prefixes. Leave unwanted optional
values empty. Use full paths and double backslashes inside JSON.
From PowerShell in the extracted package run
  dotnet .\EstateReport.dll --settings "D:\My Settings\settings.json"
This runs live discovery and saves the settings on success. A reads
the saved copy. Reread a changed external file with --settings again.

estate is the optional UA folder. It can contain scope.v0.json,
ownership.v0.json, producer-evidence.v0.json and archived.v0.json.
cache is a UA compatibility JSON directory. feed is one or more local
NuGet folders separated by semicolons. master and local are peg files.
No URLs, tokens or NuGet.Config files. See Guide.html for evidence limits.
