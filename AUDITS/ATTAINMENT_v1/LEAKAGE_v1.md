# ATTAINMENT_v1 leakage audit v1

## Early input manifest

Scope: textual leakage checking only, bound to S-0001 and ATTAINMENT_v1. The following full-file SHA-256 hashes were recorded before substantive review.

| Actual input | SHA-256 |
| --- | --- |
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md` | `c011e4822d8603b9132b59cb5a584e1c257a2ab3751648daded0545dc724e7df` |
| `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` |
| `CANDIDATES/ATTAINMENT_v1/PREAUDIT_BRIEF_v1.md` | `21df049f1533b310fdf051c84f10fc5f210968ef90805327b93df9a0266b8a63` |

## Version-bound verdict

**PASS — no prohibited leakage in the exact frozen ATTAINMENT_v1 claim contract and reconstruction brief identified above.** This verdict applies only to those byte versions, not to future revisions. It is a textual leakage verdict only; it neither audits mathematical correctness nor promotes the attainment claim or the S-0001 target.

## Review standard and evidence

The permitted reconstruction packet has at most three one-sentence hints, which may name definitions or promoted results. It must not disclose unpromoted intermediate results, an ordered derivation, proof cases, calculations or equations as hints, witness values as hints, or a paraphrase of the candidate proof. The exact object whose score the contract asserts is distinguished from a strategy hint.

1. **One hint, one sentence.** The brief's complete strategy hint is: “Use affine characters and the independent fair class bits.” This names the elementary character framework and the class-bit objects. It states no identity or result, including no unpromoted intermediate claim. There are no additional hints elsewhere in the brief.
2. **No proof sequence, cases, or calculation.** The hint contains no equations, case divisions, values, distribution, maximum, or sequence of proof steps. In particular, the reconstruction packet does not supply the candidate's named row processes, its row decomposition, its distinguished row coordinate, its conditional cases, or its intermediate expectations. This comparison identifies omitted material for audit evidence only; this report is not a reconstruction input.
3. **The explicit partition is the required claim object.** The contract specifies the ordered endpoint pairs of the exact partition whose score is asserted, then requires verification of the partition, separation, nonempty classes, and exact score. The candidate asserts that same object and conclusion. Providing those pairs is necessary to identify this particular claim and is not an additional construction hint. The contract's target score is the claimed conclusion; it is not an intermediate calculation or witness value introduced in a hint.
4. **Scope requirements do not disclose a proof.** The contract's requirements to account for the complete six-class-bit cube and all sixteen rows, including zero, fix the quantification of the requested verification. They do not provide a score table, selected cases, intermediate identities, or a route through the candidate's derivation. The statements that no sharpness hypothesis or conclusion is required and that the missing upper bound is not resolved delimit the claim; they add no strategy.
5. **No promoted-result pretext or candidate paraphrase.** Both contract and brief say there are no promoted dependencies. The contract requires any specialized identities, distributions, or maxima to be proved rather than supplying them. Apart from the indispensable object, asserted conclusion, and scope, the contract and brief do not retell the candidate proof. The brief's generic single hint is too unspecific to encode that derivation.

## Actual-input and isolation record

The four files in the early manifest are the complete mathematical/textual review inputs. STATEMENT.md is the fixed S-0001 statement throughout. The candidate was read solely to compare its proof content with the exact contract and brief; it is not an authorized input for the later proof-blind reconstructor. No other mathematical artifacts, audits, sources, or archives were read. A filename-only discovery was used to locate the prescribed files. No web access, subagents, mathematical executable computation, mathematical correctness audit, or promotion was used or performed. The only computations were file hashing and text/report handling.

All four full-file SHA-256 hashes were checked again immediately before finalizing this report and matched the early manifest. The report is finalized as v1 and made read-only; any later review must use a new version rather than modify this artifact.

Finalized UTC: 2026-09-11T21:40:34.126808+00:00
