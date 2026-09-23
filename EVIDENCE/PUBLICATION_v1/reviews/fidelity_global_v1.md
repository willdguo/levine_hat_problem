# Publication fidelity review: global assembly, matrix, components, attainment

Verdict: **PASS**, bound to the exact source and manuscript hashes below. No substantive transcription gap, altered mathematical hypothesis, changed quantifier, omitted derivation, or source-versus-translation discrepancy was found in the four assigned sections.

This is an editorial fidelity review, not a new mathematical verification cadence or an advancement of any claim's status. The producing task states that the source versions are already promoted and human-audited; this review does not independently establish that provenance. The immutable source files retain their original candidate labels. All proof-bearing content in the assigned sections was read and compared, rather than checking only their conclusions.

## Authorized scope and input manifest

The review used the assignment and the fourteen complete files listed below. Directory listings, line counts, and the working-directory path supplied only filesystem metadata. No other section, source proof, route artifact, audit, agent discussion, or external source was read. No mathematical computation, source edit, manuscript edit, build, or child-agent assignment was performed.

| Actual input | SHA256 |
|---|---|
| `PROOF/main.tex` | `3e56a1a36656b6d1f77a9fb6beea384c5e985425a717b19633ee6c58e3f20558` |
| `PROOF/sections/global.tex` | `0e2d27e05c607b6ec66906f7fb6a2d3c13e03bac3762214c57e2db5118b7886a` |
| `PROOF/sections/matrix.tex` | `294ed0b349ca7b3b5f4f80fc9219a253e65586ab939a4dcf0282c4df889805a4` |
| `PROOF/sections/components.tex` | `436c94498ccc2fea446194cae40e3cd418a0d5b785f064a4ce2d0f44849deccb` |
| `PROOF/sections/attainment.tex` | `4d193795aca41d2f317c294eaf7fe26966fc29e3b20a9dc12cd67ebe0b931cfe` |
| `CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md` | `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f` |
| `CANDIDATES/FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md` | `a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf` |
| `CANDIDATES/FINAL_ASSEMBLY_v1/PROMOTED_DEPENDENCIES_v1.md` | `a24ba0b58c1ce539b3149f635d07289ad87c3ab11237d4884de722adae1d582d` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md` | `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md` | `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md` | `0fe57e33a462501f7ddbeb0a91f2f8d7405d05133c1cabe3b8b0fb97b5a3d9bb` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` |
| `CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md` | `c011e4822d8603b9132b59cb5a584e1c257a2ab3751648daded0545dc724e7df` |
| `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` |

## Global assembly: detail-by-detail comparison

The opening subsection and `core:main` preserve the complete domain and three conclusions of `FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md`: every partition of the thirty distinct tokens, all nonempty class counts, shared actual class bits, all sixteen rows, the unrestricted finite optimum, and the bound for arbitrary measurable game strategies. The explicit integer interpretation of affine values, loop and parallel-edge cases, singleton classes, and distinction between complementary tokens and their possibly equal classes are retained. The manuscript also explicitly distinguishes the fixed coordinate plane \(H_0\) from the notation \(H_z\) indexed by nonzero \(z\), consistently with the source's definitions.

The eight source interfaces have the corresponding manuscript references: `D-CATALOG` to `core:catalogue`, `D-SEEDS` to `core:seeds`, `D-LOW` to `core:alllow`, `D-COMP` to `core:components`, `D-SHARP` to `core:sharp`, `D-NONSEP` to `core:nonsep`, `D-ATTAIN` to `core:attainment`, and `D-MATRIX` to `core:matrix`. The use of each interface in this section has the source's hypotheses and conclusions. Source section 2 restates those interfaces in full; the publication distributes them to the corresponding theorem sections. This review checks the complete restatements and proofs for the three additional assigned sections below, and the exact use of the other five interfaces against `PROMOTED_DEPENDENCIES_v1.md`. It does not certify the uninspected publication sections that state or prove those five theorems.

