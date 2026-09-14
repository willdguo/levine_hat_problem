# Comparison input manifest: R-ZEROSHARP-AVG-WEAK-001 v2, \(A_4\le2415/224\), \(V_2\le805/2240\)

Status: **frozen comparison allowlist**.

The fresh comparator may inspect only these exact inputs:

| role | path | bytes | LF | SHA-256 |
|---|---|---:|---:|---|
| fixed statement | `PROOF_WEAK/STATEMENT_WEAK.md` | 3,061 | 70 | `968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4` |
| exact contract | `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CLAIM_CONTRACT_v2.md` | 5,897 | 112 | `372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842` |
| exact promoted/source statements | `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PROMOTED_DEPENDENCIES_v2.md` | 7,471 | 159 | `07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91` |
| exact candidate proof | `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CANDIDATE_PROOF_v2.md` | 9,135 | 256 | `daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62` |
| candidate input/package manifest | `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PACKAGE_MANIFEST_v2.sha256` | 1,008 | 10 | `46d48fd28ae976f7a1efdaae0a89539ea4b3f5ad3e724175b1972a7b1641fdbd` |
| accepted brief | `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PREAUDIT_RECONSTRUCTION_BRIEF_v2.md` | 738 | 16 | `70189933f97ee711fdf0c72b85aa427785219eb2b5797a75cd526264cb5f5281` |
| reconstruction input manifest | `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_reconstruction_input_manifest_v1.md` | 1,567 | 23 | `a0078ff85740c80a171177efff1e7094160b0488bb0fffed1da05b3189561149` |
| proof-blind reconstruction | `AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_reconstruction_v1.md` | 13,304 | 327 | `7c8e99b911e3b6dfed3073fc6312f9a4b98dff5a7452d9bfab5aee7d868c528e` |

The comparator must authenticate every input; check the reconstruction's mathematical correctness;
map every hypothesis, quantified object, endpoint convention, catalog object, group action,
restriction law, dependency, conclusion, required output, edge case, and nonclaim between the
candidate and reconstruction; and check that the reconstruction implements the accepted brief's
mechanism. It must explicitly test literal catalog identity, the maximum/expectation direction,
the all-fifteen nonsharp case, and every rational simplification. Enumerate all defects rather than
stopping at the first.

A changed claim, mechanism, dependency, or scope is a comparison `FAIL` and must start its own
candidate cadence; a different presentation of the same complete argument is allowed. Do not read
the source PDF, leakage or hostile audits, routes, REGISTRY, FAILED, other candidates, search
transcripts, or author commentary.

Write the exact version-bound verdict to
`AUDITS/R-ZEROSHARP-AVG-WEAK-001_v2_comparison_v1.md`.
