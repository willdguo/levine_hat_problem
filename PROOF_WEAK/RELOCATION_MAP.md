# Historical-to-package relocation map

This supplement preserves immutable campaign artifacts, so many copied proofs and audits retain
their historical path strings. Those strings are provenance identifiers, not instructions to
leave this folder. The tables below resolve every historical external or renamed path family that
appears in the distributed text.

“Exact copy” means that the package-local file has the historical SHA-256 shown by the copied
record. “Summary only” means that the historical object was intentionally not distributed; the
named package file records its role or verdict but is not a byte-equivalent replacement.

## Fixed ambient files

| historical path or spelling | package-local resolution | identity |
|---|---|---|
| `STATEMENT.md` | `definitions/STATEMENT_PROMOTIONS_003661cd.md` | exact copy, SHA-256 `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` |
| `../STATEMENT.md` | `definitions/STATEMENT_PROMOTIONS_003661cd.md` | exact historical statement; do not resolve against the current parent directory |
| `AUDITS/R-WALSH-SELECTED-ONE-001_v2_hostile_audit_v1_support/STATEMENT.md` | `definitions/STATEMENT_PROMOTIONS_003661cd.md` | exact copy with the same SHA-256 |
| `/Users/williamguo/Downloads/levine_hat_improved_upper.pdf` | `source/levine_hat_improved_upper.pdf` | exact copy, SHA-256 `392d088130026a24f9024153c56832f0f343c6472861191dbd7b24c53b7f18b1` |
| `PROVED.md`, `../PROVED.md`, or `PROVED.md#P-SLE14-001` | `PROMOTION_RECORDS.md` and `propositions/P-SLE14-001/` | digest-bound promotion summary; the 72,861-byte campaign ledger is not distributed |
| `PROVED.md#P-SELECTED-ONE-001` | `PROMOTION_RECORDS.md` and `propositions/P-SELECTED-ONE-001/` | digest-bound promotion summary |
| `PROVED.md#P-ZSC-FP-001` | `PROMOTION_RECORDS.md` and `propositions/P-ZSC-FP-001/` | digest-bound promotion summary |
| `AUDIT_CHECKLIST.md` | `PROMOTION_RECORDS.md` and the applicable packaged hostile audit | summary only; the cited revision and digest remain recorded |

`PUBLICATION_STATEMENT.md`, rather than either historical statement file, is the reader-facing
statement of the weaker theorem.

## `P-SLE14-001`

| historical path | package-local resolution | identity |
|---|---|---|
| `CANDIDATES/R-WALSH-sle14_contract_v1.md` | `propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md` | exact copy, SHA-256 `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd` |
| `CANDIDATES/R-WALSH-sle14_v1.md` | `propositions/P-SLE14-001/CANDIDATE_PROOF_v1.md` | exact immutable copy, SHA-256 `b08a81ec5d0c1a13cb853856ab3d65b86457ecef98410d9e183f0e0cdee97402` |
| `CANDIDATES/R-WALSH-sle14_promoted-dependencies_v1.md` | `propositions/P-SLE14-001/PROMOTED_DEPENDENCIES_v1.md` | exact copy, SHA-256 `966090d8a394b7bb019bb495e1bb710814977f3a82a1c605ef6dfa1237666e48` |
| `CANDIDATES/R-WALSH-sle14_reconstruction-brief_v1.md` | `propositions/P-SLE14-001/ACCEPTED_RECONSTRUCTION_BRIEF_v1.md` | exact copy, SHA-256 `d848457e5840aaf4bdae51c6bcafd3235a86cc553021c72a691acae4535bd55c` |
| `EVIDENCE/R-WALSH-MAX/wave3_run_plan_v6.md` | `propositions/P-SLE14-001/evidence/RUN_PLAN_v6.md` | exact copy, SHA-256 `584227188d3ce134119ca999925ecc4cfdf24fabe0aecad248426497abe21823` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.cpp` | `propositions/P-SLE14-001/evidence/universal_checker_v6.cpp` | exact copy, SHA-256 `7e0bf65727ab68a11982be93ad6ee1e9691d73247000e158ff2572a0a687697b` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.out` | `propositions/P-SLE14-001/evidence/reference.out` | exact copy, SHA-256 `0235ce987bbbc72e67e1cc53d91649ee91e80110be396ad11303c8239ae0474f` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.log` | `propositions/P-SLE14-001/evidence/reference.log` | exact copy, SHA-256 `99cd6c48d6d80dfa1e00c16f5ea127de967a374071203ed846215ef381af29c7` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6` | no distributed binary; rebuild from the preceding source | deliberately absent, because executable bytes are platform-specific |
| `AUDITS/R-WALSH-sle14_v1_brief-v1_reconstruction_v1.md` | `propositions/P-SLE14-001/audits/RECONSTRUCTION_v1.md` | exact copy, SHA-256 `6a6420c2c68bd380327881dcb7212d6b7c9ec23d3d1e4336e749d2a4254e27bc` |
| `AUDITS/R-WALSH-sle14_v1_brief-v1_leakage_input_manifest_v1.md` | `propositions/P-SLE14-001/audits/LEAKAGE_v1.md` | summary only; the copied verdict records its digest |
| `AUDITS/R-WALSH-sle14_v1_comparison_v1_evidence/R-WALSH-sle14_comparison-evidence-manifest_v1.sha256` | `propositions/P-SLE14-001/audits/COMPARISON_v1.md` | summary only; the copied comparison records its digest |
| `AUDITS/R-WALSH-sle14_v1_hostile_v1_evidence/checklist_dispositions_v1.md` | `propositions/P-SLE14-001/audits/HOSTILE_v1.md` | summary only |
| `AUDITS/R-WALSH-sle14_v1_hostile_v1_evidence/evidence_manifest_v1.md` | `propositions/P-SLE14-001/audits/HOSTILE_v1.md` | summary only |
| `AUDITS/R-WALSH-sle14-reconstruction_v1/` and every file below it | `propositions/P-SLE14-001/audits/RECONSTRUCTION_v1.md` and `propositions/P-SLE14-001/ERRATA_AND_PATH_MAP.md` | reconstruction provenance only; the historical auxiliary directory is not distributed |

