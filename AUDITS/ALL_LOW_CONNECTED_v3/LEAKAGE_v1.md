# Leakage check — ALL-LOW-CONNECTED-001 version 3

Verdict: **PASS** for the exact version-bound theorem-identity and reconstruction-boundary checks below. The mathematical claim remains **candidate**. This is not a mathematical correctness audit, and it does not promote any claim.

## Scope and isolation

This fresh checker received the root assignment and read only the five authorized mathematical input files listed below, in full. The first combined display truncated part of the candidate; subsequent two-part displays covered every candidate line. No referenced source contract, source proof, author manifest, route, registry, prior audit, other candidate, agent inventory, or web resource was inspected. There was no mathematical computation or child-agent delegation.

The exact complete input manifest is `AUDITS/ALL_LOW_CONNECTED_v3/LEAKAGE_INPUT_MANIFEST_v1.md`. Each hash below was computed from the actual input bytes and matches the assigned hash.

| Input | SHA256 |
| --- | --- |
| `STATEMENT.md`, revision `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/ALL_LOW_CONNECTED_v3/CANDIDATE_PROOF_v3.md` | `5343219f8747932e88a5572647c95d306d2bcf11d691aaa2dbdce1081b1ba718` |
| `CANDIDATES/ALL_LOW_CONNECTED_v3/CLAIM_CONTRACT_v3.md` | `6a02b2fa85cd19aea4aa46e2f74eac36b37a1a0abc3e9522e3c5847a90fbc67b` |
| `CANDIDATES/ALL_LOW_CONNECTED_v3/PREAUDIT_BRIEF_v3.md` | `8d89151c9ece21ea669df17d7be7bb8e0019ff51a2ffc374e064092b65d4172d` |
| `CANDIDATES/ALL_LOW_CONNECTED_v3/PROMOTED_DEPENDENCIES_v3.md` | `3f6367fcada4b6064d62962f72343baed939caa5532a8cc1d801abd5d55bafa4` |

## Exact theorem identity: PASS

The contract and the candidate theorem in Section 2 both quantify every partition of the thirty labelled tokens over \(V=\mathbb F_2^4\) into nonempty original classes, assume separation at every frequency and connectedness of the original class multigraph, assume every actual hyperplane-restricted score is at most \(5\), and conclude \(A_4(\pi)\leq171/16\). The candidate's final statement at lines 312–318 repeats precisely that domain and conclusion.

Both score definitions use independent fair bits on original classes, every original bit assignment, all sixteen ambient rows including zero, and binary token values interpreted as integers. The contract defines local scores using all functionals on the actual restricted hyperplane, with surviving original classes retained. Candidate Section 2 states the same restrictions and explains its ambient-row representation; this check records the stated object correspondence without auditing that explanation.

The contract expressly limits its output to the connected all-separated, all-local-score-at-most-five theorem. It does not claim the full fixed campaign target, disconnected cases, the identification of nonsharpness with its numerical local-score hypothesis, or the infinite-game conclusion. Thus its relationship to `STATEMENT.md` is honestly identified as an auxiliary theorem with the stated additional hypotheses. No widening of the exact claim occurs in the candidate's opening or closing theorem statements.

## Contract boundary: PASS

The contract contains the final quantified objects, token-score and restriction definitions, original probability laws, hypotheses, conclusion, required output, explicit scope limitations, and the exact list of six declared promoted dependencies. Its numerical formulas are definitions, hypotheses, and the final theorem conclusion. It contains no assertion about a cut-support probability, paired-loss inequality, numerator-rounding step, conditional quotient, graph multiplicity classification, or other intermediate bridge that the reconstruction would otherwise need to establish.

The final dependency paragraph identifies only the six promoted statement versions and their authorized statement bundle. It contains no ordering for applying them and no proof instructions.

## Reconstruction brief boundary: PASS

The brief contains exactly three numbered one-sentence hints:

1. “The complement of an original class-bit assignment replaces every bit by its opposite.”
2. “The range of a score is its maximum minus its minimum.”
3. “A quotient vector space identifies vectors whose difference belongs to the specified subspace.”

These are definition-level reminders about complementation, range, and quotient spaces. They state no problem-specific intermediate conclusion. Their numbering does not prescribe an ordered derivation: none says to perform an operation, infer an inequality, select a subspace, or apply a dependency next.

In comparison with the candidate, the brief omits the complement score identities, any relation between local and global ranges, the support-badness event or its consequence, the selected quotient subspace or conditioning event, the multiplicity split, all rounding calculations, and every witness or threshold used in the proof. The generic definitions overlap the proof's vocabulary as permitted definition hints; they do not quote or paraphrase a candidate derivation or intermediate mathematical claim. There is no equation, calculation, witness value, case split, or unpromoted intermediate lemma in the hints.

The brief's introductory sentence identifies the exact contract and the six-statement dependency bundle without importing any further material.

## Dependency-bundle boundary: PASS

The dependency bundle has exactly six sections, each comprising a theorem identity and source-contract hash, declared promoted status, declared dependency list, complete quantified definitions and hypotheses, and required final conclusion or output. It supplies no proofs and no instructions for applying those statements to the candidate.

The bounds and parameter alternatives in these sections are the stated final outputs of the permitted promoted dependencies. The bundle does not combine their constants, classify the candidate's class graphs, condition its original bits, introduce its incidence-loss inequality, or specify how its score numerator should be rounded. In particular, the candidate's Section 1 sentence directing the reader to its Section 6 is absent from the reconstruction-facing dependency bundle.

This check accepts the six promotion labels and source-contract identities as the supplied dependency declarations. It does not independently verify promotion records or source-contract fidelity because those records and contracts were not authorized inputs.

## Disposition

The exact `PREAUDIT_BRIEF_v3.md` and `CLAIM_CONTRACT_v3.md` pass this leakage boundary against the exact `CANDIDATE_PROOF_v3.md` and `PROMOTED_DEPENDENCIES_v3.md` named above. The candidate can proceed to the remaining cadence with these unchanged input versions. No hostile audit, independent reconstruction, comparison, checklist supplement, or outside-family audit is certified by this record. Claim status remains **candidate**.
