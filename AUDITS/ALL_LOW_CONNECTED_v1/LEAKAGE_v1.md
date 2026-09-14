# Frozen leakage review — ALL-LOW-CONNECTED-001 v1

Verdict: **FAIL** for the exact input versions below. This is a leakage determination only. It is not a mathematical audit, reconstruction, comparison, verification, or promotion.

## Exact input boundary

The fresh isolated checker received and read only these four files, with each digest checked before reading and rechecked before freezing this report:

| Input | SHA-256 |
| --- | --- |
| STATEMENT.md (S-0001) | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |
| CANDIDATES/ALL_LOW_CONNECTED_v1/CANDIDATE_PROOF.md | 9432d2ebfe3e23ba5eb1c68700213879dfd4ba25a78815a52b772ef01550a700 |
| CANDIDATES/ALL_LOW_CONNECTED_v1/CLAIM_CONTRACT.md | 80437614d529adbd011c31711cbad23b741e4565227fffdef0fe40a37775b094 |
| CANDIDATES/ALL_LOW_CONNECTED_v1/RECONSTRUCTION_BRIEF.md | 6e3186c722ba578bc26e77681c7268d8eed1f7401632852d750015080c3b0094 |

The immediate manifest is LEAKAGE_v1_INPUT_MANIFEST.json in this directory. No referenced files, source manifests, route material, evidence, other root or audit files, or web material were read. No child agent was used. File reading, line numbering, SHA-256 integrity checks, and report creation were the only executed operations; no mathematical execution occurred. Inputs were not edited.

## Reconstruction brief: PASS

Lines 5–7 contain exactly three numbered, one-sentence generic strategy hints. They concern representing the given class bits with the already-defined class graph, comparing the stated optima under the original law, and retaining exact arithmetic. Numbering these broad hints does not itself specify an ordered mathematical derivation.

The brief supplies no unpromoted intermediate assertion, proof-specific derivation sequence, case split, calculation, equation, witness value, or candidate-proof quotation or substantive paraphrase. Its shared vocabulary names the given objects and generic accuracy constraints; it does not reveal the candidate's particular quantitative statements or case arguments. The title and status sentence are metadata, not extra strategy hints.

## Claim contract: exact claim PASS; proof blindness FAIL

Lines 9–18 give the exact objects, score, class-count range, separation and connectedness hypotheses, all fifteen local-score hypotheses, and conclusion. The equations there are definitions and the claimed bound, not intermediate proof calculations. Lines 22–24 delimit the claim and distinguish it from the full S-0001 target.

However, the contract then exports extra proof instructions beyond the exact claim:

1. Line 28 identifies the planned ingredients in sequence: “original shared-bit incidence and paired loss, support-event estimates, finite graph bounds, actual-class numerator rounding, and exhaustive final coverage of all C and graph multiplicities.” This gives a proof roadmap to a proof-blind reader. It points to the candidate's Section 2 paired-loss mechanism, its support-event sections, graph estimates, and the actual-numerator rounding in Sections 6 and 7.6. In particular, pairing losses and recovering the bound through numerator rounding are not hypotheses or definitions of the exact claim.
2. Line 30 further directs attention to “every affine-space intersection and quotient argument,” “all graph edge-count and bridge cases,” and “integer inequalities with their strict thresholds.” These are proof-specific methods, case categories, and arithmetic targets corresponding to the candidate, rather than information required to state what is to be proved.

These disclosures are located in a “Proof object and acceptance condition” section, but that label does not remove the additional proof information from the contract supplied to a reconstruction worker. The contract's three-hint limit cannot be preserved by moving extra hints into its acceptance conditions.

No claim is made here that these disclosed methods are mathematically valid. Their correspondence to the candidate is checked solely to identify leakage.

## Version-bound outcome and remedy

The package FAILS the leakage gate because the reconstruction input contract encodes extra proof steps, despite its independently acceptable three-sentence brief and clear exact claim. This failure does not refute the claimed theorem or assess the proof's correctness.

For a new frozen version, limit the reconstruction-facing contract to the exact claim, necessary definitions, hypotheses, promoted dependencies, scope, and generic review-status conditions. Keep the candidate-specific ingredient roadmap and audit targets in materials withheld from the proof-blind reconstruction. Obtain a fresh leakage review of that new version before using it as an approved reconstruction input. Do not alter these frozen v1 inputs or this frozen finding to convert the present FAIL into a PASS.
