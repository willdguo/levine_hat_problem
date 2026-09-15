# Leakage check — version 1

Exact verdict: **FAIL — reconstruction brief crosses the literal paraphrase boundary**.

Bound candidate: `BALANCED_MATRIX_BOUND_v1`. This is a protocol verdict only; the mathematical assertions remain **candidate**. The exact inputs and their verified hashes are recorded in `LEAKAGE_INPUT_MANIFEST_v1.md` in this directory.

## Contract scope

The exact contract `CLAIM_CONTRACT_v1.md`, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`, passes the scope check. It gives the matrix hypotheses, labelled row and column objects, all partitions and their shared class bits, the strategy and measure conventions, the quantifiers, and the sole required final bound. It does not supply an auxiliary inequality, an intermediate probabilistic claim, a row-sampling construction, or a numerical specialization. The statement about measurable versions specifies the included strategy convention rather than furnishing its proof.

## Brief boundary

The exact brief `PREAUDIT_BRIEF_v1.md`, SHA256 `01573d78ad963e61722929573ffe5193aa07a1d8644027e15956d0d07f9c68d0`, contains one one-sentence strategy hint:

> Consider independently sampled rows of a balanced binary matrix.

The sentence meets the numerical hint limit. It states no equation, witness value, intermediate inequality, or case split. Nevertheless, it selects and paraphrases the candidate's concrete initial coupling construction. In the candidate section titled “The coupled stacks have the game's exact distribution,” the proof says:

> Take a sequence \(R=(R_k)_{k\in\mathbb N}\) of independent uniform elements of \(\{1,\ldots,m\}\).

The candidate then uses these elements as row indices. Thus “independently sampled rows” is a compressed paraphrase of the proof's specified random-row construction. Neither independently sampled rows nor such a sampling procedure appears among the contract's definitions; there are no promoted dependencies from which the instruction could be named. Under the instruction's express prohibition on a quotation or paraphrase from the candidate, this is disallowed even though it is a short and otherwise plausible high-level hint. This verdict applies the literal restriction; it does not infer any mathematical defect in the construction or theorem.

The surrounding brief adds no separate mathematical leakage: it identifies the claim, the allowed reconstruction inputs, and the required complete reconstruction without supplying further proof content.

## Required repair and fixed-version effect

Replace the brief with a new immutable version and rerun leakage checking before reconstruction. Removing the hint entirely would avoid this identified disclosure while preserving the contract and the requirement to reconstruct a complete argument. The present failure remains attached to `PREAUDIT_BRIEF_v1.md`; an unchanged brief must not be resubmitted merely to obtain a different verdict. No hostile-audit, reconstruction, comparison, verifier-backed, promoted, or outside-family conclusion is asserted here.
