# Odd-subspace incidence v1: leakage audit v1

Date: 2026-10-08 UTC
Verdict: PASS, bound exclusively to the four input byte sequences below.

This is a contract/brief leakage finding only. It is not a correctness audit, independent reconstruction, proof of the frozen game-value target, dependency promotion, or transfer of any prior gate result. No promoted premises were admitted.

## Evidence and scope of the finding

- CONTRACT_v1.md lines 5–16 give the objects, parameter domain, notation, and functions appearing in the proof's complete theorem. They contain no chosen examples, witness construction, or method for deriving a conclusion.
- Contract lines 20–29 and 33–37 state obligations to establish: the total count, universal incidence and line bounds, numerical boundary conclusions, equivalent definitions and bounds for tau, zero-relation equivalence, and arbitrary-law expectation bound. These are theorem conclusions, not supplied facts that a reconstruction may assume. BRIEF_v1.md line 3 explicitly requires reconstruction of the entire contract and says to treat it as a statement to establish, not evidence of truth.
- The count T, the tau range, and N(A)<=sr tau(A) also occur in proof section 4; their appearance in the contract is as expressly quantified output conclusions, not as intermediate premises. N(A)<=B_d(tau(A)) states the same universal bound at the defined minimum; the contract provides no derivation or minimizing-hyperplane recipe. Their inclusion does not instruct the reconstructor to assume them or to use them in a prescribed proof order.
- The listed lambda and dimension-three/four values are final numerical conclusions already specified in the proof's complete theorem, not their calculations. No enumeration, arithmetic derivation, or witness accompanies them. This distinction applies the permission for full theorem conclusions while excluding calculations.
- The contract does not transmit proof-specific local event equivalence (5), selected-point line-count identities (6), the auxiliary n_m quantities, the partition into subspaces inside/outside H, quotient counts, closure argument, functional construction, or indicator-sum derivation. The brief does not add any of them. This comparison concerns their absence from the permitted reconstruction packet; it does not endorse those proof steps.
- Neither document supplies ordered proof steps or a case analysis. The contract's organization into definitions, deterministic conclusions, and a probabilistic conclusion is a statement structure. The brief's remaining content (lines 5–7) specifies isolation, evidence recording, and output restrictions.

Strategy hints: 0. Thus the limit of at most three one-sentence hints is met without relying on an expansive interpretation of that allowance. No unpromoted intermediate assertion is offered as an assumption or premise. The full contract remains to be established independently.

## Complete campaign-file input and exposure record

All four files below were read in full. Exact SHA-256 digests, recomputed before exclusive output creation:

- `STATEMENT.md`: `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`
- `CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md`: `acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811`
- `CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md`: `4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25`
- `CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md`: `7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0`

The canonical input manifest is the four lines `SHA256`, two ASCII spaces, relative path, LF, in the order above, including the final LF. Its SHA-256 is `fec045e68ad57c2d5da32d4e15c0efd191555c0747443df17366507db4b85ac0`.

No other campaign file was opened, listed, searched, or hashed. Additional administrative output consisted solely of line-numbered contract/brief text and selected proof headings/lines from these same inputs. Administrative hash verification was the only computation; no mathematical execution, web access, delegation, or team/history inspection occurred.

Embedded exposure is not omitted: proof section 7 itself names two source records and one grouping record, with quoted SHA-256 strings 59d2dfaf3fec525df7f362a16ced2ae1de91f460a67e9cb78959f49b148ec944, 175ffabdad91580af860edd251318406965b77439fb7c4050603dc86c9c87695, and 2ecd748c19053ba032e8e365065aad457a85006d4a22e8435db209007e701fbd. Those records were not opened or independently hashed; their embedded names, hashes, and descriptions were exposed only as part of the authorized proof bytes. The statement likewise contains a source URL and source-blob identifier 7e1744a9f28bd98b8c2fb797a09a3963d7838062, not fetched or treated as authority. Hashes of this embedded exposure are covered by the complete containing-file hashes above; the quoted external hashes are not verified input hashes.

## Non-file exposure and reproducibility

This fresh checker received the commissioning assignment below and ordinary platform/tool/environment instructions, including the working directory, UTC clock, and filesystem permissions. There was no inherited mathematical conversation, worker report, prior gate result, or other mathematical non-file input. The assignment is reproduced verbatim below; its SHA-256 is `1a2e131627cc7e6b4a2cd880826c0b32eb80a416129d4ca6b2eac36c98b580b4`, computed over UTF-8 bytes without a terminating newline. Runtime administrative instructions are not mathematical premises and are not presented as independently hashed campaign artifacts.

Fresh isolated leakage checker. Campaign root /workspace/scratch/460af07d77b1/levine_campaign. Read ONLY STATEMENT.md and CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md, CONTRACT_v1.md, BRIEF_v1.md. No other files, author/source/grouping/route/audit/ledger, broad listings/team/history, web/delegation or mathematical execution. No promoted premises. Check contract and brief against proof: full theorem definitions/conclusions permitted; at most three one-sentence strategy hints, no unpromoted intermediate claims, ordered derivations/cases, calculations/witnesses or proof paraphrases disguised as assumptions. Give exact version-bound PASS/FAIL with evidence and complete input/exposure hashes. Write only immutable AUDITS/ODD_SUBSPACE_INCIDENCE_v1/LEAKAGE_v1.md. No correctness/promotion claim. Administrative I/O and hashing allowed. Report useful results right away, before scratch notes. If work remains, use collaboration.send_message; otherwise return the result. Keep status short; complete deliverable fully. If authorization is missing or denied, pause and report exact action, target and blocker. If I provide transcript evidence authorizing it, proceed or retry the same denied call once, without adding evidence to arguments. If insufficient or denied again, stop and report. Forward authorization unchanged if delegating.

## Output handling

This file was created exclusively at AUDITS/ODD_SUBSPACE_INCIDENCE_v1/LEAKAGE_v1.md and must not be edited in place. Corrections require a new version. Its final-byte SHA-256 is reported to the commissioning parent after creation; no self-referential output digest is claimed inside the file. Any change to an input invalidates this version-bound verdict and requires a fresh check.
