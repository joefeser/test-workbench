# UA Estate Workbench recovery qualification

Private Kit commit 6b24963 on codex/estate-workbench from 646914c.
Original Upgrade Authority 4bb7d3f. TraceMap CLI from 0da5d3e.
ZIP SHA-256 `ae2bde45c582408937e479f1bbab5aca3e14f69d03554660e357a0d8d3f83dbf`.

Tested a clean extraction with spaces on macOS arm64, .NET SDK 10.0.302
and Git 2.53.0. Windows x64 SQLite runtime included. No employer data,
real credentials, live feeds or external Git servers used.

## 130 synthetic repositories

Times are measured wall seconds, including report generation. Other
qualification checks ran concurrently. These small scan-only fixtures
do not predict enterprise build durations.

| Run | Seconds | Scanned | Cached | Peak scanner calls | Skipped |
|---|---:|---:|---:|---:|---:|
| cold | 46.75 | 130 | 0 | 6 | 0 |
| warm | 1.91 | 0 | 130 | 0 | 0 |
| deleted | 1.94 | 0 | 130 | 0 | 0 |
| single | 3.01 | 1 | 129 | 1 | 0 |
| verify | 1.92 | 0 | 130 | 0 | 0 |
| added-version | 1.95 | 0 | 130 | 0 | 0 |
| probe-reuse | 1.95 | 0 | 130 | 0 | 0 |

A six-worker cold run used fresh stores. Warm inventory was byte-identical
both before and after deleting the reports directory. The targeted run
changed one source and reused 129 verified snapshots without checking
their freshness. A subsequent incremental inventory matched it exactly.
Adding Example.Core 3.0.0 to the local feed updated compatibility records.
The next join and probe reused those records with zero new Core probes.

TraceMap build status was {'FailedOrPartial': 66, 'Succeeded': 64}. Scan completion does not imply
successful compilation. The final sample has 130 graph nodes, six observed
phases, 498 direct resolution rows and 61 evidence-only Phase 1 checks.
It proves no production upgrade. A separate three-repository offline
build test covers transitive locks, CI producers and NuGet archive reuse.

## Reference and failure controls

The original scan-estate command ran on two independent synthetic local Git
origins. Comparison normalizes repo identities to folder names. The larger
parity test re-ingests raw facts and compares parsed JSON, using the same
catalog, sidecars and policies. Neither test certifies a real estate.

The SSH transport shim routes native Git to local upload-pack with a test
helper. OpenSSH configuration expansion used a fake alias. Retry injection
interposed an exit-code fixture in a temporary copy. Successful scans used
the real TraceMap process. No test shim is in the ZIP.

### git

    PASS OpenSSH configuration expansion only, strict host checking
    PASS local isolation, SSH shim, helper, consent, cold/warm/change, wrong branch, dirty, dedupe, trunk, stale ref refusal
    PASS same-repository fallback only, divergent checkout preserved
    Parallel fetch metrics {'scanPeak': 1, 'fetchPeak': 2, 'retries': 0, 'seconds': 3.691515}
    PASS bounded native fetch overlap and targeted fetch count

### operator

    PASS custom output on first launch, saved refresh, exclusions, prefix without edge, feed + nested cache, collisions, no input drift, single/children/grouped, long directory length 366

### isolation

    PASS legacy live profile defaults, isolated data roots, isolated estates with identical names, unchanged compatibility seed

### reference

    PASS original UA scan-estate and workbench match 7 declaration tuples across 2 native Git checkouts after folder identity normalization

### parity

    PASS 130 raw scans match projected UA fixture inputs ['build-freshness.v0.json', 'lockfile-rows.v2.json', 'ownership.v0.json', 'package-evidence.v0.json', 'producer-evidence.v0.json', 'repo-frameworks.v0.json', 'repo-structure.v0.json', 'scope.v0.json']
    PASS raw UA graph and upgrade-plan JSON equivalence with identical catalog and policies

### retry

    seed 8.8 3 0 0 0 {'scanPeak': 2, 'fetchPeak': 0, 'retries': 0, 'seconds': 7.029791}
    transient + exhausted 23.9 2 0 1 1 {'scanPeak': 2, 'fetchPeak': 0, 'retries': 3, 'seconds': 22.6973313}
    recover 3.8 1 2 0 0 {'scanPeak': 1, 'fetchPeak': 0, 'retries': 0, 'seconds': 2.5521624}
    missing 1.4 0 2 0 1 {'scanPeak': 0, 'fetchPeak': 0, 'retries': 0, 'seconds': 0.3487505}
    PASS transient failure, retry exhaustion, no stale fallback, scoped recovery and missing assigned checkout

### recovery

    PASS 130 cold, warm, deleted reports, targeted rescan and full reconciliation
    PASS persistent UA discovery of 3.0.0 and reuse

### live

    PASS live discovery, levels, assignments, saved rescan, orphan guard and partial coverage
    PASS explicit producer projects alone reproduce all six levels with evidence-only assignments

### full

    PASS durable NuGet reuse on forced rebuild
    PASS complete scans, restore, build, CI producer, transitive locks, direct-UA parity, stable reuse, change, full refresh, unchanged originals

## Windows and operational limits

Use Migration.md. Start with a small approved subset and two workers.
Validate local Git trust, the actual SSH agent and helper, path length,
file locking, installed targeting packs, feed policy, browser launch and
CSV export on Windows. Inspect every skip and partial build. Test a
disposable clean checkout before enabling fast-forward. No native Windows
execution of this build was available. See Git-audit.md for intentionally
different and outstanding upstream behavior. No claim of full UA parity.
Kit #75 is held. M1 #5 remains open.

The companion Evidence directory contains synthetic snapshots, checks.json
and screenshots. Paths inside those files record the test environment.