| Source location | Publication location | Retained mathematical detail |
|---|---|---|
| Final assembly section 3 | `global:coordinates` | The token bijection and retained class identity give \(F_{\pi_T,e}(y)=F_{\pi,e}(T^{\mathsf T}y)\); the invertible transpose permutes every row. The specified plane isomorphism and every specified local linear map extend by choosing fourth basis vectors. Every functional on the plane extends, and the nondegenerate dot product realizes it. Restriction takes a subcollection of original fair bits, with no claim of independence between planes. |
| Final assembly section 4 | `global:masks` | Surjectivity of \(K\), its four-dimensional kernel, injectivity of the evaluation-word map, the four-point affine-plane vector sum, and the weight distinction for the all-one word prove the full unique mask decomposition. Both zero and nonzero evaluation words are covered. |
| Final assembly section 4 | `global:masks` | The evaluation swap gives a translation of all rows for each assignment. Global reversal counts token occurrences in \(B(e)\), gives \(F_{\pi_R,e}=B(e)-F_{\pi,e}\), uses \(F_{\pi,1-e}=15-F_{\pi,e}\), and then uses the complemented fair cube and \(\mathbb E B=15\). The conclusion remains an expectation identity, with no false assertion about an unchanged maximum for a fixed original assignment. |
| Final assembly sections 4–5 | `global:masks`, `global:orbit` | The ambient vector \(s=(t_1,t_2,t_3,0)\), the same reversal bit, and the mask-before-frequency order implement the exact local action. Outside frequencies remain unrestricted as required by the seed-extension contract. |
| Final assembly section 5 | `global:orbit` | Composition retains source mask \(u_a=q_a+r_{Ma}\) and linear map \(NM\), with frequency sum \(K(q)+M^{-1}K(r)\). The inverse mask is \(\widetilde q_u=q_{M^{-1}u}\), with sum \(M K(q)\). Thus the required direction from an arbitrary restriction to its literal seed is justified. |
| Final assembly section 5 | `global:orbit` | The transported high restriction is an actual induced restriction. Its full and local scores are preserved. Local class renaming is extended bijectively to whole global classes; every other class gets its own fresh name. No class is split or merged, and the complete joint bit law is carried along. The special displayed names in \(N_7\) are retained explicitly. |
| Final assembly section 5 | `global:orbit` | Every new class contains an outside token, proving \(r\le C(\sigma)\le r+16\). Identifications with seed classes are included. Neither connectedness nor control of the other fourteen local scores is added to this argument. |
| Final assembly section 6 | `global:assembly` | The connected loopless graph has \(2\le C\le16\) by its spanning tree and fifteen edge occurrences, with parallel edges allowed. The three disjoint exhaustive cases are a sharp score, no sharp score with all scores at most five, and no sharp score with at least one score above five. Equality endpoints, the local class-count domain, exact catalogue identity, and the existential selected-plane hypothesis are retained. |
| Final assembly section 7 | `global:assembly` | The convex combination keeps the same tokens and each leaf's actual local restrictions. A sharp leaf is covered by the sharp case; preservation of none-sharpness is not used. A nonseparated partition has \(s_\pi\le14\), including the one-class partition and every loop pattern. The exact witness supplies unrestricted attainment without a none-sharp hypothesis. |
| Final assembly section 8 | `global:matrix-application` | Both index maps are bijections; column balance is proved by a fixed-point-free row involution; distinctness is proved at zero and the coordinate vectors. Every column partition corresponds bijectively to a token partition with the same actual bits and all sixteen rows, giving equality of scores and of maxima. The identical game convention then gives \(171/480=57/160\). |

No quantifier was weakened in the connected-to-arbitrary transition or the finite-to-measurable transition. The source's explanation of actual restrictions, rather than independently selectable local partitions, remains explicit.

## Balanced-matrix proof: all sections retained

The theorem `core:matrix` has the exact source hypotheses: arbitrary positive even \(m\), arbitrary positive \(n\), labelled distinct balanced columns, possibly repeated rows, and every partition of the column set. It uses one original bit per actual class and every row, and includes completed-measure and almost-everywhere strategy conventions.

The source's seven proof components survive in full:

