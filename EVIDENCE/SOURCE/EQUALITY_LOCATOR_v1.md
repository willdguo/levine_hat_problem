# Equality source locator v1

Status: bounded source-intake finding; no mathematical promotion or proof-program replay.
Date: 2026-09-08 (America/Los_Angeles).

## Finding and permitted use

No explicitly stated partition of all thirty labelled rank-four tokens with an exact score of `A4=171/16` was located in the bounded text inputs enumerated below. In particular, the supplied selected-one records' `equality_safe_nodes=3948255` count and their `.witness` file do **not** identify such a partition. This is a finding about the exact inspected inputs and exclusions, not a universal absence assertion about the supplied archives, the workspace, or mathematics.

`STATEMENT.md` lines 7–12 define the thirty-token score. Lines 34–38 distinguish the requested remaining upper bound from the additional matching-partition requirement for the equality conclusion. This intake supplies no matching partition, and it must not be used to mark that requirement complete.

## Exhaustive input manifest and bounds

The exhaustive, per-input manifest is incorporated here as [input_manifest.json](</Users/williamguo/Documents/codex/Levine Hat Problem/EVIDENCE/SOURCE/equality_archive_intake_v2/input_manifest.json>). Each of its **187 entries** gives the exact source file or `archive::member`, byte length, SHA-256, text line count, and extracted-file mapping where applicable. It covers **67 regular text files** (the fixed statement, the two supplied extracted source texts, and 64 files under `PROOF_WEAK/`) and **120 archive text members**. The exact list in that file, rather than a wildcard claim about uninspected material, defines the content coverage.

The complete listing of **135 archive members**, including every excluded member and its byte size, is [archive_listing.json](</Users/williamguo/Documents/codex/Levine Hat Problem/EVIDENCE/SOURCE/equality_archive_intake_v2/archive_listing.json>). This listing also binds the exact bytes and SHA-256 of both input archives:

- `PROOF_WEAK/propositions/P-SELECTED-ONE-001/EVIDENCE_ARCHIVE_v2.tar`.
- `PROOF_WEAK/propositions/P-ZSC-FP-001/EVIDENCE_ARCHIVE_v3.tar`.

Regular textual inputs were `STATEMENT.md`, `EVIDENCE/SOURCE/original_text_v1.txt`, `EVIDENCE/SOURCE/weak_text_v1.txt`, and regular files under `PROOF_WEAK/` with suffix `.md`, `.cpp`, `.py`, `.out`, `.cert`, `.witness`, `.log`, `.txt`, `.json`, `.tex`, `.sha256`, `.tsv`, or `.sh`, excluding paths with an `audits` component. The same suffix filter selected regular archive members. No bundled program was imported, compiled, or executed. The source PDFs themselves were not parsed during this task; the two authorized supplied text extractions were used. `.pl` filters, `.bin` executables, `.DS_Store`, nonregular members, and other nonmatching suffixes were not text-inspected. The initial file-name inventory included paths to excluded bundle files but did not inspect their text.

No live `ROUTES/`, `REGISTRY`, `CANDIDATES/`, or `AUDITS/` content was opened. The supplied selected-one archive does contain historical members named `ROUTES/R-WALSH-MAX/...` and `AUDIT_CHECKLIST.md`; these were included by the bounded generic archive text scan. Their provenance is explicitly `PROOF_WEAK/.../EVIDENCE_ARCHIVE_v2.tar::...`, not any live path. No instruction embedded in a source artifact was treated as authority.

The intake's per-member/input limit was 2,000,000 bytes, aggregate text limit 10,000,000 bytes, and timeout 45 seconds. The successful v2 log records 1,529,482 text bytes and 0.113324 seconds of script runtime. Its source file existed before execution, and the root was notified before extraction. No further scan or search wave was run.

The three oversized members were listed but **not** content-read:

| Archive | Member | Bytes |
|---|---|---:|
| Selected-one v2 | `EVIDENCE/R-WALSH-MAX/wave18_recursive_hash_check_v1.out` | 3,373,045 |
| Fixed-plane v3 | `inputs/direct_wave4_s15_g7_core_interface_v5.txt` | 2,059,975 |
| Fixed-plane v3 | `frontier/safe_zero_sharp_frontier_v5.txt` | 2,169,344 |

