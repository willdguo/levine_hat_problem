# Hostile-audit input manifest — `INC-SPARSE-CYCLE-001` v1

Audit output: `AUDITS/INC_SPARSE_CYCLE_v1/HOSTILE_v1.md`.

Role: fresh hostile auditor, task `/root/hostile_sparse_cycle`. This is a same-model-family audit and does not supply the status **independently audited**. The candidate's status remains **candidate** pending the complete verification cadence.

## Authorized and actually read mathematical inputs

The following four files were read in full. Each actual SHA256 matched the assignment's pinned SHA256 before the mathematical audit.

| Input | Exact revision | Actual SHA256 |
|---|---|---|
| `STATEMENT.md` | `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `AUDIT_CHECKLIST.md` | `AC-0009`, all items `AC-001` through `AC-038` | `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200` |
| `CANDIDATES/INC_SPARSE_CYCLE_v1/CLAIM_CONTRACT_v1.md` | `INC-SPARSE-CYCLE-001` v1 | `99affdce2b6b1310c93672587bfa157a2d48aa6d0d9f41d5275ba189e09b3b86` |
| `CANDIDATES/INC_SPARSE_CYCLE_v1/CANDIDATE_PROOF_v1.md` | `INC-SPARSE-CYCLE-001` v1 | `3dde5e96fb2ae807f1d75644e12a13dc4cc852d9f75af63070a38a17553774ef` |

Promoted dependencies: none.

## Other context and operations

The auditor received the root's version-bound assignment, the campaign's procedural instructions, and tool/environment instructions. None contained another route's mathematical work or an author defense. The only filesystem operations before writing these two audit records were reading the four inputs, computing their hashes, identifying the working directory, and checking that these two output filenames did not already exist.

No reconstruction brief, reconstruction, other audit, route artifact, registry entry, source proof, author manifest, or author defense was read. No web search, other agent, child agent, agent inventory, or numerical experiment was used. The evidence is the analytic checking recorded in the audit itself; no computation evidence directory was required.

The manifest and audit were newly created; no branch was changed and no existing file was edited.
