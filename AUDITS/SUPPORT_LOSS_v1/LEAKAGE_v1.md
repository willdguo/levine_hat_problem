# SUPPORT-LOSS-001 leakage audit v1

Verdict: **PASS — no prohibited leakage found in the exact reviewed reconstruction brief or claim contract.**

Recorded: 2026-09-11T22:50:17.354301+00:00
Checker: fresh isolated agent `/root/leak_support_loss_v1`.
Scope: leakage only. This is not a mathematical correctness audit, independent reconstruction, proof promotion, or resolution of S-0001.

## Exact version binding and actual inputs

| Actual input | SHA-256 |
| --- | --- |
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/SUPPORT_LOSS_v1/CLAIM_CONTRACT_v1.md` | `cca49af8cd8977cd7f9272e206b125f0bc0c7e61f368b29f0aca3f79d876dc7b` |
| `CANDIDATES/SUPPORT_LOSS_v1/CANDIDATE_PROOF_v1.md` | `8a72a9bedafe10291c2607a6bac100931af8d3c7baabc2720293816f81aff879` |
| `CANDIDATES/SUPPORT_LOSS_v1/PREAUDIT_BRIEF_v1.md` | `47981e6832ea7d7a2ba139bfef31f1204d4f0e6cc02cd8c715041c9a36d810a3` |

Immediate actual-input manifest: `AUDITS/SUPPORT_LOSS_v1/LEAKAGE_v1_INPUT_MANIFEST.md`.
Manifest SHA-256: `8d194e10478cb5d1611972995c9598f2db630ba3a225d311de2641e7bbbbb81e`.

The verdict applies only to this tuple of statement, contract, proof, and brief hashes. Any changed file requires a new versioned leakage review. No other files or mathematical tools were used.

## Evidence and rule application

The reconstruction brief gives exactly **two strategy hints**, each a single sentence: “Use the class graph.” and “Use binary frequency addition.” Both name broad mathematical representations or operations. Neither states an unpromoted intermediate assertion, supplies a derivation step, gives a case split, presents an equation or calculation, nor paraphrases a proof argument. Their presence in the candidate proof does not add content to these generic directions. The hint count is within the maximum of three.

The remaining brief text identifies the exact contract, fixed S-0001 definitions, and absence of promoted dependencies; requests a complete argument with recorded inputs; and restricts the reconstructor's allowed inputs. These are scope and input instructions, not further strategy hints or mathematical claims supporting a proof.

The claim contract places the exact mathematical object and exact universal claim in the contract: it defines the selected scores and Delta under the original global bit law, and states the universally quantified expectation bound. Its displayed formulas are the object's definition and the requested conclusion, which belong in the contract under the review rule. It does not give an intermediate supporting assertion or a method for obtaining the conclusion. The statements about separation, class counts, identifications, actual restrictions, rows, parallel edges, disconnected graphs, and locally absent classes specify coverage. The disclaimers about optimality, equality constructions, and the full S-0001 target delimit what is being claimed. The dependency and elementary-mathematics requirements do not promote an auxiliary result.

Comparison against the proof found no additional assertion, calculation, case split, or proof paraphrase in the brief or contract. No change is required for this leakage rule at the reviewed versions.

## Limits and immutability

PASS authorizes only the conclusion that the reviewed reconstruction inputs satisfy the specified leakage rule. The universal claim and every step of its proof remain unassessed by this checker. This output is created without overwriting and made read-only. Subsequent evidence or altered inputs must be recorded in a new version rather than editing this report.
