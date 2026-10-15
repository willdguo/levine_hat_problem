# Fresh hostile audit input and exposure manifest v1

Date: 2026-10-08 UTC.
Audit subject: DIRECT_COUNT_UNIVERSAL_BOUND_v2, PROOF_v1.md with CONTRACT_v2.md.
Campaign root: /workspace/scratch/460af07d77b1/levine_campaign.

## Authorized campaign inputs: exhaustive list

The following ten files are the complete campaign-file input set exposed to this auditor. Paths are relative to the campaign root. SHA-256 values are hashes of the exact file bytes read, not summaries or reconstructed statements.

1. `STATEMENT.md`
   - Revision: S0001.
   - SHA-256: `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`.
   - Role: frozen exact target and infinite-model conventions. Background numerical bounds were not treated as premises.
   - The assignment pinned S0001 by revision; this digest records the observed exact bytes.
2. `AUDIT_CHECKLIST.md`
   - Through revision r7.
   - SHA-256: `5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4`.
   - Role: audit criteria AC-001 through AC-028, not mathematical lemmas.
   - Matches the assignment's pinned digest.
3. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROOF_v1.md`
   - SHA-256: `4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64`.
   - Role: exact submitted proof under review.
   - Matches the assignment's pinned digest.
4. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md`
   - SHA-256: `956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd`.
   - Role: exact outputs, definitions, domains, and permitted premise list.
   - Matches the assignment's pinned digest.
5. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md`
   - SHA-256: `4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25`.
   - Role: admitted deterministic odd-subspace count statement, used only within its original domain.
   - Matches the contract's pinned digest.
6. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md`
   - SHA-256: `408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088`.
   - Role: admitted all-partition base, beta recurrence, and alpha closed form.
   - Matches the contract's pinned digest. All inherited limitations, including the E4 upper-only restriction, remain in force.
7. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md`
   - SHA-256: `0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2`.
   - Role: admitted complete-partition separation and full measurable infinite-game transfer.
   - Matches the contract's pinned digest.
8. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md`
   - SHA-256: `7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd`.
   - Role: admitted pointwise quantized range defect in the original oriented graph-bit model.
   - Matches the contract's pinned digest.
9. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md`
   - SHA-256: `5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d`.
   - Role: admitted rank-three original-graph odd-event probability lower bound.
   - Matches the contract's pinned digest.
10. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md`
    - SHA-256: `cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8`.
    - Role: admitted d>=5 original-graph odd-event probability lower bound.
    - Matches the contract's pinned digest. The file's preserved internal title and historical status wording were not silently changed.

Thus nine supplied SHA-256 pins match exactly, and the tenth file is identified by the specified S0001 revision plus its observed digest. The initial short progress message's phrase 'all ten ... match the pinned versions' refers to these ten authorized versions; it should not be read as claiming that the handoff supplied a separate SHA-256 pin for STATEMENT.md.

## Actual exposure sequence

1. Read the current campaign path with `pwd`; hashed the four top-level/boundary inputs; read CONTRACT_v2, S0001, the r7 checklist, and PROOF_v1 in one administrative command. The combined returned output was truncated within the proof.
2. Re-read PROOF_v1 alone to obtain its full text without truncation.
3. Hashed all six exact named adjacent premise copies; read ODI001, QJD, R3S, and HRP fully.
4. Read UB006 and PMT fully.
5. Re-read S0001, the r7 checklist, and CONTRACT_v2 fully, eliminating any uncertainty from the first combined return.
6. Created only the two exclusive audit outputs named below, using no-clobber file creation. Hashed the completed audit and performed final byte-hash checks of the authorized input and output paths.

Repeated reads did not add new source versions. The final receipt supplies the manifest's own SHA-256; it is not inserted into this file, avoiding a self-referential digest claim.

## Excluded exposures and methodological limits

- No author report, production brief, addendum, input manifest belonging to the author, leakage report, other hostile audit, reconstruction, team listing, route, ledger, campaign history, unlisted premise proof, or dependency source file was opened.
- No directory listing or recursive search was performed. All source reads named the exact allowed paths.
- No web retrieval, external source verification, browser use, mathematical execution, finite enumeration, optimizer, calculator script, theorem-prover run, or delegation was performed.
- Administrative shell operations were limited to the working-directory query, exact-path reads, directory creation for the requested outputs, no-clobber writes, existence checks for those output names, and SHA-256 hashing.
- Mathematical checking consisted of reading and symbolic reasoning. The audit is not a computational certificate.
- Non-file task context was the fresh hostile-audit assignment and ordinary environment/time metadata. No mathematical findings from a second worker, author, or prior audit were received.
- Mentions of historical guidance, source filenames, old audits, and dependency hashes occurring inside the ten authorized texts were passive textual exposures only. Those referenced items were not followed, opened, or adopted as additional premises.
- The six contracts were treated as admitted statements exactly as authorized, with all inherited restrictions. Their preserved candidate-status headers were not construed as cancelling that task-specific premise authorization, and that authorization was not construed as erasing inherited limitations.
- No different-model-family identity or independent source-verification provenance was established. Fresh-context isolation is the extent of the independence claim.

## Exclusive outputs and receipt

1. `AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_v1.md`
   - SHA-256: `1ff663b386462c8f898e9f6d78924a2068c6ffd2a57309cbb28829ca1c5f676e`.
   - Result: exact-version mathematical PASS under the six admitted statements; S0001 remains unresolved; no promotion.
2. `AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_INPUT_MANIFEST_v1.md`
   - This manifest. Its exact final hash is supplied in the delivery receipt outside the file.

No candidate, premise, checklist, baseline, or other audit file was modified.
