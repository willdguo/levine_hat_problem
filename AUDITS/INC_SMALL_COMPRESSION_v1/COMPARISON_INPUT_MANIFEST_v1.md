# Comparison input manifest — version 1

Claim identity: `INC-SMALL-COMPRESSION-001`, version 1. Promoted dependencies: none. The mathematical status remains **candidate**.

Bound report: `AUDITS/INC_SMALL_COMPRESSION_v1/COMPARISON_v1.md`, SHA256 `a37d4918e491dfe4b857f49c9440666cb3325cd030169b1f70e69253202329cc`.

The bound report's verdict is **NONVALIDATING**. This report version has a serialization defect: inline math delimiters lost their backslashes during file creation. It is preserved unchanged for the immutable record and is superseded by `COMPARISON_v2.md`, SHA256 `3d09a6a2168584394977a24b9e7e03b14bb8ba9dbb3523d6d7636a051af00fe0`. The repaired version has the same mathematical analysis and verdict; its input and execution record is `COMPARISON_INPUT_MANIFEST_v2.md`.

## All external mathematical inputs actually read

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/CANDIDATE_PROOF_v1.md`, SHA256 `f8368751bc88979143d3b2c35f71750521312df70185d1c803f6c533d7f4699a`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/CLAIM_CONTRACT_v1.md`, SHA256 `7890d3c3ac86a47785acdb188d93fe5c643dabf074f09104214e89c269687220`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `2d966d730eb7630a4af2f6cbead1480338eecd763d50bc9b4aafb6d6bd52bb10`.
- `CANDIDATES/INC_SMALL_COMPRESSION_v1/INPUT_MANIFEST_v1.md`, SHA256 `21f87e3ad9702a90fe3fc7348c5f7f973d79d989bbd63ffb265eb531a0d0de48`.
- `AUDITS/INC_SMALL_COMPRESSION_v1/RECONSTRUCTION_v1.md`, SHA256 `97801421ce0f4a3e971c63a8c62b0bbd21c6814ef502df72cb1537a5937563f1`.
- `AUDITS/INC_SMALL_COMPRESSION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md`, SHA256 `e3e112fc3b6ba1035d71fa1b4c2f8acebc99364c70d7e82fcf920f8b3a776775`.

No referenced files were followed. The first batched read was output-truncated; the missing candidate and contract sections were read separately. Every authorized input was read completely. No additional mathematical input, web source, child agent, inventory, audit verdict, author defense, or search discussion was consulted. The root provided only the isolated assignment, file identities, and protocol requirements.

The comparison was analytic. Tools performed file reading and writing, existence checks, hashing, and serialization inspection only; no mathematical experiment was run. The comparator sent the root a progress message reporting its own mechanism-mismatch finding and received no mathematical information in return. No promotion or outside-family status is claimed.
