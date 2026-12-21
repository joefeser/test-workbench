# Private UA TraceMap workbench | 21 December 2026

Kit codex/estate-workbench 190c34e, continuing dc5948c. UA 4bb7d3f.
TraceMap CLI built from 0da5d3e3. The complete extractor version listing
matched the retained project-file/0.4.2 scanner. The original scanner
archive itself does not report a source commit. No 1036 promotion.

UA-TraceMap.zip SHA-256
c978db6c42132a39244f197ee63844f11c1c76a9448006cc6fa375faa79b7fc2

## Recovery findings

Reviewed UA ScanEstate.cs, Ingest.cs, scope, ownership, compatibility and
upgrade logic, RUNBOOK.md, UPGRADE-PLAN-DESIGN.md, the succession record,
synthetic scan and ingest scripts and the historical synthetic impact report.
Reviewed historical GLM command and artifact patterns with a restricted
technical-token query. No employer datasets, private estate reports or
retained historical databases were required or opened.

The original scan runner invoked the TraceMap CLI. It wrote index.sqlite
and the original fact stream and manifest together. UA ingested the NDJSON
and manifest. Caching, ownership, CI workflow hints, build freshness and
scope came from the estate loop. Registry and graph read the resulting
fixture. A package delta drives the separate impact plan/report. Broad
upgrades use compatibility discovery, upgrade-plan and update --all-max
in plan mode. Restore, lockfiles and actual build outputs determine which
resolution evidence exists. A static package declaration is insufficient.

The workbench invokes the real scanner and UA commands directly on local
copies. It does not invoke the historical remote-fetching scan-estate loop.
Git network operations are optional. Local HEAD and input fingerprints
are recorded independently. The seven consumed fact types are streamed
unchanged to UA. All other facts remain in the full scan. Direct ingestion
of the same four full public scans produced byte-identical fixture inputs.
The build test also checked direct ingestion parity.

## Executed on macOS arm64 with .NET SDK 10.0.302

| Run | Scanned | Cache hits | Observed result |
| --- | ---: | ---: | --- |
| 130 synthetic checkouts, no prior scans | 130 | 0 | 498 resolution rows, 6 phases, 61 Verify, 0 Review |
| Unchanged repeat | 0 | 130 | Identical inventory.json |
| One stale-lock orphan Update | 1 | 129 | Affected site left Phase 1, 60 Verify |
| Public repositories, no restore | 4 | 0 | 605 declaration facts, 65 graph package IDs, 31 producer rows, 2 phases |
| Public repeat | 0 | 4 | Identical inventory.json |
| Synthetic Git build from clean ZIP | 3 | 0 | 3 direct rows, 1 transitive, 3 producers, 1 Review, 1 Verify |
| Build repeat | 0 | 3 | Identical inventory.json |
| Edited one disposable C# file | 1 | 2 | Only River.Api rescanned |
| Forced full build | 3 | 0 | Fresh scan artifacts for all three |

The 130 synthetic folders have explicit producer sidecars and lack Git
identity. Their known chain explains six phases. A cold run took about
159 seconds here and the warm run about one second. These times are not
estimates for real estates. Separate project and CI producer tests used
fresh Git repositories without producer sidecars. Warehouse.Client came
from its workflow. River.Contracts preceded River.Api. The real build
review proposed External.Transport 1.0.0 to 1.1.0 in synthetic inputs.
A separate offline compiled-package check showed direct and transitive
observations in both lockfiles and .deps.json. Those rows overlap. The
restore-only check produced two lock rows. UA delta planning produced
two affected repositories and two waves in a separate synthetic test.

Public checkouts were AspNetWebStack 6ecc0c49, Newtonsoft.Json 52fa3aef,
serilog f951c20c and serilog-sinks-console 27253be6. All 5,863 source
file paths and SHA-256 values matched after the runs. All four reported
partial semantic/build coverage. Without restore, locks or dependency
outputs there were zero resolution rows, 37 Verify and zero Review.
The public test validates scanning and uncertainty handling. It does not
prove real-world restore coverage. Raw scans used about 6.5 GiB across
these four repositories. Size disk space for your actual inputs.

The ZIP was extracted to a path with spaces and tested without preloaded
scan files. Verified 14 embedded screenshots, one-page quick start in
Chrome print output and a developer CSV identical to the browser download.
Additional checks covered a 366-character directory on macOS, grouped
folders, invalid-path retries, exclusions, cache/feed collisions, nested
NuGet layout, an output path inside an input, and legacy snapshot controls.
Raw counts in UA-TraceMap-Checks use build-0 through build-3 in table order.

## Boundaries and first Windows run

Native Windows, WinGet, network Git, remote feeds, authenticated access and
employer baseline parity are unverified. The package requires SDK 10 and
Git. Use approved storage and trusted projects. Workbench isolation is not
a sandbox for MSBuild code. For enforced offline use isolate the machine.
No remote source was enabled in development. Do not put credentials in
profiles. Private feeds that require credentials need an authorized local
archive source. Git updates are temporary default-branch clones only.

Use W and advanced inputs on a small approved subset. Select restore or
build when lockfiles are absent. Inspect failed scans, direct and transitive
versions, one known CI producer, framework targets, Phase 1 and the exported
CSV. Repeat with R and verify hits before scaling up. Keep prior Report-*
directories. Compare inventory.json by repository, package, framework and
site against independent evidence. Missing packages or unexpected levels
are investigation items. No automatic upgrade, release or execution is
authorized. Kit #75 remains held.
