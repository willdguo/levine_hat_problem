# Leakage check — `FINAL-ASSEMBLY-001` version `1`

Verdict: **PASS — leakage boundary only**.

The accepted brief is `CANDIDATES/FINAL_ASSEMBLY_v1/PREAUDIT_RECONSTRUCTION_BRIEF_v1.md`, SHA256 `1fcf0fad55d5ba6ca0945b186bbb26c6658173f34d5ca4d0eeaa28372197c697`, against the exact candidate, contract and dependency bundle identified in `LEAKAGE_INPUT_MANIFEST_v1.md`.

This verdict does not assess mathematical correctness, verify the source theorems or their claimed statuses, or advance the mathematical status of `FINAL-ASSEMBLY-001`. Its mathematical status remains **candidate** pending the other required checks.

## Exact checks and evidence

1. **Version identity: PASS.** All five authorized file hashes matched the assignment. The first combined display was truncated; full separate displays of the candidate, contract, brief and dependency bundle were subsequently read. The fixed statement was fully visible in the initial display. No reference was followed.

2. **Embedded-contract identity: PASS.** A byte comparison verified that the brief consists exactly of its title and the following administrative preface, followed by the complete standalone contract with no changes or additional suffix:

   > Reconstruct a complete proof of the exact contract reproduced below, using its definitions and the separately supplied exact promoted-dependency statements. There are no strategy hints. This brief supplies no candidate proof or author discussion.

   This preface directs the reconstruction role and identifies its allowed premise interface. It supplies no mathematical mechanism. The byte comparison was an administrative identity check, not mathematical computation.

3. **Theorem-only contract: PASS.** The contract specifies the rank-four token objects, all partitions and class counts, original independent class bits, all rows, affine score, measurable infinite game, and the three final required conclusions: the universal bound \(A_4(\pi)\le171/16\), its attained optimum \(\max_{\pi\in\mathcal P_4}A_4(\pi)=171/16\), and \(V_2\le57/160\). These are the full conclusion explicitly requested in `STATEMENT.md`, and include its remaining none-sharp all-separated subcase. The contract imposes no auxiliary conclusion, intermediate compatibility assertion, proof-order requirement, restricted case division, or mechanism disguised as an acceptance condition. Its exclusion of experiments, subclass results and candidate premises is a rigor requirement for these final conclusions, not a derivation instruction.

4. **Zero-hint claim: PASS.** There are zero strategy hints outside the reproduced contract. The brief contains definitions, target equations, range and edge-case conventions, and promoted-dependency identities only. Equations inside the reproduced contract state the objects and final theorem; they do not reveal candidate-specific intermediate calculations. No unpromoted witness value or ordered intermediate step is supplied by the brief.

5. **Promoted-premise interface: PASS for leakage scope.** The contract names exactly the eight direct premises `D-CATALOG`, `D-SEEDS`, `D-COMP`, `D-ATTAIN`, `D-SHARP`, `D-NONSEP`, `D-MATRIX` and `D-LOW`. Their theorem versions and source-contract hashes match the separate supplied dependency bundle. The bundle contains common definitions and statements explicitly identified as excerpts of those promoted premises. Its literal seeds, catalog masks, attainment witness and numerical values belong to this expressly allowed promoted-statement interface; the brief does not introduce them as unpromoted hints. The candidate identifies the same eight direct premises. This is a comparison of the provided interfaces, not an independent authentication of promotion or a source-proof audit.

6. **Comparison with candidate-specific content: PASS.** The candidate's derivations in Sections 3–8 are absent from the contract and brief. In particular, the brief supplies no linear-coordinate proof, ambient lift identity, decomposition of the local mask group, reversal calculation, inverse-action calculation, class-renaming construction, ordered connected-leaf case split, convex-combination derivation, affine-matrix indexing choice or verification calculation. Those remain work for reconstruction, using only the authorized objects and promoted statements. Candidate section titles or candidate prose have not been copied as hints.

7. **Isolation: PASS within the available session record.** The checker used only the assignment, governing role instructions and the five file inputs listed in the manifest. It read no source proof, registry, audit checklist, earlier audit, search discussion, author defense, inventory or other candidate. It spawned no child, used no web access and performed no mathematical computation. Output staging and its readback are administrative operations recorded separately from evidence inputs.

## Limits

This acceptance applies only to the exact candidate, contract, brief and dependency-bundle versions and hashes in the manifest, with fixed statement revision `S-0001`. It does not transfer to an edited version. The source-contract paths in the dependency bundle were treated as inert identities and were not opened. Any mathematical mismatch, invalid dependency status, incomplete proof or failure of independent reconstruction remains for the relevant subsequent verification roles.
