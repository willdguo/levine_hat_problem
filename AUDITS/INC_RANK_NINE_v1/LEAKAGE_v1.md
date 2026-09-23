# Leakage check — `INC_RANK_NINE_v1`, record `v1`

Verdict: **PASS**.

This verdict applies only to the exact `CLAIM_CONTRACT_v1.md` and `PREAUDIT_BRIEF_v1.md` versions listed below, checked against the exact candidate proof and fixed statement listed below. It is a protocol verdict, not a mathematical audit and not an advancement of any mathematical claim's status.

## Exact inputs

- `STATEMENT.md` — SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_RANK_NINE_v1/CANDIDATE_PROOF_v1.md` — SHA256 `a5832f054d7fa2c03acda0153f3ab19568296c3b6e9ebd55ec2b5a9345c5dd39`.
- `CANDIDATES/INC_RANK_NINE_v1/CLAIM_CONTRACT_v1.md` — SHA256 `ded9b44f64a8f4d5f7a4febd9ceffbd0ac584f81a0624aab5c0b1d256df461b9`.
- `CANDIDATES/INC_RANK_NINE_v1/PREAUDIT_BRIEF_v1.md` — SHA256 `4c9990f4ccb34926377f85dbeb0e0f33a3d6bee2ac023cdeb647791970c81ad1`.

## Evidence and boundary checks

The contract states a single universally quantified theorem: a connected loopless multigraph on ten vertices with fifteen distinctly labelled edges and at least fourteen distinct endpoint pairs, independent fair vertex bits, the cut-label support and affine sets, and the lower probability bound \(99/256\). Its parallel-edge convention, empty-support convention, quantifiers, absence of orientation or local-score hypotheses, and required proof output clarify the theorem rather than supply a proof roadmap. It names no promoted dependency and discloses no intermediate lemma, decomposition, witness, or derivation. The formulas in the contract are definitions and the final theorem, which the assignment expressly permits.

The brief contains exactly three numbered strategy hints, each one sentence. Hint 1 names the graph's binary cut and cycle spaces. Hint 2 asks for a relation between frequency hyperplanes and edge-induced subgraphs. Hint 3 proposes using bridge structure and low-rank subgraphs to bound a union of vanishing cuts. These are generic mechanisms: none asserts a bound on a local rank, a number of hyperplanes, a bridge count, a dimension, or a union cardinality. They supply no equation, calculation, witness value, ordered derivation step, or proof-specific case split. The hints do not quote or paraphrase an unpromoted intermediate claim from the candidate.

In particular, the brief does not disclose the candidate's multiplicity dichotomy, classification of local rank-three graphs, cyclic-line bounds, rank-four intersection conclusions, bridge-count cases, or intermediate numerical cut counts. Those remain information seen by this leakage checker in the candidate, not information authorized for reconstruction. The third hint remains a description of the general cut-space and bridge mechanism rather than an assertion that any needed intermediate bound holds.

The introductory demand to reconstruct the exact contract, including its bit law and numerical conclusion, is a requirement to prove the stated theorem; it adds no mathematical hint. The final paragraph is an input-isolation instruction. The reconstruction brief names no external result as a premise.

## Disposition

The frozen brief `PREAUDIT_BRIEF_v1.md` passes the stated leakage boundary for reconstruction of the frozen contract `CLAIM_CONTRACT_v1.md`. No replacement brief is required by this check. Mathematical correctness, hostile audit, independent reconstruction, comparison, and any eventual promotion are outside this verdict.

The complete exposure record is `LEAKAGE_INPUT_MANIFEST_v1.md` in this directory.
