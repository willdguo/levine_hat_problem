# Reader guide to the base proof and evidence collection — draft version 2

Status: **candidate** preparation. This version supersedes the retained guide v1 only for reader instructions; `BASE_GUIDE_CORRECTION_v1.md` records the exact administrative correction. This collection supplies complete proof texts and their existing computational source/evidence packages. It is a base collection, not a proof of the campaign target. The connected all-low proof and final assembly are intentionally absent pending their separate cadences. No mathematical program, compiler, filter, checker, or replay was executed while preparing this collection.

Every copied source artifact preserves its exact original bytes and repository-relative path. In particular, immutable documents may retain historical candidate headers. The status map below reports only the root's supplied preparation-time bindings; it is not a fresh verification or replacement promotion record. All six incidence lemmas are now **promoted**, as supplied by the root before this guide was frozen. The clique-probability update is bound by the root to `AUDITS/INC_CLIQUE_PROBABILITY_v1/PROMOTION_RECORD_v1.md`, SHA256 `37cd969df16d4d78849f645ebdfe5bb99aeb24aadd22b13c6b4a42476bc89fea`; that audit record was not opened or copied in this administrative build. A final distribution must bind the complete final proof separately.

## Start here

Read `STATEMENT.md` first. It fixes the thirty labelled tokens, original shared class bits, all sixteen rows, actual hyperplane restrictions, sharpness and the exact requested result. No source's older conventions replace it. The target is
\[
A_4(\pi)\leq\frac{171}{16}
\]
for every none-sharp all-separated partition. The intended final assembly additionally establishes the unrestricted matching optimum and
\[
V_2\leq\frac{57}{160}.
\]
Those global conclusions are not claimed by this base collection.

Read the modules in the following order. Each row contains the full proof and its exact claim contract, not merely a theorem statement. The six incidence modules in the last six rows are independent analytic ingredients to be used by the forthcoming all-low proof; reading them does not replace that missing assembly.

| Order | Full proof | Exact contract | Purpose | Root-supplied status |
|---:|---|---|---|---|
| 1 | `CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | Exact convex reduction to connected separated class graphs. | independently audited |
| 2 | `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md` | `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md` | Exhaustive local catalogue above score five, literal seed identities and sharp-set equality. | promoted |
| 3 | `CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md` | Every separated extension of each of the nine fixed ordered seeds. | promoted |
| 4 | `PROOF_WEAK/propositions/P-SELECTED-ONE-001/CANDIDATE_PROOF_v2.md` | `PROOF_WEAK/propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md` | Selected sharp-catalogue-plane case. | independently audited |
| 5 | `PROOF_WEAK/propositions/P-SLE14-001/CANDIDATE_PROOF_v1.md` | `PROOF_WEAK/propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md` | Every non-all-separated partition. Read the adjacent `ERRATA_AND_PATH_MAP.md` with it. | independently audited |
| 6 | `CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | Analytic matching six-class construction; no search output is a premise. | independently audited |
| 7 | `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md` | Complete measurable-game balanced-matrix inequality. | promoted |
| 8 | `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CANDIDATE_PROOF.md` | `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md` | Punctured-frequency triangle-event union bounds. | promoted |
| 9 | `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md` | Sparse high-rank support bound, allowing the specified doubled pair. | promoted |
| 10 | `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md` | Rank-nine tree support bound. | promoted |
| 11 | `CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md` | Dense/multiplicity support bound. | promoted |
| 12 | `CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md` | Clique-count bounds for the specified small connected simple graphs. | promoted |
| 13 | `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md` | `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md` | Original-bit probability estimates in terms of the clique count. | promoted |

The nine analytic modules in this table, including component averaging, attainment and the balanced-matrix theorem, declare no external mathematical dependency or computational evidence premise. Their arguments and any finite tables occur in the full proof texts included here. References to authoring-input manifests in those texts describe provenance, not additional mathematical hypotheses; those search/audit histories are not part of this reader surface.

The old nonseparated proof contains five carriage-return encoding defects where `\rho` was intended. Its accompanying erratum identifies the exact byte positions and preserves the original digest. Read those five tokens as \(\rho\); do not normalize or overwrite the immutable source. This collection intentionally uses that proof's complete C++ certificate surface. It does not substitute the clean reconstruction, whose different mechanism refers to five auxiliary files not distributed by the source package.

## How the completed computational evidence supports the prose proofs

The source files explain what was computed; the proof texts establish the domain coverage and reductions. The existing completed outputs and certificates are copied here for inspection and reproduction. Administrative copying and hash agreement do not themselves verify the algorithms or theorem claims.

