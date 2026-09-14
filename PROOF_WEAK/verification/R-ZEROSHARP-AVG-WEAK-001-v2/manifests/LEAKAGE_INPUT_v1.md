# Leakage-check input manifest: R-ZEROSHARP-AVG-WEAK-001 v2, \(A_4\le2415/224\), \(V_2\le805/2240\)

Status: **frozen input manifest**.

The fresh leakage checker may read only these exact files:

| input | bytes | LF | SHA-256 |
|---|---:|---:|---|
| `PROOF_WEAK/STATEMENT_WEAK.md` | 3,061 | 70 | `968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CLAIM_CONTRACT_v2.md` | 5,897 | 112 | `372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CANDIDATE_PROOF_v2.md` | 9,135 | 256 | `daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PROMOTED_DEPENDENCIES_v2.md` | 7,471 | 159 | `07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PREAUDIT_RECONSTRUCTION_BRIEF_v2.md` | 738 | 16 | `70189933f97ee711fdf0c72b85aa427785219eb2b5797a75cd526264cb5f5281` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PACKAGE_MANIFEST_v2.sha256` | 1,008 | 10 | `46d48fd28ae976f7a1efdaae0a89539ea4b3f5ad3e724175b1972a7b1641fdbd` |

The checker must compare the brief against the candidate and contract and return an exact
version-bound `PASS` or `FAIL`. A hint fails if it states or paraphrases any unpromoted intermediate
claim, ordered derivation, case split, calculation/equation, witness, or candidate-only assertion.
It may also report any input-identity failure. It must not perform the hostile mathematical audit.
It must enumerate all defects rather than stop at the first.

Output path:
`AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_leakage_check_v1.md`.