The last row includes the specifically cited exceptional-graph generator, its output and
certificate, the independent local-lemma checker and its output, and the reconstruction final
manifest. They are not silently identified with the different candidate checker.

## `P-SELECTED-ONE-001`

For each basename in the following set,
`CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/<basename>` relocates to
`propositions/P-SELECTED-ONE-001/<basename>` as an exact copy:

`CADENCE_RESET_v2.md`, `CANDIDATE_PROOF_v2.md`, `CLAIM_CONTRACT_v2.md`,
`EVIDENCE_ARCHIVE_CONTENTS_v2.sha256`, `EVIDENCE_ARCHIVE_v2.tar`, `FREEZE_EVIDENCE_v2.py`,
`FREEZE_RUN_v2.out`, `PACKAGE_MANIFEST_v2.sha256`, `PACKAGE_SEAL_v2.sha256`,
`PREAUDIT_RECONSTRUCTION_BRIEF_v2.md`, `PREAUDIT_RECONSTRUCTION_BRIEF_v3.md`,
`PROMOTED_DEPENDENCIES_v2.md`, `README_v2.md`, and `REPLAY_v2.sh`.

The principal identities are contract SHA-256
`204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191`, proof SHA-256
`b156cc8c6f636d5317abab10b192195da3676d290ae6976d8824bd8e6a8dbb84`, and evidence-archive
SHA-256 `b7eb5521ddf3df2949d354c156a6f4234e886237d25d5d1e06e8c061d3971487`.

| historical path | package-local resolution | identity |
|---|---|---|
| `AUDITS/R-WALSH-SELECTED-ONE-001_v2_brief-v3_reconstruction_v1.md` | `propositions/P-SELECTED-ONE-001/audits/RECONSTRUCTION_v1.md` | exact copy, SHA-256 `79d8ddb25633b51498842e9bfe8bdbfbeb3ca9c2c7d4a499540c70b9b0418bad` |
| `AUDITS/R-WALSH-SELECTED-ONE-001_v1_brief-v2_reconstruction_v1.md` | `propositions/P-SELECTED-ONE-001/CADENCE_RESET_v2.md` | failed predecessor summarized, not substituted for v2 |
| `AUDITS/R-WALSH-SELECTED-ONE-001_v2_comparison_input_manifest_v1.md` | `propositions/P-SELECTED-ONE-001/audits/COMPARISON_v1.md` | summary only; digest recorded in the copied comparison |
| `AUDITS/R-WALSH-SELECTED-ONE-001_v2_hostile_audit_v1_support/hostile_independent_checks.py` | `propositions/P-SELECTED-ONE-001/audits/HOSTILE_v1.md` | support source not distributed; verdict summary only |
| `AUDITS/R-WALSH-SELECTED-ONE-001_v2_hostile_audit_v1_support/` | `propositions/P-SELECTED-ONE-001/audits/HOSTILE_v1.md` | support directory not distributed |
| `AUDITS/reconstruction-support/selected_one_v2_reconstruction.py` | `propositions/P-SELECTED-ONE-001/audits/RECONSTRUCTION_v1.md` | support source not distributed; provenance and digest retained |
| `AUDITS/reconstruction-support/selected_one_v2_reconstruction.out` | `propositions/P-SELECTED-ONE-001/audits/RECONSTRUCTION_v1.md` | support output not distributed |
| `AUDITS/reconstruction-support/selected_one_v2_traversal.cpp` | `propositions/P-SELECTED-ONE-001/audits/RECONSTRUCTION_v1.md` | support source not distributed |
| `AUDITS/reconstruction-support/selected_one_v2_traversal`, `.out`, and the enclosing directory | `propositions/P-SELECTED-ONE-001/audits/RECONSTRUCTION_v1.md` | platform binary omitted; audit support summarized |

## `P-ZSC-FP-001`