| Stage | Sources and runner | Complete reference evidence | Recorded original mathematical runtime and limits |
|---|---|---|---|
| High-cycle local classification | `EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_classifier_v1.cpp`; `W4_high_cycle_runner_v2.py` in the same directory | `W4_high_cycle_witnesses_v2.jsonl`, `W4_high_cycle_summary_v2.json`, `W4_high_cycle_certificate_v2.json`, `W4_high_cycle_run_v2.log` | Approximately `0.517101` seconds; compile cap `120` seconds, mathematical cap `600` seconds. |
| Low-cycle local classification | `EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_classifier_v1.cpp`; `W5_low_cycle_runner_v1.py` | `W5_low_cycle_witnesses_v1.jsonl`, `W5_low_cycle_summary_v1.json`, `W5_low_cycle_certificate_v1.json`, `W5_low_cycle_run_v1.log` | Approximately `1.824448` seconds; compile cap `120` seconds, mathematical cap `600` seconds. |
| Complete local orbit decomposition | `EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbits_v1.py`; `W5_complete_local_orbits_runner_v1.py` | `W5_complete_local_orbit_members_v1.jsonl`, `W5_complete_local_orbit_summary_v1.json`, `W5_complete_local_orbits_certificate_v1.json`, `W5_complete_local_orbits_run_v1.log` | Approximately `0.459767` seconds; cap `120` seconds. |
| Nine fixed-seed extensions | `EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_extension_v1.cpp`; `W3_nine_seed_runner_v1.py`, mode `full` | Complete `W3_nine_seed_full_v1/output.jsonl`, `summary.json`, `certificate.json`, and both logs | Source `41.552998` seconds; subprocess `41.745717` seconds. Compile cap `120` seconds; internal full cap `1500` seconds; runner mathematical cap `1560` seconds. |
| Selected sharp-plane extensions | Complete unchanged `PROOF_WEAK/propositions/P-SELECTED-ONE-001` package, with `EVIDENCE_ARCHIVE_v2.tar` and `REPLAY_v2.sh` | Catalogue, decisive cover and outer-check records inside the archive, all named in its member manifest | No measured elapsed time was admitted in this intake. Source alarms are respectively `300`, `900`, `600` seconds. The original replay shell wrapper does not separately enforce the historical outer timeout labels. |
| Non-all-separated finite local lemma | `PROOF_WEAK/propositions/P-SLE14-001/evidence/universal_checker_v6.cpp` | Adjacent `reference.out`, `reference.log`, and `RUN_PLAN_v6.md` | The plan estimates under `300` seconds including build; this is an estimate, not an observed runtime. Source alarm `900` seconds. |

Historical runtimes are not promises for another machine. The local source/output and complete-orbit evidence chain is independent of the nine-seed traversal. Both must be retained. The high-cycle W4 successful certificate has no plan or binary digest fields; its plans are separately pinned. No missing field has been silently added. The nine-seed original platform executable is omitted from this base because the exact source is included; its recorded binary digest remains unchanged in the original certificate.

## Runtime requirements observed in the existing files

The unchanged local classifier wrappers require macOS Command Line Tools at `/Library/Developer/CommandLineTools/usr/bin/clang++` and SDK `/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk`. They compile using `-std=c++17 -O3 -Wall -Wextra` and explicit `-isysroot`; assertions stay enabled. The nine-seed wrapper invokes `/usr/bin/xcrun --sdk macosx clang++ -std=c++17 -O3 -pthread` and uses Python's POSIX `resource` module. Its C++ source uses the compiler extension `unsigned __int128`. Use ordinary Python `3.9` or newer, without `-O` or `PYTHONOPTIMIZE`, because the existing runners and orbit source contain required assertions. The Python imports are from the standard library; no scientific package is required by these replay surfaces.

The selected-plane wrapper accepts the compiler through `CXX`, defaulting to `c++`, and uses `-std=c++20 -O3 -DNDEBUG -pthread` exactly as recorded. Its sources require a POSIX environment, `unistd.h`/`alarm`, and compiler support for signed/unsigned `__int128`. Its shell wrapper additionally uses `sh`, `tar`, `shasum`, `awk`, `mktemp` and Perl. Preserve its actual flags and filters; do not apply the local classifier's assertion policy to this different archived wrapper.

The nonseparated C++ source has only standard/POSIX includes and uses `unistd.h`/`alarm`. A C++17 POSIX build command is supplied below as a new reader instruction; the admitted plan does not specify an original compiler command, and no compilation was attempted here. No cross-platform compiler adaptation or portability check is claimed by this guide. On machines without the exact macOS tools, the unchanged local and nine-seed wrappers need a separately documented port; this guide does not silently edit their source bytes.

## Integrity and fresh scratch project

The commands in this guide are instructions for a future reader, not a record of commands run during preparation. Set `LEVINE_READER_BASE` to the absolute path of this `BASE_v1` directory. First check the delivered bytes without running a mathematical program:

