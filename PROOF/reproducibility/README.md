# Reproduce the finite certificates

This supplement contains the exact computational sources and original successful evidence used by the manuscript's four finite components. All original source, runner, plan, output, and certificate bytes are preserved. `provenance/INVENTORY.json` binds every original file to its source, stage, and SHA256. `SHA256SUMS.txt` covers every supplied file except itself. No binary or historical archive is distributed.

The computations support the domain reductions proved in the manuscript. Successful replay alone does not establish domain coverage or advance an audit status. Historical status words in original evidence describe the original runs; the publication's current mathematical status is stated in the manuscript.

## Requirements and commands

Use Python `3.10` or newer with assertions enabled, a POSIX system, and GCC or Clang supporting C++17, C++20, and `__int128`. Python imports are from the standard library. Perl is required for selected-plane source generation. The selected and nonseparated sources use POSIX `alarm`; the nine-seed runner uses Python `resource`. Windows without a POSIX environment is unsupported.

From `PROOF`, verify integrity without executing mathematical programs:

```sh
unset PYTHONOPTIMIZE
python3 reproducibility/replay.py verify
```

Run all stages in a **new, nonexistent** directory outside the supplement:

```sh
python3 reproducibility/replay.py run --stage all --scratch /tmp/levine-replay-001
```

Or run them separately, choosing a new directory each time:

```sh
python3 reproducibility/replay.py run --stage local --scratch /tmp/levine-local-001
python3 reproducibility/replay.py run --stage nine --scratch /tmp/levine-nine-001
python3 reproducibility/replay.py run --stage selected --scratch /tmp/levine-selected-001
python3 reproducibility/replay.py run --stage nonseparated --scratch /tmp/levine-nonseparated-001
```

`--cxx clang++` or `--cxx g++` selects one compiler executable; `CXX` sets the default. Additional compiler flags are deliberately not accepted. On macOS the active SDK is obtained using `xcrun`; `--sdk` can select another sysroot. For example:

```sh
python3 reproducibility/replay.py run --stage local --scratch /tmp/levine-local-002 --cxx clang++
```

Successful runs end with `COMPLETE_EXACT_REFERENCE_RECONCILIATION`. Scratch contains `replay_result.json`, `replay_output_hashes.json`, step logs, new binaries, generated source, original-runner certificates, and regenerated outputs. It is preserved on success and failure. Originals and existing scratch directories are never overwritten. Any timeout, incomplete seed, output mismatch, or nonzero subprocess exit fails the stage.

## Coverage and exact acceptance

| Stage | Original sources | Original references | Required acceptance |
|---|---|---|---|
| `local` | `sources/local/` | `references/local/` | Both classifiers and complete orbit program finish; original assertions pass; five payloads match byte for byte; orbit summary matches except two input paths. |
| `nine` | `sources/nine/` | `references/nine/` | Full nine-seed certificate completes; original reconciliation passes every seed and all class counts; deterministic summary and records match. |
| `selected` | `sources/selected/` | `references/selected/` | Catalogue, filtered decisive cover, and filtered outer checker complete in order; all eleven deterministic records match byte for byte. |
| `nonseparated` | `sources/nonseparated/` | `references/nonseparated/` | Original C++ checker completes; output and log both match byte for byte. |

Local evidence includes every classifier witness, every explicit labelled orbit member, complete summaries, original certificates, and logs. Expected witness counts are \(1001\) and \(336\). The orbit program checks the original witness hashes and its entire catalogue, including \(3920\) sharp labelled partitions. The wrapper compares the complete orbit summary, ignoring precisely `inputs.W4.path` and `inputs.W5.path`; all remaining fields and the member payload must match.

Nine-seed references are `output.jsonl`, `summary.json`, `certificate.json`, `math.log`, and `compile.log`. The unchanged runner's `reconcile` checks seed identities; all \(24\) class-count entries per seed; recurrence versus chromatic-polynomial totals; conservation of safe, unsafe, and pending counts; residual statuses; and the unique exact end record. Because its historical exit-zero policy also admits incomplete runs, `replay.py` additionally requires `NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE`. It compares the entire deterministic summary and all output records, ignoring only record ordering, progress telemetry, and the final elapsed-time field. A pilot, class-restricted domain, pending seed, or residual cannot pass.

The selected-plane archive is pruned to the following active source closure:

