# Hostile AC-0005 supplement — FOUR-CLASS-001 v1

Date: 2026-09-11. Audit scope: newly added checklist item AC-033 only. This is a version-bound supplemental audit, not a complete re-audit, independent-family review, or promotion.

## Input boundary and exact versions

The following four files were the only mathematical content inputs read. Each was read in full; only AC-033 was evaluated. SHA-256 hashes were taken before substantive inspection and rechecked unchanged after analysis:

| Input | SHA-256 |
|---|---|
| `STATEMENT.md` — S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/FOUR_CLASS_v1/CANDIDATE_PROOF_v1.md` | `98c80e8596b3eeea3256faa57a33d1b684fcb7ff6edfc663200955bdd011ad2a` |
| `CANDIDATES/FOUR_CLASS_v1/CLAIM_CONTRACT_v1.md` | `d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045` |
| `AUDIT_CHECKLIST.md` — through AC-0005 | `92c5b3a86f904450356bd81df4509151d0ade6c2d718641f21b3da0f85ad0f18` |

The early record was saved before reading the content as `AUDITS/FOUR_CLASS_v1/HOSTILE_SUPPLEMENT_AC0005_v1_INPUTS.md`. Initial path discovery displayed other candidate filenames but none of their contents. No dependencies, other audit outcomes, search artifacts, or root commentary were inspected. No web access, subagents, or executable mathematics were used. Operations were limited to file/path reads, file writes, and hashing.

## AC-033 and applicability

AC-033 warns that T2 is disconnected and requires any graph-based sharp-catalog exclusion to retain actual endpoint labels, count classes, and check all matching template types, including disconnected cases.

**Applicability: the catalog-exclusion mechanism is unused in this exact candidate.** The contract explicitly quantifies over exactly four nonempty classes, includes disconnected class graphs and every orientation, and requires no sharpness hypothesis (contract line 5). The proof likewise states that its claim holds irrespective of sharpness (line 5). It uses neither rank-three restrictions nor sharp-template membership. The checklist's source-route warning was read only as checklist text; its referenced source and erratum were not consulted or treated as premises.

## Substantive failure attempts and evidence

1. **Try the literal disconnected sharp exception.** In S-0001, T2 has ordered endpoint pairs `(01,01,23,04,14,14,04)`. Its components are `{0,1,4}` and `{2,3}`; all five class labels actually occur. Thus the warning is substantive: connectedness cannot characterize every sharp graph. This does not break a sentence in the candidate because no such characterization or exclusion occurs there. Additionally, restriction of a four-class partition cannot acquire five classes under the fixed no-splitting restriction definition. This is a class-count observation, not an inference from disconnectedness. T0 and T1 have four class labels and remain within the candidate's sharpness-independent quantification; T2 and T3 have five, and T4 has six. No matching four-class template is discarded by the proof.

2. **Try an admissible disconnected four-class graph against the actual range argument.** For frequency labels 1 through 7, place `(a,0)` in class 0 and `(a,1)` in class 1; for labels 8 through 15, place `(a,0)` in class 2 and `(a,1)` in class 3. This has exactly four nonempty classes, is all separated, and has two disconnected edge components. The definition of `B_ca` at proof line 7 still retains the endpoint orientation and gives exactly one +1 and one -1 in every column. The counting bound (2) uses only those two actual incidences; it does not require any edge between the two components. Thus this concrete disconnected case does not expose a suppressed connectedness hypothesis.

3. **Try a hidden connectedness assumption in the equality branch.** At proof line 32 the six forced pairs `E_cd` are introduced only after assuming singleton-range sum 56 and deriving the even-parity rank-three image. Each weight-two word has two preimages, and equality in (2) then forces both active incidences to occur on its named pair of classes. The presence of every pair is therefore a conditional consequence of saturation, not a claim that every admissible or sharp graph is connected. The disconnected example above cannot meet that conditional consequence; it is still included in the preceding nonsaturated branch. Equations (3), at lines 36–39, keep `B_ca`, `B_da`, and the relation `B_ca=-B_da`; the later parity argument does not replace oriented tokens by a sharpness classification of unordered graphs.

These attempts address the precise new failure mode and do not constitute a fresh audit of all range estimates, all equality-case algebra, or the entire claimed theorem.

## Version-bound verdict

**AC-033: no failure found; the warned-against graph-catalog exclusion is not used.** The literal T2 exception and a valid disconnected four-class partition do not identify an AC-033 defect in the exact proof and contract hashed above. No corrective edit is required on this checklist item.

This verdict covers only AC-033 for FOUR-CLASS-001 v1 under checklist AC-0005. It does not inherit, inspect, confirm, or replace any other audit outcome; does not verify a revision with different hashes; and does not resolve S-0001 or confer promotion. The mathematical claim remains **candidate** for purposes of this supplement. Cross-family review has not run in this isolated audit. This artifact and its early input record are immutable outputs.
