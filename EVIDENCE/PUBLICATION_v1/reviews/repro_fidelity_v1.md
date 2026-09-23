# Publication supplement replay-fidelity review v1

Verdict: **PASS** for the bounded packaging and replay-fidelity review below. No blocking defect was found. This is an administrative/source-interface review, not a new mathematical proof audit, reconstruction, promotion, or cross-family audit. It does not change any mathematical claim's earned status.

## Exact input boundary

The complete bounded input-hash manifest is `EVIDENCE/PUBLICATION_v1/reviews/repro_fidelity_inputs_v1.json`, SHA256 `db699acb6d977d399c3a76b5388f087da1113f9206bec3119728c918114ed131`. It records every supplement file, every compared original file, the selected archive and its member manifest, each individually compared archive member, the four authoritative finite proof texts, the nonseparated erratum, the earlier reader guide, and the two authorized fresh-replay records. No other candidate, audit, live route, source program, or replay output was an input to this review.

The primary reviewed wrapper is `PROOF/reproducibility/replay.py`. The exact supplement seal is `PROOF/reproducibility/SHA256SUMS.txt`, SHA256 `9f97a93a98f66c1f44305a1fa04c8a88af7d3b1651e74d3afcba60017298d0ec`. Its inventory is `PROOF/reproducibility/provenance/INVENTORY.json`, SHA256 `54088564719be13dab8ad5a773c2c4c9446ef1661ca72aea170a799b3d22ef4e`.

Read-only administrative hashing, source-interface inspection, path/inventory comparison, and archive-member byte comparison were performed. No mathematical program, filter, compiler, or replay was executed by this reviewer. No file in `PROOF` or an original evidence location was written.

## Preserved bytes and complete source/data closure

- All 60 delivered files are accounted for: the seal covers every other delivered file, with no extra file, missing file, or symlink. All 56 inventory entries designated as preserved originals agree byte for byte with their named sources and inventory lengths/hashes.
- All 21 selected-plane archive members agree with the named original archive members and the original member-manifest hashes. The archive itself and original member manifest match the archive-provenance hashes. Thus pruning did not silently substitute newer sources or different reference records.
- The local closure contains both classifiers, their successful runners, both high-cycle plans, the low-cycle plan, the complete orbit program/runner/plan, both complete witness payloads, all orbit members, summaries, successful certificates, and logs. The older high-cycle plan is a declared dependency of the compiler-correction plan; the failed original runner and unrelated postprocessing are unnecessary and omitted.
- The orbit program's only mathematical file inputs are the two classifier witness files generated earlier in the same fresh local directory. Both hardcoded witness hashes and expected record counts are retained. The complete orbit source and references, including the sharp catalogue comparison, are present.
- The nine-seed source is self-contained. Its runner's source and plan inputs are supplied; all five original full-run reference files are included. The platform binary is rebuilt, and its historical digest remains provenance only.
- The selected source closure is exactly the three active source bases, two exact Perl filters, and five transitively quoted skeleton includes. All seven quoted-include edges resolve. The filters retain their replacement-count guards. Older-numbered skeleton sources are required includes, not additional approaches executed by the wrapper.
- The selected references are exactly the eleven filenames in the final check loop of `original_selected_REPLAY_v2.sh`; there is no missing, extra, or renamed comparison target. The outer checker's four file inputs are produced by the preceding cover stage in the fresh scratch tree. No original reference payload is copied into a generated-output location.
- The nonseparated closure is the authoritative `universal_checker_v6.cpp`, its original plan, output, and log. It follows the immutable candidate's C++ mechanism and the erratum's path map. None of the alternate reconstruction's undistributed auxiliaries is falsely claimed to be included or replayed.
- No executable binary, compiled object, bytecode file, historical archive, failed pilot, unrelated checker, candidate proof, or audit record is distributed inside the supplement. The preserved shell script is clearly provenance-only and directed to the new wrapper for this reduced package.