```sh
set -eu
unset PYTHONOPTIMIZE
export LEVINE_READER_BASE="/absolute/path/to/BASE_v1"
(cd "$LEVINE_READER_BASE" && shasum -a 256 -c SHA256SUMS_v2.txt)
```

`SHA256SUMS_v2.txt` covers every delivered base file except itself. `ORIGINAL_SOURCE_MANIFEST_v1.sha256` lists exactly the original byte-exact copies; it is also covered by the full manifest. `BUILD_RECEIPT_v1.json` records the bounded administrative inputs and source hashes. These records establish integrity, not mathematical correctness.

Create a new scratch project and remove only the copied generated outputs that the immutable runners otherwise refuse to overwrite. The original base and original project remain read-only inputs. This setup preserves every runner's repository-relative source and output path:

```sh
export LEVINE_READER_REPLAY="$(mktemp -d "${TMPDIR:-/tmp}/levine-reader-replay.XXXXXX")"
python3 - <<'PY'
import os
import shutil
from pathlib import Path

base = Path(os.environ["LEVINE_READER_BASE"]).resolve(strict=True)
scratch = Path(os.environ["LEVINE_READER_REPLAY"]).resolve(strict=True)
project = scratch / "project"
assert not project.exists()
assert not scratch.is_relative_to(base)
shutil.copytree(base, project)
local = project / "EVIDENCE/LOCAL_STRUCTURE"
regenerated = [
    "W4_high_cycle_classifier_v2.bin", "W4_high_cycle_witnesses_v2.jsonl",
    "W4_high_cycle_summary_v2.json", "W4_high_cycle_run_v2.log",
    "W4_high_cycle_certificate_v2.json", "W5_low_cycle_classifier_v1.bin",
    "W5_low_cycle_witnesses_v1.jsonl", "W5_low_cycle_summary_v1.json",
    "W5_low_cycle_run_v1.log", "W5_low_cycle_certificate_v1.json",
    "W5_complete_local_orbit_summary_v1.json",
    "W5_complete_local_orbit_members_v1.jsonl",
    "W5_complete_local_orbits_run_v1.log",
    "W5_complete_local_orbits_certificate_v1.json",
]
for name in regenerated:
    path = local / name
    if path.exists():
        path.unlink()
shutil.rmtree(project / "EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1")
(project / "EVIDENCE/R-WALSH-MAX").mkdir(parents=True, exist_ok=False)
print(project)
PY
cd "$LEVINE_READER_REPLAY/project"
```

Do not run the no-overwrite wrappers directly in the immutable base or original campaign. All later commands assume the scratch project is the working directory. Its copied full manifest will no longer match after regeneration; retain `LEVINE_READER_BASE` as the unchanged reference.

## Replay the local catalogue in dependency order

The two classifiers are separate complete branches. The orbit program consumes their witness files and checks their original recorded hashes. Run the unchanged sources through their existing wrappers:

```sh
python3 EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_runner_v2.py </dev/null
python3 EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_runner_v1.py </dev/null
python3 EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbits_runner_v1.py </dev/null
```

Every wrapper must exit successfully and report `status: complete`. Compare the five path-independent mathematical payloads with the originals:

```sh
for name in \
  W4_high_cycle_witnesses_v2.jsonl \
  W4_high_cycle_summary_v2.json \
  W5_low_cycle_witnesses_v1.jsonl \
  W5_low_cycle_summary_v1.json \
  W5_complete_local_orbit_members_v1.jsonl
do
  cmp "EVIDENCE/LOCAL_STRUCTURE/$name" \
      "$LEVINE_READER_BASE/EVIDENCE/LOCAL_STRUCTURE/$name"
done
```

The complete-orbit summary also records absolute filenames at `inputs.W4.path` and `inputs.W5.path`, so its bytes necessarily change in a fresh scratch tree. Preserve the complete new summary. When comparing it with the original, account for precisely those two path strings; all other fields, including mathematical counts, orbit records and the member digest, should agree. The original orbit source already checks its two witness hashes and its complete mathematical output conditions. Do not treat the expected path-only difference as a failed computation or overwrite either summary.

New run certificates contain different paths and timings, and may contain a different rebuilt binary digest. Preserve them as new replay evidence; do not overwrite the reference certificates to force byte agreement. A failure or mismatch must be investigated and recorded, not relabelled complete.

## Replay all nine fixed-seed extensions

Use the full domain, not a pilot or a minimum-class-restricted mode:

```sh
python3 EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_runner_v1.py --mode full </dev/null
python3 - <<'PY'
import json
from pathlib import Path
p = Path("EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/certificate.json")
status = json.loads(p.read_text())["status"]
expected = "NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE"
if status != expected:
    raise SystemExit("Full nine-seed certificate did not complete: " + status)
print(status)
PY
```

