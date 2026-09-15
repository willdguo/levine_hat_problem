# Leakage input manifest — `INC-SPARSE-CYCLE-001` v1

Role: fresh leakage checker. Scope: reconstruction-brief and claim-contract leakage only.

The checker received the root assignment, the campaign instructions, and the following authorized files. Their bytes were read directly and their SHA256 values were verified against the assignment:

- `STATEMENT.md`: SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_SPARSE_CYCLE_v1/CANDIDATE_PROOF_v1.md`: SHA256 `3dde5e96fb2ae807f1d75644e12a13dc4cc852d9f75af63070a38a17553774ef`.
- `CANDIDATES/INC_SPARSE_CYCLE_v1/CLAIM_CONTRACT_v1.md`: SHA256 `99affdce2b6b1310c93672587bfa157a2d48aa6d0d9f41d5275ba189e09b3b86`.
- `CANDIDATES/INC_SPARSE_CYCLE_v1/PREAUDIT_BRIEF_v1.md`: SHA256 `03ecf2dc6c418332ce60a5bf92ffd4aeadd2138b7e5ae65ddd5899fbc9481306`.

No references were followed. No author manifest, other candidate, existing audit record, route artifact, registry, failed-route record, or campaign state was read. No web, child agent, mathematical computation, or other collaborator was consulted. A failed attempt to invoke `python` returned only a command-not-found message; the authorized file read and hashing were then performed with `python3`.

Outputs authored in this role: `LEAKAGE_v1.md` and this manifest in `AUDITS/INC_SPARSE_CYCLE_v1/`. This manifest does not claim a mathematical audit or confer a mathematical status.
