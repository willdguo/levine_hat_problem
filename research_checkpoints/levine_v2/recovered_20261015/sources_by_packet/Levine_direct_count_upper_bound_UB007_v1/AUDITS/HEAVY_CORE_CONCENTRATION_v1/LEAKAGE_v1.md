# Leakage audit: HEAVY_CORE_CONCENTRATION_v1

Audit version: LEAKAGE_v1.
Decision: **PASS**, bound exclusively to the four exact inputs below.
Scope: fresh leakage and theorem-contract self-containment check. This is not a mathematical-validity audit, independent reconstruction, promotion, or infinite-game bridge.

## Exact input manifest

SHA-256 of each complete input file, including its original bytes:

- `STATEMENT.md` — revision S0001 — `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`
- `CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md` — version 1 — `50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823`
- `CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md` — version 1 — `90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7`
- `CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md` — version 1 — `f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46`

The three candidate-file hashes match the supplied expected hashes. STATEMENT.md identifies itself as frozen revision S0001. No other file contents, directory listings, team activity, or conversation history were inspected. File reading, hashing, and report creation were administrative operations; no mathematical execution or web access was performed.

## 1. Theorem-contract self-containment: PASS

The contract defines the complete finite-object domain: integer dimension d>=1, N and q, the nonzero label set, finite vertex set, distinct endpoints, one oriented edge per label, permitted parallel endpoint pairs, fixed orientations, multiplicity conventions, and isolated vertices. It specifies independent fair vertex bits, the loss for every ambient row including zero, and expectation of the realized minimum under the original uniform law.

Every auxiliary quantity occurring in a required bound is defined in the contract: fixed H, B/C/M, S, D_v, T, W(S), D(S), positive part, H_400, B_400, r, and C(k). Simplicity and multiplicity-counting degeneracy are explicitly defined. Quantifiers, dimension restrictions, strict versus non-strict inequalities, and the distinction between necessary and sufficient core conditions are stated. Its boundary expressly disclaims an unrestricted multigraph q/20 theorem and any infinite-game correspondence.

No proof file, exposed source, imported lemma, prior status, or game bridge is needed to interpret the specification. Ordinary field, graph, and probability notation does not constitute an unstated mathematical premise.

## 2. Required outputs versus concealed guidance: PASS

The contract's fixed-set chain of inequalities, necessary-core conclusions, simple-graph conclusions, and fixed-degeneracy conclusion are expressly required theorem outputs. They also appear in the candidate proof's opening theorem statement, section 1. Their presence in the contract is permitted under the audit rule allowing required theorem outputs. The contract supplies no argument deriving one output from another and does not present any output as an already established lemma that reconstruction may assume.

In particular, the contract does not transmit the proof's conditional-mean identity, complementary-word estimate, conditional exponential estimate, derivation of its constants, general threshold-parameter argument, edge-charging argument, or dimension-threshold verification. The H-dependent quantities and the specific H_400 threshold define the conclusions being requested; no instruction to use them in a particular proof sequence is supplied.

The phrase “repeated restricted row words” occurs only in a scope clarification and supplies no asserted identity or inference involving them. The d>=32 threshold and explicit additive constants are required numerical outputs, not supplied verification calculations. No witness or candidate-proof paraphrase is provided as reconstruction guidance.

## 3. Reconstruction-brief leakage: PASS

Mathematical hints supplied: **0**. This meets the maximum of three one-sentence hints.

The operative specification is: “Use only CONTRACT_v1.md as the mathematical specification.” The brief then requests independent establishment or refutation with a complete self-contained argument covering the contract's quantified domain and conclusions. Its restrictions exclude the accompanying proof, author manifest, source material, and other campaign files from a zero-hint reconstruction. Its final paragraph rejects reliance on prior verification, imported lemmas, promotion, or game correspondence.

Those sentences concern the assignment, input boundary, and evidentiary standard. None supplies an intermediate assertion, derivation, case split, calculation, witness, proof technique, or paraphrase of the candidate proof. The brief's own assertion that it supplies no mathematical hint agrees with its actual content; the decision does not rely on that assertion alone.

## Version-bound conclusion

**PASS — HEAVY_CORE_CONCENTRATION_v1, CONTRACT_v1.md and BRIEF_v1.md at the hashes recorded above, checked against the specified PROOF_v1.md and frozen S0001 input.** Any byte change to an input requires a new check; this report grants no inherited result to another version. No conclusion about mathematical correctness or campaign completion follows from this leakage PASS.