1. **Measurable versions.** The measurable fibre representatives \(B_k\), the least-index definition, the exceptional no-index case, both fibre formulas, the countable null union, and the extension of almost-everywhere strategies are retained. The success-event difference is contained in the same two marginal null events.
2. **Exact coupling law.** The independent row sequence \(R\), independent uniform column \(J\), independent stack \(Y\), and \(Z_k^j=2M_{R_k,j}-1\) are unchanged. Balance supplies each marginal; the full finite-coordinate calculation supplies the product law; conditioning on \(J\) and mixing preserve that law; independence from \(Y\) follows from the product construction. No independence among different \(Z^j\) is used.
3. **Actual partition and bits.** For fixed \(R\), the partition is equality of the actual integers \(g(Z^j)\). Distinct classes select distinct coordinates of \(Y\), giving joint probability \(2^{-C(\tau_R)}\) for every class-bit assignment. Repeated occurrences keep a shared bit.
4. **Pointwise inequality.** Averaging over \(J\) gives the same indicator sum and the same row \(R_{f(Y)}\). Maximization is over every row, independently of whether a row occurs in the sampled sequence. Unbounded output coordinates and infinite input dependence of \(f\) remain admissible; dependence on selected bits is handled pointwise.
5. **Integration and supremum.** Fixed-\(R\) integration uses the exact bit law, followed by integration over \(R\) and the supremum over arbitrary strategies. One-class and singleton-class endpoints, repeated rows, and coinciding selected coordinates remain covered.
6. **Measurability.** Coordinate maps, composition with \(g\), integer-equality events, the finite-valued partition map, and both random-index evaluation formulas are retained. Variable class names are replaced by column-indexed indicators when needed. Boundedness and product-space integration justify the conditional-expectation versions without assigning mass to a singleton row sequence. Null changes to \(g(Z^j)\) are controlled using each stack's law and a finite union.
7. **Distinct-column collision observation.** The source's optional collision calculation remains: the probability of agreement on the first \(N\) coordinates is \((1-d_{ij}/m)^N\); decreasing events, the finite union over pairs, and the case \(n=1\) are included. It is not promoted to an extra premise of the inequality.

## Component averaging: construction and law retained

The theorem `core:components` preserves the exact convex-representation contract, including rational nonnegative weights, the same thirty tokens, independent fair bits on each leaf's actual classes, connectivity, and at most sixteen classes.

The proof retains the full character expansion, class-size scalar term, mean-zero argument, and simultaneous sign reversal yielding

\[
A_4(\pi)=\frac{15}{2}+\frac14\mathbb E\max_x F(x).
\]

For classes in distinct components, the merge in the positive branch is unchanged. The negative branch swaps every edge in the chosen component before merging, so it negates exactly that component's class functions and preserves unordered endpoint pairs. Both branches retain separation. The equality-conditioned cube has exactly one preimage per merged assignment and conditional probability \(2^{-(C(\pi)-1)}\). The opposite-sign conditioned cube is carried bijectively to an equal-sign cube by reversal of all signs in the component. The products of signs and class functions agree with the endpoint-exchanged partition. Both conditioning probabilities are \(1/2\), giving the same exact averaging identity.

Each branch reduces both vertex count and component count by one without splitting a component. The induction, at most \(2^{k-1}\) leaves with multiplicity, rational weights, spanning-tree count of distinct edge occurrences, and retention of every row are present. The source's warning that sharpness need not be preserved is retained both in the theorem and in the assembly application. Historical route commentary is omitted without omitting any proof step or adding a mathematical dependency.

## Attainment: exact object and complete expectation retained

The ordered list in `core:attainment` matches both source proof and contract entry by entry, including every reversal of endpoint order. It names all thirty tokens exactly once, uses exactly the six nonempty classes, and has distinct endpoints at every frequency.

The full character expansion and mean-zero/sign-reversal conversion are retained. The first three frequencies give the identical \(P(u)\); the all-equal versus two-nonzero-coefficient cases, independence of two distinct nonzero frequencies in the two-dimensional space, pointwise bound, probability \(3/4\), expected maximum three, and zero mean at fixed \(u_0\) are all included.

For each of the three outer cosets, the lowest-bit sign pattern and the four-term factorization yield the same indicator of \(u_0=(1,0)\). The publication defines the restricted character notation explicitly and retains all three coefficients of \(H(v)\), its two possible maxima, the case probabilities, and independence from the signs in \(P\).

The complete process \(F(u,v)=P(u)+4\mathbf1_{\{u=u_0\}}H(v)\) is unchanged. When the last three signs are not all equal, the publication explicitly compares \(P(u_0)+16\ge12\) with every outside row's value at most four, and then uses the independent first three signs to obtain conditional expectation sixteen. The all-equal case has conditional expected maximum three. Consequently it retains the complete calculation

\[
\mathbb E\max_x F(x)=\frac14\cdot3+\frac34\cdot16=\frac{51}{4},
\qquad
A_4(\pi_*)=\frac{15}{2}+\frac{51}{16}=\frac{171}{16}.
\]

All sixteen rows, including zero and every row outside the indicated slice, are accounted for. The witness remains an unrestricted attainment result, with no none-sharp assertion.

## Limits and final disposition

The checked publication files preserve all mathematical details of their assigned source arguments and contracts. The changes are notation, prose organization, explicit definitions, and replacement of frozen dependency identifiers by publication theorem references. No repair is requested for these exact file versions.

This verdict does not cover uninspected theorem sections, rendered typography, executable supplements, new manuscript revisions, or the provenance of prior audits. Those are separate publication checks. No suspected substantive source defect was identified in the assigned comparison.
