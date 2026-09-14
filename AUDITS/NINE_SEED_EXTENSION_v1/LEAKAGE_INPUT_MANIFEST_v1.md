# Leakage input manifest — NINE-SEED-EXTENSION-001 v1

Checker: `/root/leak_nine_seed_v1`.
Purpose: isolated leakage check only.

These are the complete file inputs opened by this checker. Actual SHA256 values were verified against the assigned frozen values before the verdict. No referenced file was followed.

| Input | Version / role | Verified SHA256 |
|---|---|---|
| STATEMENT.md | S-0001; fixed statement and conventions | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |
| CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md | v1; candidate text used only for leakage comparison | 0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff |
| CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md | v1; exact claim and reconstruction domain | e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c |
| CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md | v1; proposed reconstruction hints | afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792 |

No manifest, evidence file, source file, route file, other root file, prior audit, or web resource was read. The statement's reference list and candidate's embedded evidence descriptions were seen only as text inside the authorized inputs; none of those references was opened or independently checked. No child agent was used. No mathematical program, calculation, audit, or reconstruction was performed. Hashing the four inputs and writing this check's artifacts were operational actions only.

This manifest is immutable for this check. Input changes require a new version-bound check.
