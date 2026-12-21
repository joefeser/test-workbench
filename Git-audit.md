# Private workbench Git and orchestration audit

Compared with Upgrade Authority 4bb7d3f30cd2af1a6f72af692ba66ae5bea60fd1.
The packaged UA engine remains unchanged. EstateGit.cs adapts the original
source where the workbench needs to control Git separately from ingestion.

## What changed

The regression applied the NuGet HTTPS validator to Git and replaced fetch
with ls-remote and a clone in the scanner's empty profile. That bypassed
SSH aliases, agent configuration and credential helpers. The fix removes
that path. Only native online Git inherits the operator's Git environment.
The scanner, build and local Git mirror keep their isolated profile.

* ScanEstate.cs 248–270, 349–375 and 1264–1322, Ingest.cs 61–69.
  Fetch origin by name. Without origin require one remote. On failure
  try only a configured alternate matching host and case-sensitive path.
  User names are transport details. Host aliases are passed to Git without
  resolving them into another hostname. Deduplication folds supported transports by host and case-sensitive
  path without expanding aliases. T reserves the exact target first.
  Otherwise the first checkout in ordinal name order wins,
  even on failure. Duplicate checkouts appear as skipped, making coverage
  partial. Local working files remain separate because edits can differ.
* Push.cs 321–351. Native noninteractive Git, existing helper and SSH
  configuration, 120-second timeout per command. No raw Git stderr in
  reports. No host trust overrides. Pre-establish trust and sign in using
  normal approved Git procedures. Use trusted repositories and Git config.
  Native hooks, filters, submodules, helper programs and configured URL
  rewrites can run or contact endpoints during online operations.
* ScanEstate.cs 396–434 and 640–660. Choose fetched main then dev, or
  override trunk. Require a matching FETCH_HEAD branch and tracking SHA.
  Pin that commit for both detached checkout and optional ff-only merge.
  Require attached matching clean branch, no recognized operation underway,
  verifiable ancestry, no autostash or ignored-file overwrite. A refused
  update leaves analysis on the fetched tree. The workbench always uses a
  detached satellite online, with bounded add retries, then copies inputs
  again for TraceMap. No rescue commits, resets, branch switches in the
  original, force removal, global worktree pruning or pushes.

## Capability comparison with ScanEstate.Run

The private workbench adapts the orchestration where upstream can mutate
checkouts. It does not invoke Run wholesale. UaScope.cs uses the pinned
scope source. UA ownership, ingest, registry, graph, plan, report,
discover-max, upgrade-plan and update --all-max run in the pinned engine.

| Original capability | Status and implementation |
|---|---|
| Root eligibility, Git and TraceMap preflight | Adapted. Local also accepts non-Git projects with unknown identity. Single, children and grouped layouts. Reject linked roots, ambiguous names and unusable inputs. |
| Include/exclude scope, plain list, snapshot | Restored with UA Scope.LoadForCli and IsInScope before dispatch. Exact ordinal scope names. Additional wizard exclusions ignore case. |
| Origin, sole remote, alternate transport, first checkout and fetch timeout | Restored as above. Parallel numbered local checks precede deterministic reservation. Duplicate checkouts are reported as skipped. |
| Parallel prefetch and scan (lines 272–305, 626–871) | Restored bounded Parallel.Invoke, default 2, allowed 1–64. A worker fetches then scans its checkout. No separate estate-wide fetch barrier. Sorted coverage, UA consumes the completed set. |
| Trunk override, main then dev, stale checks | Restored online with additional fetched-branch verification. No last-known trunk mode or allow-stale waiver. Local explicitly captures working files. |
| Update, safe pull and never-pull | Adapted. Separate online and fast-forward consent each time. No dirty rescue, automatic commits or switching operator branches. |
| Detached and always-worktree, retries and cleanup | Adapted. All online scans use detached worktrees and existing Git objects. Fixed under report/trees. No arbitrary worktree root, force removal, broad prune or orphan sweep. |
| DefaultRunner, excludes, CI, hints and deps | Actual TraceMap CLI and full raw evidence. Fixed copy exclusions replace custom extractor excludes. CI and dependency indexing depend on workflows, hints and files. No independent override switches. Nested projects, submodules and sibling imports may be absent. |
| Build and output freshness | Build or restore on isolated inputs. Pre-existing deps marked stale. F is required to force local rebuild. No UA metadata-only freshness shortcut. Native restores verify configuration and resolved package inputs. |
| Scan identity, key and cache installation | Source fingerprints, Git identity, SDK and extractor versions, binary hashes, hints, configuration and archive roster. Verified generations and replaceable pointers. No DLL-only fallback when version discovery fails. Local scans use checkout identity. Online UA projections add a sanitized host/path key when available. Raw TraceMap output is retained. |
| Retry, worker faults, partial or empty estate | Restored 5 and 15 second delays on nonzero scanner exits. Per-repository logs. Invalid scans excluded. Unexpected worker faults stop execution. Zero accepted scans stop with discovery ledger. Partial returns 3. |
| Single rescan and full cache merge (952–1066) | Restored T or --rescan-only. Only target refreshes. Other discovered in-scope checkouts use validated prior evidence and saved planning files. No assumption of current freshness. Missing or incompatible evidence is reported. An explicit eligible target wins over alternate checkouts. |
| Producer bootstrap, consumer evidence and publication | Actual UA ingest merges supplied sidecar and PackageProduced facts. Explicit external IDs optional. Unknown publication stays unknown. No automatic external classification from delta alone. |
| Ownership init, update and assignment retention | Native ownership init/update. Existing authority file takes precedence. New assignments default unassigned without explicit team. Persist generated assignments. Browser delegation is a CSV export, separate from UA ownership. |
| Archived annotation and mirror mapping | Existing UA JSON supplied to ingestion. Scope uses checkout names. Online ownership can use host/path keys. No archive list conversion or general checkout-to-remote key translator. Verify aliases and external ownership IDs. |
| Delta and no-delta, chain and stale output removal | Existing delta.json drives UA plan and report. Separate report directories isolate stale outputs. No inline delta creation. No delta required for registry, graph and upgrade planning. |
| Manifest, skip reasons, absence reconciliation, timings | discovery.json, summary.json, Coverage.csv and Absent.csv replace the original manifest layout. Assigned failures and missing folders retain reasons. Deliberate exclusions are separate. No retirement inferred. No identical legacy CLI footer or scan-estate.v1 writer. |
| Scanner injection and regression harness | Disposable test harness only. No runtime scanner replacement option. |

Kit #75 remains held, including stale lockfile and orphan Update evidence.
M1 #5 remains outstanding.

## Recovery

Avoid concurrent Git operations. Online fetch writes Git metadata even
in check mode. Worktree registration is temporary. Inspect git-actions.jsonl
for pre-update and result records even if a later build fails. Compare
before, current and tip with git status and git log. An interrupted update
requires inspection before retry. Never reset the checkout to undo a run.
For a retained satellite inspect git worktree list and git -C PATH status.
Preserve any work, then use git worktree remove PATH from the matching
checkout only when clean. Do not delete the report directory first.
Fix failed authentication in a normal terminal and rerun. R rechecks tips.
