# Leakage check — `INC-SMALL-PAIRCUTS-001`, version 2

Verdict: **PASS** for the exact candidate, contract, and reconstruction brief identified below. This is a protocol leakage verdict only; it does not check mathematical correctness and advances no mathematical status.

## Exact bound inputs

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CANDIDATE_PROOF_v1.md`, SHA256 `2874f47a8c3d2ba99d78cda5dd79e201f0bb7bc2d8f0c467530fd8db3a396172`.
- `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `5ca0c3005b69b0e4a93178bb3a43586d924ff1f54641ef6f2f6ee26bf3434f26`.
- `CANDIDATES/INC_SMALL_PAIRCUTS_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `571d763da132a8da2a15d1c92c0c4f62829cf305af18ce42b5c800e28d89a746`.

All four observed file hashes equal the assignment's pinned hashes. Promoted dependencies: none. The complete exposure record is `LEAKAGE_INPUT_MANIFEST_v2.md` in this directory.

## Evidence and boundary checks

1. The contract contains the quantified objects, hypotheses, definitions of the probability, required inequalities, original-bit sample-space convention, empty-support convention, and explicit scope exclusions. Its distinctions among \(C=7\), \(C=8\), and \(C=9\) specify the three required outputs rather than a proposed proof case split. It does not supply a roadmap, auxiliary bound, witness, or intermediate lemma.
2. The brief reproduces that contract and adds exactly one one-sentence strategy hint: “Relevant notions are neighbor-transfer graph compressions, universal vertices, singleton and two-vertex cuts, and hyperplane components.” These are names of mathematical notions. The sentence does not assert any relation or inequality involving them, give a derivation step, describe an operation, prescribe an ordered calculation or case split, state a witness value, or identify an unpromoted assertion as a usable premise.
3. Comparing that sentence with the candidate does reveal shared terminology, as allowed for hints naming definitions. It does not convey the candidate's quantitative estimates, charging identities, component classification, transfer injection, or any other intermediate claim. The notion list does not paraphrase a proof argument.
4. The brief's remaining reconstruction-deliverable text requests a complete proof with explicit dependencies and prohibits access to the proof and search/audit artifacts. It contains no mathematical hint or verification outcome.
5. The displayed mathematical equations and numerical output thresholds in the brief occur only inside its exact claim contract. They define the target to reconstruct and do not supply an intermediate calculation. No source-reference target, author manifest, other candidate, other verdict, or live route was accessed.

## Scope of verdict

The exact brief version is accepted for the leakage boundary. The candidate, contract, and brief retain status **candidate**. This check supplies no conclusion about whether the proposed proof is correct, whether a reconstruction will implement the same mechanism, or whether the auxiliary contract resolves the fixed hat-problem target.

## Output revision record

`LEAKAGE_v1.md` remains immutable. Its serialization inspection discovered that command transport removed LaTeX delimiters around three inline vertex-count references. This version restores those delimiters and updates the output-manifest reference. Exact candidate/contract/brief inputs, analysis, and PASS verdict are unchanged. This is a leakage-record revision, not a candidate-proof revision.
