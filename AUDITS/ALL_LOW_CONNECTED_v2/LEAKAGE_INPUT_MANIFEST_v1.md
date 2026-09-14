# Leakage input manifest — ALL-LOW-CONNECTED-001 v2 / LEAKAGE_v1

This is the exact and exclusive file-input manifest for the fresh isolated leakage review recorded in `LEAKAGE_v1.md`. Hashes are SHA-256 of raw file bytes. All four expected hashes were supplied in the review assignment and matched on initial inspection and immediately before artifact creation.

Workspace root: `/Users/williamguo/Documents/codex/Levine Hat Problem`.

| Input path, relative to workspace root | Expected SHA-256 | Observed SHA-256 | Bytes | Lines | Verification |
|---|---|---|---:|---:|---|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` | 6546 | 61 | MATCH |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/CANDIDATE_PROOF.md` | `4a9b70648345085be76b7f06aa24d7ca2d5dfc8a1e3e21b6cc641d1d668c0d59` | `4a9b70648345085be76b7f06aa24d7ca2d5dfc8a1e3e21b6cc641d1d668c0d59` | 39241 | 284 | MATCH |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md` | `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f` | `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f` | 1866 | 28 | MATCH |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_BRIEF.md` | `53e8108fb54e46e998b54a5842ac4ac6071b95d4b56276c4a81e41019b446932` | `53e8108fb54e46e998b54a5842ac4ac6071b95d4b56276c4a81e41019b446932` | 377 | 7 | MATCH |

Only these four files were read. References within them were not followed. No manifest, prior version, previous audit, registry, external source, or other conversation was consulted. The review assignment supplied the permitted paths, expected hashes, leakage rules, output paths, and status restriction; it supplied no additional mathematical evidence.

File hashing, text reading, line numbering, and creation of these two review records were administrative only. No mathematical program, search, enumeration, or calculation was executed, and no child agent was used.

This manifest is version-bound to the exact four byte sequences above. It was created as a new file with exclusive-create semantics and made read-only. It confers no mathematical validation or promotion.
