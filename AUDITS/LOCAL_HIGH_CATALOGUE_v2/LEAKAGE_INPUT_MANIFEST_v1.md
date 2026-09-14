# Local high catalogue v2 — leakage input manifest v1

Audit task: `/root/leak_local_catalogue_v2`.
Input root: `/Users/williamguo/Documents/codex/Levine Hat Problem`.
Statement: S-0001. Claim: LHC-1. Candidate version: LOCAL_HIGH_CATALOGUE_v2.

These are the complete substantive inputs inspected for this isolated leakage check. Each supplied expected SHA256 matched the actual file bytes before judgment and matched again immediately before saving these artifacts. Paths are relative to the input root; hashes bind exact bytes, not merely filenames.

| Input | Actual and assigned SHA256 | Bytes | Lines | Verification |
|---|---|---:|---:|---|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` | 6546 | 61 | MATCH |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md` | `22d1ae4df759c3b3bb7737e48cda0d9b5638e5b079a53525586a7e2d590194a6` | 33959 | 263 | MATCH |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md` | `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a` | 5347 | 74 | MATCH |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/PREAUDIT_BRIEF_v2.md` | `747cc720d3c01e429e271fa821c70459d055eb21eb49d3fdccc720cc8a0711b6` | 310 | 8 | MATCH |

Read record: the four files were hashed and displayed in the listed order. Because the combined display was truncated, candidate-proof lines 95–195 were displayed separately, completing inspection of the candidate. Administrative re-reading of the same four byte streams supplied this manifest's final hash, byte-count and line-count verification.

No references were followed. No existing manifest, previous version, audit, registry, source program, computation output, or outside mathematical input was read. No mathematical program was executed and no child agent was used. Directory creation, exact input hashing, numbered text display, output creation, read-only permissions and output hashing are administrative operations only.

Outputs are newly created with exclusive creation, then made read-only: `AUDITS/LOCAL_HIGH_CATALOGUE_v2/LEAKAGE_v1.md` and this `LEAKAGE_INPUT_MANIFEST_v1.md`. The leakage decision confers no mathematical status; LHC-1 remains candidate.