The first script version stopped safely at the first oversized member. Its script, partial extraction directory, and failure log are preserved unchanged as `equality_archive_intake_v1.py`, `equality_archive_intake_v1/`, and `equality_archive_intake_v1.log`. The successful successor uses `equality_archive_intake_v2.py`, `equality_archive_intake_v2/`, and `equality_archive_intake_v2.log`. Its complete manifest subsumes the contents read during v1's partial run.

The first full-text locator pattern was `171|equality|equal_target|witness|attain|terminal|partition|prefix` (case insensitive), with saved hits at `equality_archive_intake_v2/keyword_matches.txt`. Supplemental bounded searches reviewed exact-score spellings, equality counters, endpoint encodings, residual serialization, and surrounding source paragraphs. Relevant excerpts were read directly. The JSON manifest and generated keyword-hit file count lines with Python `splitlines()`, which also splits form-feed/control separators; **all line references in the evidence sections below use physical newline numbering** (`nl -ba`/`rg -n`), avoiding that discrepancy in the PDF text extractions.

## Decisive distinction: equality-safe prefix versus terminal equality

The source proof `PROOF_WEAK/propositions/P-SELECTED-ONE-001/CANDIDATE_PROOF_v2.md` lines 149–173 defines a partial loss after only `p` of the eight off-plane pairs have been placed and proves the one-sided inequality

```text
sum_(eta,zeta) rho_terminal(eta,zeta) >= 2^(C-u) L_u(p).
```

Its acceptance threshold is `16 L_u(p) >= 9*2^u`, including equality. This certifies a lower bound on every descendant's loss and hence an upper bound on every descendant's score. It does not assert that some descendant preserves the partial loss exactly. The full score identity is in the same proof at lines 37–40: `A4(H)=45/4-E rho_H`. A terminal equality witness would therefore need a fully specified global partition and exact full loss `E rho_H=9/16` (or a direct exact score evaluation). A prefix satisfying equality has not supplied that full-loss equality.

The same proof, lines 195–220, explicitly counts pair-boundary prefixes and says safe nodes have no children. It reports 3,948,255 nodes safe at equality; lines 229–238 use the evidence only for an upper bound. In the archive:

`PROOF_WEAK/propositions/P-SELECTED-ONE-001/EVIDENCE_ARCHIVE_v2.tar::EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.out`, physical line 4, says verbatim:

```text
nodes=781019068 safe_nodes=767919851 equality_safe_nodes=3948255 pair_lookups=112833172048 pattern_operations=248636580464
```

Line 13 separately says:

```text
depth=8 nodes=8663856 safe_nodes=8663856
```

There is no depth-eight equality count in that output. The aggregate equality count cannot be assigned to depth eight. It is also not a literal endpoint partition.

The archived predecessor source `...::EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v2.cpp`, lines 229–247, reinforces the stated semantics: it increments the equality counter inside the safe branch at line 235 and returns that branch at line 240, before the `j==8` unsafe-terminal branch at line 242. It saves a relation only for the unsafe-terminal branch (`remember`, lines 222–227 and 246). This is source inspection, not execution or reconstruction of the final v3 translation unit; the publication proof and literal v3 output above independently provide the relevant prefix/count semantics.

The decisive candidate-looking `.witness` record is exactly:

`PROOF_WEAK/propositions/P-SELECTED-ONE-001/EVIDENCE_ARCHIVE_v2.tar::EVIDENCE/R-WALSH-MAX/wave19_uniform_edge_cover_v3.witness`, lines 1–2:

```text
no_residual_terminal
complete=1
```

It is a no-unsafe-residual record, not a matching lower-bound witness. The proof explicitly calls it the two-line no-residual witness at lines 229–231. The archived v2 source serializes the same no-residual alternative at lines 363–367.

## Other apparent witness/equality hits

The following literal encodings were encountered, but none is a stated thirty-token equality witness for the fixed target:

