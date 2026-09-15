# Leakage input manifest — version 2

Role: isolated leakage checker. Exact candidate: `BALANCED_MATRIX_BOUND_v1`. Exact brief: `PREAUDIT_BRIEF_v2.md`. Mathematical status is unchanged: **candidate**.

## Complete mathematical input inventory

The checker read the complete byte contents of exactly these four mathematical input files, with SHA256 independently calculated at read time:

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md`, SHA256 `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677`.
- `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`.
- `CANDIDATES/BALANCED_MATRIX_BOUND_v1/PREAUDIT_BRIEF_v2.md`, SHA256 `3781680a68168504e3640fcd3b45828a7e236cf9e4325fde4d809070b72528e4`.

All four observed hashes agree with the assignment's pinned hashes. Promoted mathematical dependencies: none.

## Input isolation

The checker additionally received the isolated role assignment and ambient campaign/tool instructions as procedural authority. No other mathematical file was opened. In particular, no source reference, prior brief, prior leakage record, repair record, registry, search transcript, other agent's content, or other candidate/audit file was read. No directory inventory, agent inventory, child-agent call, web access, or mathematical computation was performed. Byte hashing and artifact serialization were the only computations.

The verdict is recorded in `AUDITS/BALANCED_MATRIX_BOUND_v1/LEAKAGE_v2.md`. Reading back the checker's own newly serialized output for literal-format inspection adds no external mathematical input. Neither output overwrites an earlier record.
