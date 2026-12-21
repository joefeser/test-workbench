# Incremental Windows workbench

## From UA-Incremental

1. Let the old run finish. Keep its program, profile, data, logs, reports
   and exports. Extract the new ZIP into a separate short folder on the
   same drive. Never run both against the same estate simultaneously.
2. Retain the original environment overrides. Start.cmd → P first, before
   editing paths. Confirm the existing settings location, DATA root,
   derived estate folder and REPORTS. For example, a saved D:\Working
   override must still show D:\Working. The launcher drive only determines
   defaults. UA_WORKBENCH_HOME locates settings and overrides drive defaults.
   Keep generated storage outside the Windows user profile.
3. The first import needs the original configuration and sidecars.
   P can reconstruct from validated generation pointers without Git. Legacy
   pointers alone cannot prove which checkouts belonged to a complete run.
   Check coverage, exclusions and absence against your last successful run.
   An ambiguous or missing store is a reason to stop and check paths.
   Never use F to locate a missing cache.
4. Run R using the same source mode and consent as the previous installation.
   Preserve the SDK, scanner and hints. A legacy restore lacks the new
   settings digest. Its evidence is retained with a warning and withheld
   from Review. Use T for an exact checkout when its resolution matters.
   Inspect Scope & scans for a signature, receipt or digest mismatch.
   Verify the selected inputs before requesting any repair. A fresh generation
   does not delete the previous database. Compare summary.json, inventory.json,
   Absent.csv and Investigate.csv. Check canonical remote keys against your
   ownership file, particularly where checkout folders have different names.
5. After a complete run, P reopens a digest-checked historical report even
   if repos or disposable reports are unavailable. No settings are reapplied.
   W/E with S saves without analysis, Y persists before work, N cancels.
   Use K for catalog and policy recalculation against retained membership.
   K requires original scope and inputs. Use R to reconcile changed scope.
   K never authorizes Git or a native restore. A feed probe can be incomplete
   even when UA exits successfully. Check UA.log and retry K with consent.
6. A failed or interrupted refresh leaves a durable marker and history.
   P labels the previous report historical and warns about the failed attempt.
   If no complete snapshot exists it stops. Never remove pending markers or
   .ref files to manufacture success. Inspect refresh-history.jsonl, the named
   run directory and logs. Close active workers first. Use T for one known
   failure or R to reconcile multiple attempts. Keep the old store for rollback.
   Use the old program only with its separate pre-upgrade backup.

## Settings and disk layout

Use Start.cmd on C: for C:\UAData\Settings\paths.json, C:\UAData and
C:\UAReports. The old UA_WORKBENCH_HOME override still wins if explicitly set.
Close earlier runs. P reuses retained evidence without contacting remotes.
If prompted, Y moves the matching default AppData estate on the same volume
without deleting old reports. N stops without moving anything. Custom paths
outside the user profile persist. Use a private, writable drive.

R checks Git tips in online modes or hashes local files in local mode.
Unchanged inputs reuse retained resolution, including native builds.
This does not establish current feed contents. K refreshes versions.
Use F only for an intentional estate-wide rebuild. T forces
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
   Windows default is UAData on the launcher drive. Start with two workers. Review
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
solution/project directory, even for fetched code. A checkout/fetched NuGet configuration mismatch
stops that scan. Source NuGet.Config is excluded from copies.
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
