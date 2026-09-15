# Leakage input manifest — `INC-SIMPLE-SMALL-CUTS-001`, version 2

Role: fresh isolated leakage checker, `/root/leak_small_cuts_v2`.

This record is bound to `CANDIDATE_PROOF_v1.md`, `CLAIM_CONTRACT_v1.md`, and `PREAUDIT_BRIEF_v2.md` in `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/`. The role received the parent assignment specifying the permitted inputs, expected hashes, leakage rules, and required output paths, together with the session's fixed procedural instructions. No search discussion, author defense, previous audit, reconstruction, registry, source reference, other candidate, agent inventory, web result, or computation was inspected.

## Complete mathematical file inputs

| Input | SHA256 |
| --- | --- |
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CANDIDATE_PROOF_v1.md` | `ed727f4f42e71aaa2a67bf7178db3e456b18d7431ece510bddbf36f2fa26cc87` |
| `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CLAIM_CONTRACT_v1.md` | `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503` |
| `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/PREAUDIT_BRIEF_v2.md` | `5178efbf7e38d0a6092fa69a3a23c4b4298461f5b00645931e582d8f8dc38d65` |

All four files were read in full. The three supplied expected candidate-bundle hashes match the bytes read. References within these files were not followed. The fixed statement's supplied bytes were preserved without normalization.

## Tool and output scope

Only working-directory confirmation, the authorized file reads, SHA256 hashing, and creation and read-back of the two assigned output records were performed. An initial invocation of the unavailable `python` executable failed before any file read; `python3` then performed the authorized operations. No child agent was used.

The output files are `AUDITS/INC_SIMPLE_SMALL_CUTS_v1/LEAKAGE_v2.md` and this `AUDITS/INC_SIMPLE_SMALL_CUTS_v1/LEAKAGE_INPUT_MANIFEST_v2.md`. They are created exclusively, so an existing version cannot be overwritten. Their actual written text is read back before this check is frozen.
