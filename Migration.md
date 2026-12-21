# Incremental Windows workbench

Use Start.cmd on C: for C:\UAData\Settings\paths.json, C:\UAData and
C:\UAReports. The old UA_WORKBENCH_HOME override still wins if explicitly set.
Close earlier runs. P reuses retained evidence without contacting remotes.
If prompted, Y moves the matching default AppData estate on the same volume
without deleting old reports. N stops without moving anything. Custom paths
outside the user profile persist. Use a private, writable drive.

R checks Git tips in online modes or hashes local files in local mode.
Unchanged inputs reuse retained resolution, including native builds.
This does not establish current feed contents. Use F for a new resolution,
changed credentials, external inputs or a remote catalog refresh. T forces
one checkout. Use R for missing evidence. Native NuGet still uses the
operator's normal global packages and authentication; workbench scan data
and the native HTTP cache are separate from that user-managed cache.

## Moving from UA-TraceMap-Git (646914c)

1. Keep the old ZIP, old Report-* directories, historical baselines and
   any exported assignments. Save a private copy of the previous profile
   at %LOCALAPPDATA%\ModernizationKit\EstateWorkbench\paths.json if present.
   UA_WORKBENCH_HOME overrides that folder. Old report pointers are left alone.
2. Extract the complete new ZIP to a different short directory such as
   C:\UA2. Run Prerequisites.cmd to check Git and SDK 10. Install additional
   targeting packs and SDKs as required by the estate.
3. Start.cmd → W. Recheck the saved repository root and exclusions.
   An optional UA folder supplies sidecars. Leave it empty for a fresh
   estate. A compatibility JSON input seeds discoveries. It is read only.
   Use actual package archive directories for NuGet, never the old reports.
   Use a private disposable report destination such as D:\UAReports.
4. Choose advanced setup. Select scan for existing evidence or restore
   or build for trusted projects requiring new evidence. Start local.
   Select a **separate** persistent data root such as D:\UAData. The
   default is Data beside paths.json. Start with two workers. Review
   effective paths. Short local roots help with Windows path limits.
5. One cold scan is required. Older pointers cannot establish the new
   integrity checks or provide planning snapshots. Compare coverage,
   resolved dependencies, owners, producers, unknowns and Phase 1 before
   delegating. Never use the original baseline as generated storage.
6. Run R. Check summary.json for hits, skips and the effective storage
   directory. Keep the data root. Disposable live reports can be removed
   independently once needed exports, decisions and logs are preserved.
   Do not delete a report with a retained worktree. C is a separate
   historical reader and can still refer to imported report snapshots.
7. Choose T and enter one exact checkout name after a local change.
   Only that repository is refreshed. Other entries are validated
   previous observations. R checks the entire estate. F rescans all.
   E edits one setting and runs after confirmation. Worker count and
   output path changes do not invalidate evidence.

## Native NuGet for trusted checkouts

For NU1101 only on copies, select E, edit build to native-build or
native-restore, or choose either in W advanced. Use Git local to compare
the same working files. Allow network access each run (--online for CLI).
These modes run project code with the operator environment and normal
NuGet cache, including credential providers. Use trusted code only.
The SDK looks up settings from the original checkout at the corresponding
solution/project directory, even for fetched code. No config is copied.
Authenticate first; interactive login is not available. The scanner
remains isolated. Follow logs/<checkout>.log in the current report while
running. Native logs include stage, target, elapsed time, selected progress
and error details including missing package IDs, not raw provider output.

The mode gets a separate evidence store. Workbench feed fields
still control UA catalog discovery, not native restore. To include restored
archives in that catalog, select your actual global packages folder as a
local feed. Use restore or build for the previous isolated behavior.

## Operations and recovery

Each generated estate directory separates scan generations, compatibility
JSON, NuGet packages, ownership and an exclusive run lock. A scan includes
the database, facts, manifest, receipt and project planning inputs. Older
generations and unsuccessful attempts may occupy significant space.
There is no automatic deletion. Preserve data during a run and allow room
for source copies, outputs and parallel build workers. An interrupted
run can leave unreferenced files. Use a new data root for a clean restart
or when archive contents were replaced under an existing version.
F refreshes scans and builds, not the NuGet or compatibility stores.

Use the same Git environment as your terminal. Check and update both
fetch into existing Git metadata after network approval. Only update
with separate confirmation can fast-forward a clean matching checkout.
Online scans see the fetched commit. Local scans include edits. Switching
between modes can create a different cache. Inspect Git-audit.md before
cleanup. No automatic rescue commit or force cleanup is performed.

Exit 3 means partial coverage. Inspect Scope & scans, Absent.csv,
discovery.json and logs. A failed target never silently uses its old
scan. Fix the cause and use T, or R for missing or incompatible caches.
Exit 1 stops execution and 2 indicates a planning error. Rerun W after
a scope location change. Leave #75 on hold and verify all proposed edits.
