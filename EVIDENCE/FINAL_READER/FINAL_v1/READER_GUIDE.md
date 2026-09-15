# Reader guide to the complete rank-four proof collection

Status of the exact final theorem: **promoted**. This is an administrative reader edition of `FINAL_ASSEMBLY_v1`, proof SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`. The final binding and exact status provenance are in `CURRENT_STATUS_INDEX.md` and `STATUS_PACKET.json`. **Cross-family/external review has not run for this final version or its newer dependencies.** Only the earlier exact results identified in the included human attestation are independently audited. No different-family automated reviewer is available; this final result has promoted status.

The contracted conclusions are
\[
\forall\pi\in\mathcal P_4,\qquad A_4(\pi)\leq\frac{171}{16},\qquad
\max_{\pi\in\mathcal P_4}A_4(\pi)=\frac{171}{16},\qquad
V_2\leq\frac{57}{160}.
\]
The full final contract defines every quantified object and includes arbitrary measurable strategies. This collection supplies all fifteen full proofs and their exact contracts, together with the existing finite computation sources, completed payloads, certificates, plans and runners. No mathematical program, compiler, filter, checker or replay was executed by the administrative builder.

## Reading the complete argument

Open `PROOF_BOOK.md` for one integrated reading sequence. It starts with the exact current status index and fixed `STATEMENT.md`, then contains every complete contract and proof in the order below. Each source segment preserves every original byte, including historical candidate headers; current status is stated outside those immutable segments. `BOOK_EXCERPT_INDEX.json` supplies zero-based byte offsets, lengths and SHA256 values. The original files remain available at their repository-relative paths.

| Chapter | Exact theorem | Current status | Full contract | Full proof |
|---:|---|---|---|---|
| 1 | `FINAL_ASSEMBLY_v1` | promoted | [`CANDIDATES/FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md) |
| 2 | `ALL_LOW_CONNECTED_v4` | promoted | [`CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md`](CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md) | [`CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md`](CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md) |
| 3 | `INC_SINGLE_DOUBLE_v1` | promoted | [`CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md) |
| 4 | `INC_DENSE_SUPPORT_v1` | promoted | [`CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md) |
| 5 | `INC_SPARSE_SHORT_CYCLES_v1` | promoted | [`CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md) |
| 6 | `INC_RANK_NINE_TREE_v1` | promoted | [`CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md) |
| 7 | `INC_CLIQUE_BOUND_v1` | promoted | [`CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md) |
| 8 | `INC_CLIQUE_PROBABILITY_v1` | promoted | [`CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md) |
| 9 | `COMPONENT_AVERAGING_v1` | independently audited | [`CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md) |
| 10 | `LOCAL_HIGH_CATALOGUE_v2` | promoted | [`CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md`](CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md) | [`CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md`](CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md) |
| 11 | `NINE_SEED_EXTENSION_v1` | promoted | [`CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md) |
| 12 | `P_SELECTED_ONE_001_v2` | independently audited | [`PROOF_WEAK/propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md`](PROOF_WEAK/propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md) | [`PROOF_WEAK/propositions/P-SELECTED-ONE-001/CANDIDATE_PROOF_v2.md`](PROOF_WEAK/propositions/P-SELECTED-ONE-001/CANDIDATE_PROOF_v2.md) |
| 13 | `P_SLE14_001_v1` | independently audited | [`PROOF_WEAK/propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md`](PROOF_WEAK/propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md) | [`PROOF_WEAK/propositions/P-SLE14-001/CANDIDATE_PROOF_v1.md`](PROOF_WEAK/propositions/P-SLE14-001/CANDIDATE_PROOF_v1.md) |
| 14 | `ATTAINMENT_v1` | independently audited | [`CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md) |
| 15 | `BALANCED_MATRIX_BOUND_v1` | promoted | [`CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md`](CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md) | [`CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md) |

The final proof has eight direct theorem premises. The all-low theorem has exactly six operative graph-module premises. `DEPENDENCY_DAG.json` and the diagram in `CURRENT_STATUS_INDEX.md` record those identities, with the bound source-contract hashes. The thirteen leaf premises declare no further promoted theorem dependency. Their full proof arguments and any finite tables are present; computational evidence for the local, nine-seed, selected-plane and nonseparated premises is mapped below.

The nonseparated chapter is accompanied by its full original `ERRATA_AND_PATH_MAP.md`. Five original carriage-return defects intended as `\rho` are preserved in the proof bytes and read as \(\rho\), as the erratum specifies. Its authoritative C++ checker and reference evidence are included. The alternate reconstruction, which uses a different finite mechanism and undistributed auxiliary files, is not substituted.

## Outside review and status provenance

These root-approved priorities are bound to `FINAL_ASSEMBLY_v1`, proof SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`. They are review requests, not recorded successful checks.


1. Local catalogue and all nine seed extensions: full finite-domain coverage and complete certificates. Exact sources: [`CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md`](CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md) (SHA256 `22d1ae4df759c3b3bb7737e48cda0d9b5638e5b079a53525586a7e2d590194a6`); [`CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md) (SHA256 `0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff`).

2. Final ambient mask/group transport and every connected leaf, including the sharp leaves. Exact sources: [`CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md) (SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`).

3. All-low original-class-bit range deficit and its use in the connected score bound. Exact sources: [`CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md`](CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md) (SHA256 `25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33`).

4. The six graph proofs: exact hypotheses, multiplicities, ranks and counts. Exact sources: [`CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md) (SHA256 `945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c`); [`CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md) (SHA256 `4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c`); [`CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md) (SHA256 `2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869`); [`CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md) (SHA256 `10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163`); [`CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md) (SHA256 `443547080c7a59ad6e9e827b7dcbd5d0ff3db6e80e373e338e8aaaffbc7b35e4`); [`CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md) (SHA256 `012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06`).

