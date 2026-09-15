# Hostile input manifest — `INC-SIMPLE-SMALL-CUTS-001`, version 1

Role: fresh isolated hostile auditor. Exact verdict: **PASS**, restricted to the mathematical validity of the candidate against its exact contract. The candidate's status remains **candidate**.

## External file inputs actually read

| Input | Revision or version | SHA256 |
| --- | --- | --- |
| `STATEMENT.md` | `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `AUDIT_CHECKLIST.md` | `AC-0009`, including `AC-001` through `AC-038` | `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200` |
| `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CLAIM_CONTRACT_v1.md` | `INC-SIMPLE-SMALL-CUTS-001`, version 1 | `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503` |
| `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CANDIDATE_PROOF_v1.md` | `INC-SIMPLE-SMALL-CUTS-001`, version 1 | `ed727f4f42e71aaa2a67bf7178db3e456b18d7431ece510bddbf36f2fa26cc87` |

The three pinned hashes supplied by the assignment matched before the audit and when rechecked after writing its record. The statement hash was measured at both reads and remained unchanged.

## Non-file inputs and restrictions

- The root's audit assignment specified the four-file allowlist, the candidate and contract hashes, checklist revision and hash, the absence of promoted dependencies, the required analytic-only hostile checks, and the two output paths.
- Inherited session and user instructions supplied the campaign protocol, role boundaries, and original target. No search discussion or producing-route content was supplied to this role.
- Promoted dependency inputs: none.
- No reference in an allowed file was followed. In particular, the author's provenance manifest and the reconstruction brief were not read.
- No source, route, registry, state, evidence, other candidate, other audit, or reconstruction record was read. No web search, child agent, or agent inventory was used.
- No mathematical program, enumeration, calculator, solver, or experiment was run. Tool use was limited to file reads, existence checks, hashing, and creation and inspection of these two audit records.

## Outputs and output inspection

- `AUDITS/INC_SIMPLE_SMALL_CUTS_v1/HOSTILE_v1.md`, SHA256 `7adb9e264e5d102d45f7737b2fc6e239c99312e53a49c75f457a94a3484d73cf`, is the immutable mathematical audit record.
- `AUDITS/INC_SIMPLE_SMALL_CUTS_v1/HOSTILE_INPUT_MANIFEST_v1.md` is this immutable manifest.
- Both output paths were checked absent before creation. The records were written by literal patch, and their saved text was read back for inspection of LaTeX delimiters and backslashes. Reading this role's own newly written records is output inspection, not an additional external mathematical input.

The verdict checks the exact auxiliary graph theorem only. Separate leakage review, independent reconstruction, comparison, checklist supplementation when applicable, and promotion remain outside this role's action.
