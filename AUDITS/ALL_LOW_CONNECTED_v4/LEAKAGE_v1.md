# Leakage check — ALL-LOW-CONNECTED-001 version 4

Verdict: **PASS** for the exact input versions listed below. This is a leakage verdict only; the theorem remains **candidate**.

## Frozen inputs

- `STATEMENT.md` (`S-0001`): SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md`: SHA256 `25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33`.
- `CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md`: SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`.
- `CANDIDATES/ALL_LOW_CONNECTED_v4/PREAUDIT_BRIEF_v4.md`: SHA256 `62f449a434e6a832b40c5934213ee4294e7272a5ce6feef37543acba6d47c009`.
- `CANDIDATES/ALL_LOW_CONNECTED_v4/PROMOTED_DEPENDENCIES_v4.md`: SHA256 `c283ecfcadc02b1543f58fcf9a4f5ab5d5cfe8c3b8f15ce186cc5b506249810a`.

All five supplied hashes matched their read bytes. Full exposure and role instructions are recorded in `LEAKAGE_INPUT_MANIFEST_v1.md`.

## Evidence and boundary checks

1. The brief's embedded exact-contract block is byte-for-byte identical to the authorized contract, with SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`. It specifies the original objects, probability laws, row domains, connectedness, separation, actual local-score hypothesis, universally quantified conclusion, required proof, and exact promoted dependencies. Its equations are definitions, hypotheses, or the claimed conclusion. It contains no additional intermediate assertion or hidden derivation.
2. The brief contains exactly two hints, each one sentence. The first defines complementing an original bit assignment; the second defines the range of a finite score. Both are definition-only hints. Neither asserts a relation between complemented scores, expectations, local and global ranges, or any consequence of the promoted graph statements.
3. Comparison against the candidate found no leaked case split, ordered derivation, calculation, witness, unpromoted lemma, or paraphrase of a proof step. The candidate's new intermediate inequalities and their combination are absent from the contract and hints.
4. The supplied dependency bundle contains only the six exact promoted theorem statements, scopes, source identities, and hashes. References to those statements are permitted dependencies, not unpromoted intermediate claims. No dependency proof or linked source was opened.
5. The introductory metadata and exact dependency references add no proof content beyond the permitted contract and promoted statements. There are no additional strategy hints elsewhere in the brief.

This check does not assess mathematical correctness, establish any promoted status, or authorize claim expansion beyond the exact connected all-low theorem.

## Record handling

The complete record and manifest were staged as serialized literal text, read before freezing, and then written with exclusive creation. No existing audit record was overwritten.