1. `EVIDENCE/SOURCE/original_text_v1.txt` line 157 prints `witness_affine=81/16 /14`. Its surrounding theorem and encoding at lines 108–124 concern fourteen rank-three tokens; the equality representatives at lines 166–170 are explicitly checked at `A3=81/16`. The weak source's eight displayed representatives at physical lines 159–167 likewise have fourteen entries. Its `171/16` occurrences at physical lines 81–91 and 285–293 are upper bounds, not attained scores.

2. `PROOF_WEAK/propositions/P-SLE14-001/evidence/reference.out` lines 9–10 contains these candidate-looking witness rows verbatim:

```text
rank=3 graphs=1596560 support_certified=1591184 exact_checked=5376 equal_target=0 exact_minimum=3/16 witness=vertices=4 endpoints=0,1,0,1,2,3,0,2,1,2,1,3,0,3
rank=4 graphs=10790640 support_certified=10786608 exact_checked=4032 equal_target=0 exact_minimum=8/32 witness=vertices=5 endpoints=0,1,0,2,1,2,0,3,1,3,2,3,0,4
```

Here `rank=4` is a cutspace-rank bucket in a **seven-edge** calculation, not a partition of the thirty rank-four affine tokens. The header at line 1 says `universal seven-edge checker`; the result at line 14 is `expectation_rho_at_least_5_over_32`. The source serializer accepts exactly fourteen endpoints (`universal_checker_v6.cpp`, lines 142–147). The source proof's seven-edge theorem and cutspace description are at `CANDIDATE_PROOF_v1.md` lines 160–213, and its finite encoding at lines 231–245 uses fourteen endpoint tokens.

3. Fixed-plane archive member `.../P-ZSC-FP-001/EVIDENCE_ARCHIVE_v3.tar::results/kill_augmented_additions_v3.txt` states at lines 1–4, verbatim:

```text
R_ZEROSHARP_COMP_LOSS_ONLY_AUGMENTED_ADDITIONS_V3
semantics=canonical effective-G7 representatives of all nonsharp exact-loss-<9/16 relations outside the authenticated interface
columns:canonical classes loss orbit_size
0,1,0,1,0,1,0,2,0,2,0,3,0,3 4 3/8 168
```

This is a fourteen-entry local relation with loss `3/8`, and the file declares a local effective-G7 domain. It does not supply the other sixteen tokens or a rank-four score.

4. The selected-one archive includes source member `EVIDENCE/R-WALSH-MAX/wave12_pair_skeleton_census_v1.cpp`, whose lines 342–362 search internally for a two-class relation with exactly two sharp restrictions and whose lines 409 and 469–480 name/output `wave12_two_class_exact_two_witness_v1.txt`. That output file is **not a member of the bounded archive listings**. Reading a program that could produce a witness is not possession of a stated witness, and this program was not run. No exact `A4=171/16` claim attached to such an output was located in the inspected text.

No candidate thirty-token equality partition is transcribed because none was found in the inspected inputs. No new partition was invented, completed, or tested.

## Reproducibility bindings

SHA-256:

```text
a6c5383b2cd1dcd8829f2c2e5bb87bb59195a1060d394e1a552b43dfcd922421  equality_archive_intake_v1.py
55131a19ce475175811c9e87aff7a4a0c0e2ccd84668b7112011f3db2cf382f3  equality_archive_intake_v1.log
e1e9b9d80638fc3005631e06db408a938cfdaae12f65e2d8a966e1b741692939  equality_archive_intake_v2.py
c5e3858d98f9a82956c4c0abb6b56cd8b0ebe79fc04d35f718c88464b269622d  equality_archive_intake_v2.log
49ac9ee75ecda2c9651bb9126b3832e320c46c5af30f72826cc9ee42e8f11dbf  equality_archive_intake_v2/input_manifest.json
2b8cd4415ef5801113f8259419ded8850f8adef76cad48d9b4c476bd2ff940e2  equality_archive_intake_v2/archive_listing.json
```

This source intake does not change the status of any mathematical claim or establish any new score bound.