| historical path | package-local resolution | identity |
|---|---|---|
| `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v4_contract.md` | `propositions/P-ZSC-FP-001/CLAIM_CONTRACT_v4.md` | exact copy, SHA-256 `a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b` |
| `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v4_candidate.md` | `propositions/P-ZSC-FP-001/CANDIDATE_PROOF_v4.md` | exact copy, SHA-256 `f1bad7dcd831f1840c5cde932387d8211714752063f4aa6bf67dba7e97b6b616` |
| `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v4_reconstruction_brief_v1.md` | `propositions/P-ZSC-FP-001/ACCEPTED_RECONSTRUCTION_BRIEF_v1.md` | exact copy, SHA-256 `038d8e39f11b4a5ab2a3b86ad0d2a604848258ba3e1b97444a2047ac1abd7b68` |
| `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v3_evidence.tar` | `propositions/P-ZSC-FP-001/EVIDENCE_ARCHIVE_v3.tar` | exact copy, SHA-256 `398fc130c784fb9be822184ceef2bf77c61545cf1d7c5e5ef8c8138fbd0c2c63` |
| `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v3_evidence_manifest.json` | `propositions/P-ZSC-FP-001/EVIDENCE_MANIFEST_v3.json` | exact copy, SHA-256 `51549e42b282637563584df1e477e6e94ece958cda8b0abbdddd4d4db5085f24` |
| the same three v4 basenames without the `CANDIDATES/` prefix | the same three package-local files above | exact copies |
| `AUDITS/R-ZEROSHARP-COMP-fixed-plane-classification_v4_comparison_v1_evidence/` | `propositions/P-ZSC-FP-001/audits/COMPARISON_v1.md` | evidence directory not distributed; verdict summary only |
| `AUDITS/R-ZEROSHARP-COMP-fixed-plane-classification_v4_hostile_audit_v1_evidence/` | `propositions/P-ZSC-FP-001/audits/HOSTILE_v1.md` | evidence directory not distributed; verdict summary only |
| `ROUTES/R-ZEROSHARP-COMP/ultralow_plane_reduction_runtime_plan_v1.md` | `propositions/P-ZSC-FP-001/CANDIDATE_PROOF_v4.md` and the runtime plans inside `EVIDENCE_ARCHIVE_v3.tar` | historical route input; not an exact relocated standalone file |

## Final weak theorem

For each candidate basename in
`CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/`, the package-local exact copy is
`verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/<basename>`. This applies to
`CANDIDATE_PROOF_v2.md`, `CLAIM_CONTRACT_v2.md`, `PACKAGE_MANIFEST_v2.sha256`,
`PREAUDIT_RECONSTRUCTION_BRIEF_v2.md`, and `PROMOTED_DEPENDENCIES_v2.md`.

| historical path | package-local resolution | identity |
|---|---|---|
| `../../PROOF_WEAK/STATEMENT_WEAK.md` inside the relocated candidate manifest | package-root `STATEMENT_WEAK.md` | exact copy, SHA-256 `968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4` |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_leakage_check_v1.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/LEAKAGE_v1.md` | exact copy, SHA-256 `855c802bff1d5d0cc40aa9b28ff03984f9cd755d9f4728e25d2f22d8b139c17b` |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_hostile_audit_v1.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/HOSTILE_v1.md` | exact copy, SHA-256 `d05a39ef7ff7cd56439604bc1a01e73fb3941f25d4a8d4f6bacb37882053c477` |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_reconstruction_v1.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/RECONSTRUCTION_v1.md` | exact copy, SHA-256 `7c8e99b911e3b6dfed3073fc6312f9a4b98dff5a7452d9bfab5aee7d868c528e` |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_comparison_v1.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/COMPARISON_v1.md` | exact copy, SHA-256 `04013521add008fffa3dc88be7361164329d73f8dcc46584a006c6ae0e22e425` |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_reconstruction_input_manifest_v1.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/RECONSTRUCTION_INPUT_v1.md` | package-renamed exact campaign input record |
| `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_comparison_input_manifest_v1.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/COMPARISON_INPUT_v1.md` | package-renamed exact campaign input record |
| `ROUTES/R-ZEROSHARP-AVG-WEAK/promoted_dependencies_v2.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/PROMOTED_DEPENDENCIES_v2.md` | exact dependency statement packaged with the candidate |
| `ROUTES/R-ZEROSHARP-AVG-WEAK/wave2_deliverable_v1.md` | `verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/CANDIDATE_PROOF_v2.md` | source-route provenance only; the final candidate is the publication proof object, not a byte copy |

The final theorem's `LEAKAGE_INPUT_v1.md` and `HOSTILE_INPUT_v1.md` are likewise under
`verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/`.

## Interpretation rule

A path marked “summary only” must not be opened by joining it to the package root, and its target
must not be represented as the omitted object's bytes. It directs the reader to the packaged
version-bound verdict that reports the historical object and digest. `AUDIT_PROVENANCE_SCOPE.md`
states exactly which checks can and cannot be replayed from the distributed files.
