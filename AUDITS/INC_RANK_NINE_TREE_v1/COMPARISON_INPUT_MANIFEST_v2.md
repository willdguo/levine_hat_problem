# Comparator input manifest — `INC_RANK_NINE_TREE_v1`

Status: **candidate**.

Role: fresh isolated comparator `/root/compare_rank_tree`.

Output: `AUDITS/INC_RANK_NINE_TREE_v1/COMPARISON_v2.md`.

Record revision: `COMPARISON_INPUT_MANIFEST_v2.md`. The seven external inputs and mathematical verdict are unchanged from the first comparator record. This revision records the formatting correction described below.

## Actual mathematical inputs read

The following seven files, and no other external mathematical files, were read. SHA256 values were computed directly from the bytes read.

- `STATEMENT.md` — SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md` — SHA256 `10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163`.
- `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md` — SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`.
- `CANDIDATES/INC_RANK_NINE_TREE_v1/PREAUDIT_BRIEF_v1.md` — SHA256 `2297352d19951e4db385aca08548351c8a9614eb563bfaeb6abff2b408fc7420`.
- `CANDIDATES/INC_RANK_NINE_TREE_v1/INPUT_MANIFEST_v1.md` — SHA256 `9f3eddbdccb6d44444e35820f586cbd724b70f984978a44abdd3f27be316ac1d`.
- `AUDITS/INC_RANK_NINE_TREE_v1/RECONSTRUCTION_v1.md` — SHA256 `4d92117f6163bded4f7058d8fb6a52677a52f41d8f8f45a9892ac4edf16c2d84`.
- `AUDITS/INC_RANK_NINE_TREE_v1/RECON_INPUT_MANIFEST_v1.md` — SHA256 `1c5d7982d6ee924720dd8d6b53ee3ce2078134046ece86962a2684e30e5cbae2`.

The two source manifests were treated as inventories only. No source, previous proof, previous reconstruction, computation artifact, evidence file, audit verdict, checklist, registry, failed-route record, route brief, or other manifest-linked document was opened. Promoted dependencies: none supplied or used.

## Other received context and actions

The root's comparator assignment and campaign/tool instructions were received as protocol context. The assignment supplied the authorized paths, expected candidate and reconstruction hashes, required output paths, and validation rules. No mathematical guidance or unseen audit result was received. One outbound message to the root reported only authorized-input completion and the subjects being checked.

No web access, child agent, collaboration inventory, mathematical computation, or computational verification was performed. A working-directory query was made. The initial file-reading invocation using `python` failed because that executable was absent; the successful `python3` invocation only read and hashed the authorized file bytes. Later `python3` invocations only wrote, read back, and hashed this comparator's own output documents and checked their formatting. These are file operations, not mathematical execution.

The comparator analytically checked every reconstruction step, mapped all contract items, compared the mechanism with the accepted hint and candidate, and explicitly checked the candidate derivations where the reconstruction used different internal estimates or a direct exchange. The resulting version-bound verdict is **PASS**; this is not a promotion and assumes no outcome from any other cadence role.

## Output preservation

The first output files, `COMPARISON_v1.md` and `COMPARISON_INPUT_MANIFEST_v1.md`, were created exclusively. Reading them back found that inline mathematical delimiter backslashes in the comparison had been lost through string escaping. Those files remain untouched; their respective SHA256 values are `5279ef545d15dcaed74532f8f04c84f1868313c820d0d3d8937abe1009fb1ea9` and `1050a4604247673b0dd7f34accf46bc29c4760012338e2072a6462e0a084c2d6`.

The comparator read its own first outputs and created `COMPARISON_v2.md` and this manifest exclusively. The second comparison restores inline mathematical delimiters and replaces cardinality pipes with LaTeX cardinality commands for Markdown table rendering. An administrative notice identifies the formatting-only revision. No mathematical statement, reasoning, version binding, or verdict changed. A second outbound message to the root reported the pass and this formatting repair; no mathematical response was received.

The corrected output bytes were read back for inspection before their SHA256 values were reported to the root. No existing candidate, audit, or state file was overwritten. Output hashes are reported externally rather than self-referentially inside this manifest.
