# Hostile audit of the balanced-matrix bound — version 1

Verdict: **PASS**, for `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md` and `CLAIM_CONTRACT_v1.md` at the exact hashes below, against checklist revision `AC-0009`. No mathematical defect or contract mismatch was found in this analytic review.

Status of the audited mathematical claim: **candidate**. This hostile-audit pass alone does not advance its label. Any mathematical assertions in this report have status **candidate** until the campaign's prescribed cadence permits advancement. This is not an outside-model-family audit.

## Exact inputs and scope

The complete input record is `HOSTILE_INPUT_MANIFEST_v1.md` in this directory.

| Input | SHA256 |
|---|---|
| `STATEMENT.md`, `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `AUDIT_CHECKLIST.md`, `AC-0009` | `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md` | `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md` | `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` |

Promoted dependencies: none. No cited source was read or used as a theorem. In particular, the reference to a balanced-matrix reduction in `STATEMENT.md` was not assumed in checking this proof.

The contract requests exactly
\[
V_2\le \frac1n\max_{\tau\in\mathcal P_n}A_M(\tau)
\]
for every positive even \(m\), every positive \(n\), and every balanced binary \(m\times n\) matrix with distinct labelled columns, including repeated rows. It covers arbitrary measurable strategies and the completed-measure and almost-everywhere conventions. The candidate proves this claim. It does not establish the finite upper bound \(A_4(\mathcal P_4)\le171/16\), a matching partition, a numerical consequence or the campaign's completion condition.

## Adversarial examination of the proof

### Strategy versions and events

For a completion-measurable function into the countable set \(\mathbb N\), each fibre has a product-measurable representative. The union of their null discrepancies is still null. Choosing the least representative fibre containing a point, with value \(1\) for uncovered points, produces a total product-measurable function agreeing with the original almost surely. The candidate's displayed descriptions of the fibres are correct, including the special fibre at \(1\); overlapping representatives do not cause a problem outside the null union. An almost-everywhere strategy may be extended on a completed null set before this construction.

Changing the strategies in this way changes success only when the corresponding input stack lies in its null discrepancy set. The two stack marginals are the required fair product laws, so the union of these events is null. This argument does not assume bounded outputs or finite-coordinate dependence.

The measurable evaluation events are countable unions over the selected positive integer. Thus an unbounded index is not an unmeasurable random evaluation. Likewise the finite partition map is measurable by finite Boolean combinations of integer equalities. Variable class names can be eliminated by writing every summand with \(Y_{g(Z^j)}\). Every integrand used in the proof is bounded and measurable. Standard iterated integration on the displayed product probability space applies; conditioning on a singleton infinite row sequence need not have positive probability.

### Exact coupling law

For every fixed column \(j\), balance makes each sign \(2M_{R_k,j}-1\) fair, and independence of the row coordinates makes its signs mutually independent over distinct \(k\). This identifies the finite-cylinder probabilities with those of the game stack. Finite cylinders generate the product sigma algebra, so the whole stack law is \(\nu\). The mixture over the independent finite uniform variable \(J\) has this same law. Since that mixture is a measurable function of \((R,J)\), its independence from \(Y\) follows from the independence imposed in the explicit construction.

The proof never assumes independence of the different column stacks \(Z^j\). They share every sampled row, and this dependence is retained. Nor does it need the selected column \(J\) to be recoverable from \(X\). Thus the coupling does not inadvertently enlarge what either player observes.

### Conditional partition and independent bits

After \(R\) is fixed, the integers \(g(Z^j)\) are fixed. Their equality classes are an actual partition of the labelled columns. Distinct classes correspond to distinct coordinates of the independent fair stack \(Y\). Consequently, their joint class-bit law is exactly the independent fair product law required in \(A_M\), with one bit shared throughout each class. This reasoning uses the full finite joint law, rather than a covariance or pairwise-independence proxy.

Unconditionally the partition and the selected indices are random, but the proof uses the product law of \(Y\) only after fixing \(R\). This order avoids an unjustified independence assertion involving the strategies' outputs. There is no requirement that the class sizes, selected coordinates or resulting partition be uniformly distributed.

### The decisive pointwise inequality

Averaging the success indicator over the independent uniform \(J\), with \(R,Y\) held fixed, yields exactly the candidate's \(n\)-term average. Each term is
\[
M_{R_{f(Y)},j}\mathbf1_{\{Y_{g(Z^j)}=1\}}.
\]
The row index \(R_{f(Y)}\) always belongs to the full finite row set. Replacing that particular row's sum by the maximum over all rows is therefore an upper bound for each fixed realization. The selected row may depend on the very bits occurring in the sum; the pointwise inequality remains valid.

The maximum is taken before integrating the class bits, exactly as required in \(A_M\). No equality is claimed between the maximum of an expectation and the expectation of a maximum. The proof then bounds the value of the realized partition by the maximum over all partitions, which has the correct relaxation direction. This second maximum does not require every partition to be realizable by some strategy or row sequence. The constant upper bound is uniform over every original strategy pair, so taking its supremum is legitimate and requires no optimal strategy or measurable selection of a maximizing strategy.

### Boundary tests and unused distinctness

For \(n=1\), balance gives a column with a row containing \(1\), and the unique partition has \(A_M=1/2\). The asserted inequality reduces to \(V_2\le1/2\). Every construction in the proof remains meaningful. For \(m=2\), the distinct balanced columns are among the two complementary columns. With both present, the one-class score is \(1/2\), while the two-class score is \(3/4\); the maximization therefore gives the consistent upper bound \(V_2\le3/8\), not the erroneous smaller bound obtained by imposing a class merger. These are analytic edge checks, not evidence used to replace the universal argument.

A requested parameter pair admitting no such distinct-column matrix imposes no nonexistent object; the universal statement over its empty collection is vacuous. Positive \(n\) guarantees a defined normalizing factor and a nonempty partition set. Positive even \(m\) guarantees at least one row and integral balance. Repeated row labels are sampled with their actual multiplicity, preserving the column balance calculation; repeated row values cause no problem in the maximum.

Constant strategies are included. A constant \(g\) induces the one-class partition, and pairwise distinct values of \(g(Z^j)\), when they occur, induce the singleton partition. All intermediate equality patterns are permitted. Zero and full class-bit assignments are included in the fair product average and satisfy the pointwise inequality. There is no hidden nondegeneracy condition on the bits.

The final collision paragraph is correct but unnecessary to the bound. For different columns the row-disagreement count satisfies \(1\le d_{ij}\le m\); the probability of agreement through the first \(N\) coordinates is \((1-d_{ij}/m)^N\), tending to zero, including the endpoint \(d_{ij}=m\). Decreasing-event continuity and the finite union over pairs give the claimed conclusion. For \(n=1\), that union is empty. The proof's not needing column distinctness is a valid stronger observation, not a failure to cover the stated class.

## Every checklist item

| Item | Disposition and evidence |
|---|---|
| `AC-001` | Passed. The conclusion uses the maximum over all partitions, not the score of an arbitrary one. It is an auxiliary game bound and makes no refutation claim. |
| `AC-002` | Passed in the general matrix form. Every labelled column and every row appears; all class counts from \(1\) to \(n\) are allowed. The special sixteen-row, thirty-token matrix is not instantiated or partially enumerated. |
| `AC-003` | Passed. Original class-bit identities are maintained by equality of the selected coordinates of \(Y\). No independence between restrictions or column stacks is used. |
| `AC-004` | Not applicable to a proof step: there are no induced hyperplanes or restricted partitions. The sole partition is defined directly from equality of the \(n\) actual selected coordinates. |
| `AC-005` | Not applicable: no sharpness, catalog identity, transport or catalog cardinality occurs. |
| `AC-006` | Passed as a scope check. This contract ranges over all column partitions and does not impose complementary-token separation; hence it excludes no cross-frequency identification relevant to a later specialization. |
| `AC-007` | Passed at the underlying partition level. Classes of any size, including singletons, are allowed. No graph structure, connectedness, degree bound or local survival assumption is present. |
| `AC-008` | Passed. The actual row sum is at most the pointwise row maximum; integration preserves this inequality; maximizing over all partitions can only increase the realized-partition value. |
| `AC-009` | Not applicable: no incidence decomposition, multiplicity-seven averaging or local numerical gap is used. |
| `AC-010` | Not applicable: there is no symmetry reduction, coordinate action or orbit enumeration. All original labels are retained in the construction. |
| `AC-011` | Passed. The pointwise row maximum supplies the inequality directly. No compatibility lemma, finite optimum or theorem equivalent to the target is assumed. |
| `AC-012` | Passed. The argument is universal over matrices, partitions and measurable strategies, with exact finite probabilities. The analytic boundary tests are checks only, not a finite-search substitute. |
| `AC-013` | Not applicable: this is not a target refutation and supplies no purported nonsharp counterexample. |
| `AC-014` | Passed within scope. The factor \(1/n\) comes from the uniform \(J\). The contract requests no equality, matching partition or numerical specialization; those remain outside this record. |
| `AC-015` | Passed. There are no promoted dependencies and no unproved source theorem is invoked. All exact file inputs and revisions are recorded. The candidate label is retained. |
| `AC-016` | Not evaluated as a leakage verdict: the reconstruction brief is deliberately excluded from hostile-audit inputs. Nothing here asserts its acceptance; the separate leakage stage remains required. |
| `AC-017` | Passed for the relevant edge cases. Zero, full and one-active-class bit states obey the same pointwise upper bound; no strict positive maximizing-row incompatibility is asserted. One-active-token states, when present, are included automatically. |
| `AC-018` | Not applicable: no deficit-plus-incidence-slack identity or replacement quantitative conjecture is used. |
| `AC-019` | Not applicable: no activation-space weight enumerator or loss of placement relative to a row code occurs. Every summand keeps its actual row and column. |
| `AC-020` | Passed in the analogous ordering check. The exact statewise maximum is integrated after its definition; no polynomial, exponent extraction or state summation precedes the optimization. |
| `AC-021` | Not applicable: no graph-catalog representation or endpoint-orientation reduction is used. |
| `AC-022` | Passed as a scope check. Neither a class-count restriction nor a forbidden-pattern assertion is used; both the one-class and singleton endpoints lie in \(\mathcal P_n\). |
| `AC-023` | Passed. The joint conditional probability of every class-bit pattern is \(2^{-C(\tau_R)}\), proved by distinct coordinates of the product stack. Pairwise independence alone is never substituted. |
| `AC-024` | Passed. No class-coarsening monotonicity is assumed. The realized equality partition is compared only to the unrestricted maximum over partitions. |
| `AC-025` | Not applicable: there is no Fourier width normalization. The sole sign-to-bit conversion is the exact identity \(\mathbf1_{\{2M_{rj}-1=1\}}=M_{rj}\), and the game averaging factor is \(1/n\). |
| `AC-026` | Not applicable: no pairwise intersection condition is used to infer a global maximizing row. The proof uses a direct maximum over all rows and need not realize it by the actual strategy. |
| `AC-027` | Not applicable: no circuit packing, transversal, static weights or state-dependent replacement is present. |
| `AC-028` | Passed for partition validity. Equality of actual integers \(g(Z^j)\) is transitive by definition; no patch gluing or generic pairwise-compatibility theorem is assumed. |
| `AC-029` | Not applicable: no endpoint parity, quadratic polarization or basis-only kernel argument occurs. |
| `AC-030` | Not applicable: there is no component-averaging reduction or sharpness-changing leaf operation. |
| `AC-031` | Not applicable: no saturated sum, equality classification, rank/image count or endpoint-orientation consistency claim is used. |
| `AC-032` | Not applicable: no affine eight-set, cut-support uniqueness or row-difference classification is used. |
| `AC-033` | Not applicable: no sharp template graph, connectedness assertion or template exclusion appears. |
| `AC-034` | Not applicable: there is no unlabelled-graph isomorphism, frequency orbit identification or endpoint transport. |
| `AC-035` | Passed by direct realization. The conditional bits come from actual distinct coordinates of \(Y\), and the coupled stack law is proved directly. No coefficient-feasibility relaxation, prescribed-mean realization or affine contraction is assumed. |
| `AC-036` | Not applicable: no local score threshold classification or threshold-dependent incidence input occurs. |
| `AC-037` | Not applicable to a local restriction: no local classes disappear. The global random class count \(C(\tau_R)\) is allowed to vary with \(R\), and the bit law uses its actual value. |
| `AC-038` | The inspected contract contains only objects, hypotheses, the exact final inequality and the declaration of no promoted dependencies. It contains no cycle classification, paired-loss proof route or acceptance-condition leak. The unseen reconstruction brief requires its own leakage check; this report does not certify it. |

## Contract correspondence and residual obligations

The matrix hypotheses, full labelled row set, full partition set, shared class bits, unbounded measurable strategies and completed-measure conventions are all preserved. The proof's quantified conclusion is exactly the single required inequality. The additional collision observation neither weakens the claim nor supplies a hidden dependency.

There is no repair request. The verdict is bound to the exact candidate and contract bytes listed above and to checklist revision `AC-0009`. A later checklist revision needs the required supplemental review. Leakage acceptance, proof-blind independent reconstruction, exact comparison, any necessary supplemental audit, promotion and the outside-family stage are distinct obligations not certified here.
