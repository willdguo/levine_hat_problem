# Leakage verdict — `INC-SPARSE-CYCLE-001` v1

Verdict: **PASS** for the exact claim contract and reconstruction brief named below, against the exact candidate named below. This is a protocol verdict only; it does not verify the theorem or advance its **candidate** status.

## Exact inputs

- Fixed statement: `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Candidate: `CANDIDATES/INC_SPARSE_CYCLE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `3dde5e96fb2ae807f1d75644e12a13dc4cc852d9f75af63070a38a17553774ef`.
- Contract: `CANDIDATES/INC_SPARSE_CYCLE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `99affdce2b6b1310c93672587bfa157a2d48aa6d0d9f41d5275ba189e09b3b86`.
- Brief: `CANDIDATES/INC_SPARSE_CYCLE_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `03ecf2dc6c418332ce60a5bf92ffd4aeadd2138b7e5ae65ddd5899fbc9481306`.
- Input-accounting record: `AUDITS/INC_SPARSE_CYCLE_v1/LEAKAGE_INPUT_MANIFEST_v1.md`.

## Contract boundary

The contract identifies the quantified graph and bijective labeling, defines the cut-frequency set and affine sets, specifies the random bits, states the graph hypotheses and universal probability conclusion, clarifies the included edge cases and excluded assertions, and declares the required proof output and empty promoted-dependency list. Its formulas are the exact theorem's hypotheses, definitions, and required conclusion. It states no intermediate result, proof identity, proposed witness, or derivation. Its scope clarification does not encode a proof step.

## Brief boundary

The brief incorporates the exact contract and gives exactly two one-sentence hints:

1. “Use the binary cycle space to count incidence with frequency hyperplanes.”
2. “Apply elementary finite vector-space counting to the supports allowed by the graph's multiplicity hypothesis.”

Both name broad methods and existing objects. The numbering enumerates hints; neither sentence supplies an ordered derivation step or an intermediate assertion that the reconstructor could cite. Neither specifies a case split, equation, calculation, numerical witness, or conclusion beyond the contract. They do not quote or paraphrase a substantive proof passage. The shared terminology is the generic strategy naming explicitly permitted by the role assignment.

In particular, the brief does not disclose the candidate's local-event probability identity, its exact cycle-incidence identity, the asserted sum-free property, the support classifications used to establish that property, or the final counting inequalities. These are observations about what the brief withholds, not endorsements of their mathematical correctness. This leakage record must not be supplied to the proof-blind reconstruction role.

The opening contract reference and closing instruction are input-scope declarations, not additional strategy hints. The checker found no prohibited leakage in the authorized files.

## Scope of acceptance

The accepted reconstruction inputs are the fixed statement, the exact contract, and the exact brief above, with no promoted dependencies. The candidate's mathematical validity remains for hostile audit, independent reconstruction, and comparison. No mathematical audit or promotion was performed here.
