# Leakage check — version 2

Verdict: **PASS**, limited strictly to reconstruction-brief leakage and theorem-contract scope. This is not a correctness review. The mathematical status of `BALANCED_MATRIX_BOUND_v1` remains **candidate**.

## Exact version binding

- Candidate: `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md`, SHA256 `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677`.
- Contract: `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`.
- Brief: `CANDIDATES/BALANCED_MATRIX_BOUND_v1/PREAUDIT_BRIEF_v2.md`, SHA256 `3781680a68168504e3640fcd3b45828a7e236cf9e4325fde4d809070b72528e4`.
- Fixed statement: `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Complete input manifest: `AUDITS/BALANCED_MATRIX_BOUND_v1/LEAKAGE_INPUT_MANIFEST_v2.md`, SHA256 `2225ef971a67fcdb2eb73ba04faa66823f123d5865b605aee50f117783107863`.
- Promoted mathematical dependencies: none.

## Contract boundary

The contract presents one standalone theorem. It specifies all quantified parameters (\(m\) positive and even; \(n\) positive), the balanced binary matrix with labelled pairwise distinct columns and permitted repeated rows, every partition of the column labels, the independent fair bits indexed by actual classes, the maximum over all rows, and the full measurable infinite-stack game. It explicitly includes every permitted class count, unbounded measurable strategies, and completed-measure or almost-everywhere conventions.

The required output is exactly the single inequality stated in the contract. The contract does not insert a proof construction, intermediate estimate, auxiliary lemma, witness, ordered derivation, or partition chosen by a strategy. Its formulas define objects, state the balance hypothesis, or give the requested conclusion. The measurable-version language specifies the strategy conventions to be covered; it supplies no version construction or derived intermediate assertion. Its final exclusions clarify the requested theorem's scope rather than add a mechanism. The candidate's theorem and the contract identify the same requested objects and inequality; this observation does not certify the proof.

## Brief boundary

The brief contains an exact candidate identifier, the exact contract filename and hash, the instruction to reconstruct the complete contract, the absence of promoted dependencies, and the literal line `Strategy hints: none.` It therefore contains zero strategy hints, satisfying the limit of at most three one-sentence hints.

There is no unpromoted intermediate assertion, ordered derivation, case split, calculation, equation, witness value, or quotation/paraphrase of the candidate's proof in the brief. The references to hypotheses, quantifier ranges, definitions, conventions, and required output are generic reconstruction requirements and do not communicate a proof step. The exact theorem is supplied by its contract, which the checker separately assessed as theorem-only above.

## Scope and serialization

This verdict licenses only use of this exact brief and contract as the proof-blind reconstruction input. It does not certify any mathematical assertion, validate the candidate, advance a status label, or replace any subsequent hostile audit, reconstruction, comparison, or checklist supplement.

The newly serialized report and manifest were inspected for literal backticks, literal LaTeX delimiters, forbidden control characters, and exact version/hash references. They were created without overwriting any earlier record.
