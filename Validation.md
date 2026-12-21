# Estate Workbench private qualification

Implementation 4cf3ae3c44472b712241a215ff8327511fed68e9 on codex/estate-workbench.
Checkpoint 1678bff preserves the incoming changes on 6b24963. No network
Git remotes, employee checkouts, operator profiles or production stores were used.
The remote package failure test uses a closed loopback port. All workloads
were disposable. The Git tests use local repositories and a transport shim.

## What to do on Windows

Let the current run finish. Follow Migration.md with the original profile.
Start with P. Check the printed data root and effective estate before R.
A missing context means historical resolution only. Verify individual
repositories with T as needed. Keep #75 held. No upgrade is authorized.

## Six high findings

Each symptom was first reproduced on the original UA-Incremental.zip
(SHA-256 71425b54525c38ef051792b67150f6a7f39fc3ef44ee0cc897b852c6671e652b).
corrections-checks.py covers H1 and H3–H6. catalog-checks.py covers H2.
Give each test the extracted package directory. Add --before only when
running against the prior ZIP in a fresh disposable profile.

| Finding | Disposition and observed result |
|---|---|
| H1 Native cache | Corrected. A checkout NuGet.Config edit formerly hit the cache. Now it scans one checkout. native-adoption-checks.py verifies ancestor changes, a warm hit, an old restore flagged for verification, targeted recovery and retained original SQLite. FullScan.Context digests configuration, selected restore inputs and resolved archive evidence. Credentials are never copied into the receipt. |
| H2 Catalog | Corrected. A failed per-package probe formerly suppressed the next probe. UA can return zero with failed packages. The next eligible online run now retries and incomplete probes are flagged. K picked up External.Transport 3.0.0 with zero scans, then recopied zero archives. |
| H3 Duplicate origins | Corrected. T Z-Other formerly lost to the alphabetically first checkout. The target was actually scanned. Alternates remain visible as skipped. No forced checkout or merge. |
| H4 Unsafe ordering | Corrected for observed evidence gaps. Removing River.Contracts formerly put River.Api in Phase 1. It now appears in Investigate with zero Phase 1 assignments. Unknown ordering propagates downstream. Phase1-Upgrades and Phase1-Evidence separate Review from Verify. Unknown external classifications still require investigation. |
| H5 Ownership | Corrected. Warehouse.Sync formerly disappeared when its checkout went away and a seed was supplied. It remains in Absent.csv. An explicit team mismatch stops before scanning. Seed entries take precedence and accumulated entries for other identities survive. |
| H6 Interrupted refresh | Corrected. Terminating a forced refresh after scanner start formerly allowed an unqualified replay. P now warns on the historical snapshot or stops. T recovered the failed checkout. retry-checks.py also injected transient and exhausted failures, observed three retries in total, excluded the failed projection, then scanned one and reused two. |

## Medium coverage

The original numbered medium text was unavailable in this session.
M01–M12 below are a working crosswalk to the requested behaviors.
Use the behavior and test name to reconcile a differently numbered audit.

| Item | Disposition and evidence |
|---|---|
| M01 Settings | W/E save before analysis, cancel without committing changes, and reload. isolation-checks.py passed save-only, cancellation and failed analysis. The guide shows W and E using two and three workers respectively. |
| M02 Storage | storage-checks.py passed opt-in migration, decline and reuse in a simulated drive layout. The settings locator is separate from the custom data root. Windows profile redirection remains unverified natively. |
| M03 P | adoption-checks.py removed reports and moved the whole input tree aside. Replay reported 130 cached, zero scanned and made zero Git calls. Initial legacy import still requires saved configuration and relevant sidecars. |
| M04 R | recovery-checks.py reused 130 on both warm runs. native-checks.py verified both native modes and sanitized failure output. Local contents and stored hashes are still checked. Online R checks remote freshness and can probe the catalog. |
| M05 T | One scan, 129 retained. A following full reconciliation without forcing scans produced identical inventory. git-checks.py measured one fetch for the selected checkout. Others retain unchecked freshness. |
| M06 F | full-checks.py forced three fresh generations with existing package timestamps preserved. K and R discovered new versions without F. |
| M07 Planning settings | adoption-checks.py changed parallelism, output, master policy path and external classification. The 130 original database inodes were unchanged. Ownership mismatch intentionally fails closed. |
| M08 Archives | catalog-checks.py found 3.0.0 then zero archive copies. Conflicting same-name sources are rejected. Workbench may still read archive bytes to check integrity. |
| M09 Provenance | Full manifests and facts remain in scan generations. Online projections restore a sanitized host/path identity where available. Local mode retains checkout names. Explicit mirrors still matter across aliases. reference-checks.py matched seven original scan-estate declaration tuples on two Git checkouts after folder normalization. |
| M10 Progress | Numbered Git preflight, checkout progress and stage heartbeats. native-checks.py verified progress, NU1101 diagnosis and suppression of the synthetic private source label. Git progress order can vary. |
| M11 Bounded work | Six concurrent scanners at a limit of six, two overlapping fetches at a limit of two. Reservation is deterministic. Git checks covered opt-in fast-forward, dirty and divergent trees, stale refs, alternate transport, helper and SSH alias handling. |
| M12 Recovery and parity | Old ZIP seeded 130 databases. Adoption reused all 130. parity-checks.py matched eight fixture inputs, graph and upgrade-plan JSON against the original UA engine reading full synthetic facts. Missing assignments and partial coverage remain explicit. |

## Mac run measurements

macOS 27.0.1 arm64, .NET SDK 10.0.302, runtime 10.0.10, Git 2.53.0.
Elapsed times include process startup under concurrent regression workloads.
The 130-project synthetic estate uses scan mode. Native restore/build and
real Git behavior were exercised separately on smaller local fixtures.

| Operation | New scans | Reused | Seconds |
|---|---:|---:|---:|
| Cold | 130 | 0 | 64.23 |
| Warm | 0 | 130 | 3.48 |
| Reports deleted | 0 | 130 | 3.18 |
| T after editing Repo001 | 1 | 129 | 4.39 |
| R after T | 0 | 130 | 2.76 |
| New catalog version | 0 | 130 | 2.67 |
| Repeat catalog discovery | 0 | 130 | 2.88 |

Additional checks passed for the legacy synthetic snapshot fixture, stale
orphan Update, central pins, cycle detection, single and grouped layouts,
a 366-character Mac path, exclusions and untouched source files. The live
suite also tested producer projects without sidecars. The 16 guide images
show actual Mac console transcripts and offline Chrome. Jordan Lee's
export contained one Review row and excluded Verify.

## Limits

Native Windows execution, Git Credential Manager, enterprise SSH agents,
private NuGet providers, proxy or certificate policy, Windows path limits,
AppData ACLs, file locking, real network latency and the 146 actual checkouts
remain unverified. Use approved local tools to verify those before relying
on results. A configuration digest cannot establish every dynamic MSBuild
import, changed external provider, floating resolution or unpublished
package. R and K do not prove a new restore occurred. Use T for an affected
checkout. K uses the configured catalog, not native NuGet authentication.
When a package changes bytes at an existing version, preserve the store and
investigate before using a fresh isolated root. No automatic cleanup of
historical databases, no authority change and no resolution of Kit #75.