## Wrapper and acceptance fidelity

The wrapper's source copies preserve the original files. For local and nine-seed runners, the adapter replaces only the historical compiler executable/sysroot prefix in compiler-launch argument lists. It leaves mathematical source text, subsequent compiler flags, program arguments, timeouts, assertions, resource limits, and reconciliation functions intact. Actual substitutions are logged separately because the unchanged runners correctly continue to record their historical command lists.

Local builds retain `-std=c++17 -O3 -Wall -Wextra` and assertions; nine seeds retain `-std=c++17 -O3 -pthread`. Selected builds retain the original `-std=c++20 -O3 -DNDEBUG -pthread`, with both original filters applied in order. The nonseparated build is explicitly a new reader command, `-std=c++17 -O3 -Wall -Wextra`, not a falsely attributed historical invocation. The documented internal mathematical caps remain unchanged. New outer/compile/filter caps can cause a failed replay, but cannot permit an incomplete computation to pass.

| Stage | Preserved complete domain and acceptance |
|---|---|
| `local` | All three original runners must succeed and emit `complete`; classifier/orbit assertions remain enabled. Five full deterministic payloads must match byte for byte. The entire orbit summary must match after removal of precisely the two declared input-path strings; no mathematical field is removed. |
| `nine` | The only wrapper invocation is `--mode full`; all original per-seed and per-class reconciliation, recurrence/chromatic checks, safe/unsafe/pending conservation, residual checks, and unique final-record conditions remain operative. The wrapper additionally requires exactly `NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE`, rejecting the original runner's exit-zero incomplete/residual outcomes. The entire deterministic summary is compared. JSONL comparison removes only progress telemetry, record order, and the final elapsed-time field. |
| `selected` | Catalogue, decisive filtered cover, and filtered outer checker run sequentially on fresh outputs. The original source domains and completeness checks are retained, including per-skeleton counts, full class ranges, exact terminal records, zero unsafe totals, and the no-residual witness. Every one of the original eleven reference records is compared byte for byte. |
| `nonseparated` | The same complete C++ checker runs with its original alarm, domain counts, and output locations recreated only in scratch. Both complete output and log must match byte for byte. |

Integrity verification precedes normal replay. Python optimization is rejected, so runner and orbit assertions cannot be disabled through `-O` or `PYTHONOPTIMIZE`. Fresh scratch is required and must lie outside the supplement. Nonzero subprocess returns, timeouts, missing outputs, missing/wrong completion statuses, and reference mismatches raise errors. A stage is appended to `completed_stages` only after its comparisons pass, and the global successful status is assigned only after every requested stage finishes. Failure records preserve the scratch evidence. No incomplete result is promoted to a successful replay by the wrapper.

This assessment is based on code-path inspection, not injected-failure tests. It does not claim protection against malicious source/manifest replacement, filesystem tampering during execution, or untested platforms.

## Authorized fresh replay record

The separately produced `EVIDENCE/PUBLICATION_v1/replay_v1/replay_result.json` and `replay_output_hashes.json` were admitted only after the root reported completion. The result binds the same supplement-manifest hash reviewed here; it records all four requested stages completed, all fourteen wrapper steps returning zero, and `COMPLETE_EXACT_REFERENCE_RECONCILIATION` after approximately 155.667 seconds using the recorded macOS compiler/sysroot. The wrapper's flags and full nine-seed mode in this record agree with the reviewed interface.

This reviewer did not launch that replay and did not independently inspect or re-hash its generated payload tree; the two supplied records are the bounded runtime inputs. The PASS above separately covers the included source/data closure and acceptance logic, rather than being inferred solely from the runtime success string.

## Defects and limits

No packaging or fidelity defect identified. Historical runtime/status/path text inside preserved files remains clearly distinguished from current replay results and mathematical audit status. Cross-platform compilation and correctness of the four finite mathematical reductions are outside this review's scope.
