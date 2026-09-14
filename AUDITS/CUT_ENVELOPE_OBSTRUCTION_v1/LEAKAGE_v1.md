# CUT-ENVELOPE-OBSTRUCTION-001 leakage audit v1

Verdict: PASS — no prohibited leakage detected in CLAIM_CONTRACT_v1.md or PREAUDIT_BRIEF_v1.md.

This is a leakage-only determination. It does not establish mathematical correctness, confer an audit status on the mathematical claim, or promote any result.

## Isolation and early manifest

The checker read only the four authorized files listed below. The candidate proof was read solely as the comparison source for leakage. No other files, web sources, subagents, or executable mathematical checks were used. Operations were limited to reading text, hashing, and writing the audit artifacts.

Before the comparison, the checker saved `AUDITS/CUT_ENVELOPE_OBSTRUCTION_v1/LEAKAGE_INPUT_MANIFEST_v1.json`. The four inputs were rehashed before this report was written; all hashes matched the early manifest.

| Authorized input, relative to workspace root | SHA-256 |
| --- | --- |
| STATEMENT.md | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |
| CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md | 9f30ca832b0052dc3ed26520a18c773001994686841941c8c0e394b225c4f59a |
| CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md | 9f98df4934480512ce513075de838cf2fa75e01adc19da2b3751f8c9ab8de1ab |
| CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v1/PREAUDIT_BRIEF_v1.md | 9736ac50b193d0b3ac417883457eed56f69dd2fdf6699f06ab5ded0b873d91ef |

## Exact evidence and rule checks

1. **At most three one-sentence generic hints: PASS.** PREAUDIT_BRIEF_v1.md line 5 contains exactly two hint sentences: “Use the labelled frequency and class data.” and “Use the literal sharp catalog.” Each is generic and points to the already required object or fixed definitions. Neither specifies a proof step or intermediate result.

2. **No unpromoted intermediate result: PASS.** The brief names no mathematical lemma or intermediate identity. Its line 3 declares no promoted dependencies. Contract line 11 likewise declares no dependencies beyond the fixed S-0001 definitions/catalog and requires every specialized identity or catalog transport to be proved. The contract's line 9 is the exact conclusion to reconstruct, rather than an imported intermediate result.

3. **No ordered derivation: PASS.** The two generic hints contain no sequencing or dependency chain. Contract line 9 lists the required verification obligations: validity, separation, every induced nonsharp condition, and the exact expectation with complete assignment/vector coverage. That is a specification of the required result, not an ordered reconstruction of the candidate proof. Brief line 7 requests a complete argument and provenance artifacts only.

4. **No proof case split: PASS.** Neither the contract nor the brief supplies the candidate's cut cases from proof lines 15–19 or its eight-plane/seven-plane organization from proof lines 25–47. They also omit the later subdivisions of those planes.

5. **No hint calculation or equation: PASS.** The two hint sentences have no calculation or equation. Contract line 7 defines the claimed quantity, and line 9 states its exact claimed value and the auxiliary inequality being refuted. These are necessary statement content. They do not disclose the proof's auxiliary variable, cut table, expectation calculation, catalog transport, constraint-parity computation, or representation argument from proof lines 13–47.

6. **No hint witness value: PASS.** No witness value occurs in the hints. The ordered endpoint list in contract line 5 is the explicitly permitted, literal claim object; it is not counted as a strategy hint. The value `13/2` and threshold `51/8` in contract line 9 are the exact contracted conclusion and the named auxiliary bound. They do not provide an additional intermediate witness or certificate for reconstructing that conclusion. No row-difference witness, cut table, transport map, flip mask, or local parity witness is supplied.

7. **No candidate paraphrase: PASS.** The brief's two generic directions do not paraphrase the candidate's derivation. Apart from the required partition, definitions, conclusion, and scope limitations, the contract does not reproduce the proof's reasoning. In particular, the mechanisms in proof lines 13–23, 27–33, and 37–47 are absent from both reconstruction-facing files.

## Determination

The reconstruction-facing material supplies the exact object and assertion, the fixed definitions, two generic hints, and administrative reconstruction requirements. No prohibited proof assistance was found. The leakage gate passes for precisely the hashed versions above. No mathematical audit or promotion is performed by this report.

This report and its early input manifest were created without overwriting existing files and made read-only upon creation. Any subsequent revision must use a new versioned filename.
