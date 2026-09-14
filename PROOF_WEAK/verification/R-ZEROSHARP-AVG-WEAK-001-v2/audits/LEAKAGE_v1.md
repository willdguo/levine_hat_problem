# Leakage-check verdict: R-ZEROSHARP-AVG-WEAK-001 v2 brief v2

Status: **PASS**.

## Version and scope

This verdict is bound to the frozen input manifest
`R-ZEROSHARP-AVG-WEAK-001_v2_brief-v2_leakage_input_manifest_v1.md`, observed as 1,669 bytes,
23 LF characters, SHA-256
`e40a7843b2e482d575ceb2c29d76a2d8d5d01714f7be0708e2672275a7197e7a`.

The check was confined to that manifest and the six exact files it authorizes. No other candidate,
audit, route, registry, PDF, source contract, or conversation was inspected. This is a leakage check,
not a hostile mathematical audit.

## Input authentication

Every observed identity equals the identity frozen in the governing manifest.

| input | observed bytes | observed LF | observed SHA-256 | result |
|---|---:|---:|---|---|
| `PROOF_WEAK/STATEMENT_WEAK.md` | 3,061 | 70 | `968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CLAIM_CONTRACT_v2.md` | 5,897 | 112 | `372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CANDIDATE_PROOF_v2.md` | 9,135 | 256 | `daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PROMOTED_DEPENDENCIES_v2.md` | 7,471 | 159 | `07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PREAUDIT_RECONSTRUCTION_BRIEF_v2.md` | 738 | 16 | `70189933f97ee711fdf0c72b85aa427785219eb2b5797a75cd526264cb5f5281` | exact |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PACKAGE_MANIFEST_v2.sha256` | 1,008 | 10 | `46d48fd28ae976f7a1efdaae0a89539ea4b3f5ad3e724175b1972a7b1641fdbd` | exact |

There is no input-identity defect.

## Leakage comparison

The brief's authorization paragraph only fixes what a reconstruction agent may read. It states no
mathematical step from the candidate.

1. Hint 1 directs the reconstructor to the hyperplane restrictions and the promoted and source
   statements already named in the contract. Those objects and premises are expressly exposed by
   the contract and frozen dependency view. The hint supplies no unpromoted inference.
2. Hint 2 asks for comparison of the local catalog objects using the exposed encodings and affine
   actions. That is already required by contract section 4(1), and the relevant encodings and
   actions are deliberately exposed in `PROMOTED_DEPENDENCIES_v2.md`. The hint gives neither the
   catalog-identity conclusion nor any intermediate equality, witness, calculation, or proof of it.
3. Hint 3 directs work from the affine-score definitions and rank-four incidence geometry. The
   score definitions and the requirement to prove the rank-four incidence inequality are already
   in the contract. The hint does not disclose the candidate's fixed-state decomposition,
   seven-hyperplane count, maximizing-row choice, inequality chain, induced-bit marginal argument,
   or any equation used to complete that proof.

The brief also does not state or paraphrase the candidate's unpromoted catalog derivation, ordered
analytic derivation, global case execution, rational calculation, witness, or candidate-only
assertion. Any case structure and numerical endpoints visible outside the candidate are already
fixed by the statement and contract, not leaked by the brief.

## Defects

None. This is the complete defect enumeration.

## Exact version-bound verdict

**PASS** — the exact 738-byte, 16-LF reconstruction brief with SHA-256
`70189933f97ee711fdf0c72b85aa427785219eb2b5797a75cd526264cb5f5281` does not leak any
unpromoted intermediate claim, ordered derivation, case split, calculation or equation, witness,
or candidate-only assertion from the exact candidate with SHA-256
`daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62`, relative to the exact
contract and authorized dependency view identified above. Any byte change to a bound input requires
a new leakage verdict.