5. The measurable balanced-matrix theorem and its exact application in the final proof. Exact sources: [`CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md) (SHA256 `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677`); [`CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`](CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md) (SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`).

The included fourteen prerequisite promotion/attestation records and the final promotion record are exact status provenance. Complete supporting leakage, hostile-audit, proof-blind reconstruction and comparison record sets are not distributed here; their references were not followed in this administrative assembly. Historical material incidentally inside the unchanged selected-plane archive is retained as part of that immutable package. The component-averaging v2 promotion record is a correction binding, not a complete cadence archive. The four independently audited prerequisite statuses are bound to the included human attestation and prerequisite ledger snapshot; that attestation does not by itself audit the final assembly.

The current-status packet separates exact proof bytes from recorded status. Neither copying, hash agreement nor a historical source program's success string advances a mathematical label. Authoring-input histories that are not mathematical premises are disclosed but omitted.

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

Historical runtimes are not promises for another machine. The local source/output and complete-orbit evidence chain is independent of the nine-seed traversal. Both must be retained. The high-cycle W4 successful certificate has no plan or binary digest fields; its plans are separately pinned. No missing field has been silently added. The nine-seed original platform executable is omitted from this collection because the exact source is included; its recorded binary digest remains unchanged in the original certificate.

## Runtime requirements observed in the existing files

The unchanged local classifier wrappers require macOS Command Line Tools at `/Library/Developer/CommandLineTools/usr/bin/clang++` and SDK `/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk`. They compile using `-std=c++17 -O3 -Wall -Wextra` and explicit `-isysroot`; assertions stay enabled. The nine-seed wrapper invokes `/usr/bin/xcrun --sdk macosx clang++ -std=c++17 -O3 -pthread` and uses Python's POSIX `resource` module. Its C++ source uses the compiler extension `unsigned __int128`. Use ordinary Python `3.9` or newer, without `-O` or `PYTHONOPTIMIZE`, because the existing runners and orbit source contain required assertions. The Python imports are from the standard library; no scientific package is required by these replay surfaces.

The selected-plane wrapper accepts the compiler through `CXX`, defaulting to `c++`, and uses `-std=c++20 -O3 -DNDEBUG -pthread` exactly as recorded. Its sources require a POSIX environment, `unistd.h`/`alarm`, and compiler support for signed/unsigned `__int128`. Its shell wrapper additionally uses `sh`, `tar`, `shasum`, `awk`, `mktemp` and Perl. Preserve its actual flags and filters; do not apply the local classifier's assertion policy to this different archived wrapper.

The nonseparated C++ source has only standard/POSIX includes and uses `unistd.h`/`alarm`. A C++17 POSIX build command is supplied below as a new reader instruction; the admitted plan does not specify an original compiler command, and no compilation was attempted here. No cross-platform compiler adaptation or portability check is claimed by this guide. On machines without the exact macOS tools, the unchanged local and nine-seed wrappers need a separately documented port; this guide does not silently edit their source bytes.

## Integrity and fresh scratch project

The commands in this guide are instructions for a future reader, not a record of commands run during preparation. Set `LEVINE_READER_BASE` to the absolute path of this `FINAL_v1` directory. First check the delivered bytes without running a mathematical program:

```sh
set -eu
unset PYTHONOPTIMIZE
export LEVINE_READER_BASE="/absolute/path/to/FINAL_v1"
(cd "$LEVINE_READER_BASE" && shasum -a 256 -c SHA256SUMS.txt)
```

`SHA256SUMS.txt` covers every delivered file except itself. `SOURCE_MANIFEST.sha256` lists all byte-exact inputs, and `SOURCE_INDEX.json` supplies their roles, sizes and copy provenance. `BUILD_RECEIPT.json` records the bounded administrative operation. These records establish integrity, not mathematical correctness.

Create a new scratch project and remove only the copied generated outputs that the immutable runners otherwise refuse to overwrite. The delivered collection and original project remain read-only inputs. This setup preserves every runner's repository-relative source and output path:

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

Do not run the no-overwrite wrappers directly in the immutable collection or original campaign. All later commands assume the scratch project is the working directory. Its copied full manifest will no longer match after regeneration; retain `LEVINE_READER_BASE` as the unchanged reference.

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

All fifteen operative full proof/contract pairs, their exact declared theorem dependencies, and the four computation evidence packages are included. `SOURCE_INDEX.json` lists every selected file with its size, SHA256 and role; `SOURCE_MANIFEST.sha256` binds their byte-exact copies. The selected-plane archive and both original manifests remain unchanged.

- Supporting cadence record sets and unrelated search/authoring histories are omitted outside the unchanged selected-plane container. Included promotion/attestation records establish the supplied status bindings; the assembly does not reproduce their audit work.
- `INC_PUNCTURED_TRIANGLE_UNION_v1` and every superseded all-low/final assembly are omitted from the operative collection. The promoted `INC_SINGLE_DOUBLE_v1` is the bound replacement graph module. The older immutable `BASE_v1` is preserved separately.
- The nonseparated alternate reconstruction and its five undistributed auxiliary source/output/certificate files are omitted. The authoritative candidate, full erratum and complete C++ evidence are included.
- Local classifier binaries and the nine-seed platform executable are omitted; exact original sources are included. Historical binaries inside the immutable selected-plane archive remain present.
- Failed pilots, obsolete runner versions, unrelated postprocessing, the older weak final proof, source PDF/LaTeX and older rank-three gap theorem are not selected mathematical premises. Successful original source/runner/plan/output/certificate/log surfaces are included.
- No mathematical replay, output re-evaluation, source-correctness audit, theorem verification or portability check occurred during this assembly. Outside review status is stated explicitly above and is never inferred from packaging success.