The exact completion string is required because the historical runner can return zero for incomplete attempts and other scopes. The existing runner itself checks the complete per-seed/per-class count relations, pending counts, residual status and exact final record. Worker scheduling and timing can change record order and telemetry, so this guide does not require raw JSONL or certificate byte equality for a new run. Retain the entire new run directory alongside the unchanged reference directory. The historical registration wording inside the source/plan records the original research run policy; this guide does not claim that reading or hashing a plan constitutes a new proof verification.

## Replay the unchanged selected-plane package

The whole source package is included: all eleven entries in its package manifest, plus that package manifest itself. The archive-member manifest is already one of the eleven entries. No source-generating filter has been replaced or run during packaging.

```sh
sh PROOF_WEAK/propositions/P-SELECTED-ONE-001/REPLAY_v2.sh verify
sh PROOF_WEAK/propositions/P-SELECTED-ONE-001/REPLAY_v2.sh full
```

The first command checks integrity only. The second creates its own fresh scratch tree, regenerates the catalogue, decisive cover and outer-check records, and requires exact hashes for its eleven deterministic reference records. Success is reported as `full_reconstruction=RECONCILED`; that program string describes replay, not the campaign's proof-blind reconstruction role or a new status promotion. The wrapper removes its own scratch tree on exit. If additional replay provenance is wanted, capture its stdout/stderr into a fresh file in the already created reader scratch directory.

The active source closure inside the archive consists of `wave19_catalog_probe_v3.cpp`; `wave19_uniform_edge_cover_v2.cpp` with `wave19_uniform_edge_cover_v3_filter.pl`; `wave19_independent_outer_check_v1.cpp` with `wave19_independent_outer_check_v2_filter.pl`; and the quoted include chain `wave7_four_sharp_skeleton_v1.cpp`, `wave6_five_sharp_skeleton_v1.cpp`, `wave6_six_sharp_skeleton_v1.cpp`, `wave5_seven_sharp_skeleton_v2.cpp`, `wave5_seven_sharp_skeleton_v1.cpp`. All are under the archive's `EVIDENCE/R-WALSH-MAX`. The archive also retains non-premise history and binaries because the unchanged package is being preserved conservatively.

## Replay the nonseparated candidate's exact finite checker

The packaged source writes to historical paths under `EVIDENCE/R-WALSH-MAX`, which were created only in the fresh scratch project above. Its four reference evidence files remain under the proposition's `evidence` directory. The following is a reader build procedure, not a purported historical build command:

```sh
"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra \
  PROOF_WEAK/propositions/P-SLE14-001/evidence/universal_checker_v6.cpp \
  -o EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6
EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6 </dev/null
cmp EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.out \
  "$LEVINE_READER_BASE/PROOF_WEAK/propositions/P-SLE14-001/evidence/reference.out"
cmp EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.log \
  "$LEVINE_READER_BASE/PROOF_WEAK/propositions/P-SLE14-001/evidence/reference.log"
```

Keep the zero exit status and both exact reference comparisons. This checks the finite certificate surface belonging to the immutable candidate proof. It supplies none of the undistributed Python evidence required by the alternate clean reconstruction and must not be described as replaying that different argument.

## Precise omissions and boundaries

- The connected all-low theorem proof/contract and the complete final assembly proof/contract are not included. The root will add their exact versions only after their own cadences. This base cannot by itself be presented as a complete proof of the target.
- All six incidence lemma proof/contract pairs are included at root-supplied promoted status. Their immutable proof headers remain unchanged. The base itself supplies no new verification record and does not promote a score assembly.
- Search transcripts, authoring-input histories for the nine analytic modules, and their leakage/audit/reconstruction/comparison records are not included or inspected. They are not missing mathematical premises of the self-contained proof texts, but final status documentation must be supplied separately.
- The nonseparated clean reconstruction and its five undistributed auxiliary source/output/certificate files are omitted; the authoritative candidate, its erratum, and its complete C++ evidence surface are included instead.
- The nine-seed platform executable and local classifier binaries are omitted. Rebuilding uses the exact included sources. Platform binaries incidentally present inside the selected-plane archive remain byte-exact in that immutable archive.
- Failed pilots, the first failed W4 compiler attempt, obsolete runner versions and unrelated local postprocessing are omitted except for historical material inherently inside the unchanged selected-plane archive. The successful run plans, sources, runners, full mathematical payloads, certificates and logs are included.
- The source PDF, the older weak final proof and its LaTeX, and an older rank-three gap theorem are not mathematical dependencies of the full proof texts selected here; no claim of incorporating those documents is made.
- No mathematical replay, output re-evaluation, source correctness audit, theorem verification, cross-family review or portability test occurred during this administrative build. The actual work was reading dependency/replay text, bounded byte copying, hashing and serialization checks.
