# Leakage input manifest — INC-SIMPLE-SMALL-001 version 1

Role: fresh isolated leakage checker. Record version: `LEAKAGE_INPUT_MANIFEST_v1.md`.

## Inputs actually read

- Assignment message naming the four-file allowlist, supplied candidate hashes, disclosure boundary, and required output paths.
- General system/developer instructions and the supplied campaign instructions; no prior search discussion, author defense, other route content, or mathematical audit record was provided or read.
- `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_SIMPLE_SMALL_v1/CANDIDATE_PROOF_v1.md`, SHA256 `54e3a2f7ca1310ffc489ddc9fc128844596479e1a859a5cbd36e8d85ecff3daa`.
- `CANDIDATES/INC_SIMPLE_SMALL_v1/CLAIM_CONTRACT_v1.md`, SHA256 `100b42bb813602d83bfc36205a7afbedd96c8cc24fbdb904e3ee518b6b6bbfc2`.
- `CANDIDATES/INC_SIMPLE_SMALL_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `9a9e20b1ae7998eb03cb17bcd17f46b68e30ebb0240b95c8186b1cc0623ec607`.

The three supplied candidate-package hashes match exactly. The statement hash was recorded directly from the authorized file.

## Actions and exclusions

Read the four authorized files in full and computed administrative SHA256 hashes. No other file was read. No web source, child agent, agent inventory, mathematical computation, or reference named inside an input was consulted. The inspection compared disclosure boundaries only and did not audit mathematical correctness. An initial output-writing invocation failed because `python` was unavailable; the same creation was retried using `python3` before any output existed.

## Output binding

The verdict is `AUDITS/INC_SIMPLE_SMALL_v1/LEAKAGE_v1.md`. Both output files were created with exclusive-create semantics; neither overwrites an existing record.