- `wave19_catalog_probe_v3.cpp`;
- `wave19_uniform_edge_cover_v2.cpp` and `wave19_uniform_edge_cover_v3_filter.pl`;
- `wave19_independent_outer_check_v1.cpp` and `wave19_independent_outer_check_v2_filter.pl`;
- the quoted include chain `wave7_four_sharp_skeleton_v1.cpp`, `wave6_five_sharp_skeleton_v1.cpp`, `wave6_six_sharp_skeleton_v1.cpp`, `wave5_seven_sharp_skeleton_v2.cpp`, and `wave5_seven_sharp_skeleton_v1.cpp`.

Both exact Perl filters generate the active translation units only in scratch. Older-numbered skeleton sources are required includes. The eleven references are exactly those checked by the original replay: catalogue output/log/certificate, decisive cover output/log/certificate/witness/per-skeleton certificate, and outer-check output/log/certificate. The original archive and member-manifest hashes plus all selected member hashes are in `provenance/INVENTORY.json`. `provenance/original_selected_REPLAY_v2.sh` preserves the original acceptance protocol; use `replay.py` for this reduced package. Unused historical programs, archives, binaries, candidate proofs, audits, and unrelated inventories are omitted.

The nonseparated program `universal_checker_v6.cpp` is the manuscript's authoritative checker. Its original output records \(2187\) signed vectors and \(65{,}766{,}991\) loopless endpoint partitions with complete rank counts. The wrapper regenerates both `reference.out` and `reference.log`. No alternate historical reconstruction or undistributed auxiliary program is substituted.

## Runtime budgets

Recorded times describe the original machine, not predictions. Compilation and mathematical limits are separate. Outer allowances catch a hung interpreter without relaxing internal limits.

| Component | Recorded original mathematical time | Preserved internal limits | Outer wrapper allowance |
|---|---|---|---|
| High-cycle classifier | `0.517101` seconds | Compile `120`; math `600` seconds | `750` seconds total |
| Low-cycle classifier | `1.824448` seconds | Compile `120`; math `600` seconds | `750` seconds total |
| Complete orbits | `0.459767` seconds | Math `120` seconds | `150` seconds total |
| All nine seeds | `41.745717` subprocess seconds | Compile `120`; source full cap `1500`; runner math cap `1560` seconds | `1710` seconds total |
| Selected catalogue | No observed time admitted | Compile `120`; source alarm `300` seconds | Math `330` seconds |
| Selected cover | No observed time admitted | Compile `120`; source alarm `900` seconds | Math `930` seconds |
| Selected outer checker | No observed time admitted | Compile `120`; source alarm `600` seconds | Math `630` seconds |
| Nonseparated checker | Original estimate below `300` seconds including build; not measured | Compile `120`; source alarm `900` seconds | Math `930` seconds |

Each Perl filter has a `30` second limit. The nine-seed runner retains its original child resource limits and source node/lookup/update bounds. Full sequential timeout allowances are much longer than the observed short stages; review these budgets before running all stages.

## Compiler administration and preservation

Local sources retain `-std=c++17 -O3 -Wall -Wextra` and enabled assertions. Nine seeds retain `-std=c++17 -O3 -pthread`. Selected planes retain the original `-std=c++20 -O3 -DNDEBUG -pthread`; that original protocol differs from the local assertion policy. The nonseparated reader build uses `-std=c++17 -O3 -Wall -Wextra`; its admitted plan did not specify an original compiler command.

The byte-preserved local/nine runners contain historical macOS compiler paths. The new wrapper executes those exact files through `runpy` and intercepts only compiler-launch argument lists, substituting the selected executable and sysroot. Source bytes, mathematical arguments, timeout settings, runner assertions, and reconciliation functions are unchanged. Every changed command is recorded in scratch `compiler_adaptations.jsonl`. Original runners still write their original command lists to fresh certificates; the adaptation record gives the actual compiler invocation.

Historical paths, status text, and binary hashes embedded in original evidence remain provenance. Fresh certificate bytes can differ because paths, times, compilers, logs, and rebuilt binary hashes differ. All original certificates remain unchanged; new certificates are kept in scratch. Exact mathematical payloads are compared by the rules above. A source that fails to compile or yields different results fails the replay; portability to another operating system requires an actual successful replay there.

Preparation performed administrative source selection, safe extraction, hashing, and wrapper construction only. Mathematical replays were not executed during preparation. Any subsequent publication replay record is separate from these original references.
