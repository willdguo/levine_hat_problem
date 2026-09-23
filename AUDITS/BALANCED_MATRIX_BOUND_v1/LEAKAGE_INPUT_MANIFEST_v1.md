# Leakage input manifest — version 1

Role: fresh isolated leakage checker. Bound candidate: `BALANCED_MATRIX_BOUND_v1`. This manifest records every external mathematical input actually read for this check. The checker received the role assignment and the campaign's instruction context, but no inherited search discussion. No promoted dependency statements were supplied, because the contract lists none.

## Exact mathematical inputs

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md`, SHA256 `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677`.
- `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`.
- `CANDIDATES/BALANCED_MATRIX_BOUND_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `01573d78ad963e61722929573ffe5193aa07a1d8644027e15956d0d07f9c68d0`.

All four inputs were read in full, and their actual file hashes matched the assignment. No referenced source was followed. No other candidate, source draft, proof-author manifest, checklist, registry, search transcript, prior audit, or agent message was read. No child, agent inventory, web request, or mathematical computation was used. File hashing and serialization checks were administrative operations only.

## Output scope

The corresponding verdict is `AUDITS/BALANCED_MATRIX_BOUND_v1/LEAKAGE_v1.md`. It checks only information leakage and contract scope. It expresses no mathematical correctness verdict and advances no mathematical status. Both records were inspected as serialized UTF-8 bytes before being frozen.
