# Leakage review — `INC_SMALL_COMPRESSION_v1`, version 1

Boundary verdict: **PASS**. This is a reconstruction-input boundary review only. It does not assess mathematical correctness and does not advance the candidate's status, which remains **candidate**.

## Exact binding and authorized inputs

The review is bound to claim contract `INC-SMALL-COMPRESSION-001`, version 1, and exactly the following file bytes:

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/CANDIDATE_PROOF_v1.md`, SHA256 `f8368751bc88979143d3b2c35f71750521312df70185d1c803f6c533d7f4699a`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/CLAIM_CONTRACT_v1.md`, SHA256 `7890d3c3ac86a47785acdb188d93fe5c643dabf074f09104214e89c269687220`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `2d966d730eb7630a4af2f6cbead1480338eecd763d50bc9b4aafb6d6bd52bb10`.

Every observed input hash matches its assignment-pinned hash. There are no promoted dependencies. The complete input accounting is in `AUDITS/INC_SMALL_COMPRESSION_v1/LEAKAGE_INPUT_MANIFEST_v1.md`.

## Contract boundary

The contract specifies the graph, the labelling, the probability space, the event, the universal quantifiers, and the required final bounds for the stated vertex counts. Its final sentences give assignment coverage, the empty-support convention, the absence of extra labelling assumptions, and the boundary excluding a token-score or full-target conclusion. These are hypotheses, definitions, edge conventions, and required outputs rather than proof steps.

Comparison with the candidate's theorem confirms that the contract carries the same requested theorem. The numerical bounds and displayed formulas in the contract are therefore the claim itself, not leaked intermediate calculations or witnesses. The contract contains no compression lemma, clique-count bound, overlap inequality, incidence bound, intermediate rank classification, or derivation sequence from the candidate.

## Brief boundary

The brief has exactly two numbered, one-sentence strategy hints. Its other text gives its identity, its claim-contract reference, the reconstruction task, and the absence of promoted dependencies.

- Hint 1 names neighbor-transfer graph compressions and universal vertices. It supplies no assertion that a transfer preserves a property, no monotonicity conclusion, no construction instructions, and no numerical or quantified intermediate result.
- Hint 2 names singleton-vertex cuts, hyperplane component ranks, and isolated vertices. It supplies no relation among these notions, no overlap bound, no rank case split, and no incidence calculation.

Both hints are lists of relevant notions. They name permitted definitions or mechanisms without asserting any unpromoted mathematical claim. Their numbering does not prescribe an ordered derivation: neither sentence contains an instruction to perform one operation before another. Neither sentence contains an equation, calculation, witness value, case split, quotation, or paraphrase of a candidate proof assertion. Sharing the names of the advertised notions with the candidate is precisely the permitted naming of definitions, rather than disclosure of the candidate's intermediate claims.

The contract reference supplies only the contract reviewed above. No referenced source, candidate input manifest, or dependency file was opened.

## Disposition

Accept `PREAUDIT_BRIEF_v1.md`, with the exact hash above, for proof-blind reconstruction of `CLAIM_CONTRACT_v1.md`, with the exact hash above. This verdict authorizes no mathematical status advancement and is valid only for the reviewed bytes. A mathematical edit or a change to reconstruction inputs requires a new version and a new boundary review.

The serialized record and manifest were inspected as staged files before these immutable versions were frozen. No existing immutable audit record was overwritten.
