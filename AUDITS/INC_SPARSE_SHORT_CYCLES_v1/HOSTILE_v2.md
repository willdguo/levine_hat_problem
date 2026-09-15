# Hostile audit — `INC-SPARSE-SHORT-CYCLES-001` v2

Verdict: **PASS**, bound only to the exact candidate and claim contract below and to checklist revision **AC-0009**. The proof establishes the complete universally quantified claim in that contract. This verdict does not promote a claim or establish the main campaign target by itself. The candidate's status remains **candidate** until the other required checks and promotion procedure are complete.

## Exact authorized mathematical inputs

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `AUDIT_CHECKLIST.md`, revision `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`.
- `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md`, SHA256 `2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869`.

All three assignment-specified hashes match. There are no promoted dependencies. The separate input manifest records the complete inspection boundary. No numerical computation, web lookup, child delegation, or unlisted mathematical input was used.

## Claim and quantifier check

The candidate statement agrees with the contract: every finite loopless multigraph with no isolated vertices, exactly fifteen edges, at least fourteen represented unordered endpoint pairs, and \(q=|W|-\kappa\geq10\); every bijection from its individual edges to the fifteen nonzero vectors of \(\mathbb F_2^4\); and independent uniform bits on its original vertices. The conclusion is the lower bound \(13/32\) for the event that no nonzero \(z\) has \(D(e)\subseteq Q_z\). Parallel edges remain separate labelled edges throughout. No connectedness, orientation, score, sharpness, or equality assumption enters the proof. The event's universal quantifier ranges over all fifteen nonzero \(z\), and all vertex assignments have the stated uniform probability.

The graph theorem is an auxiliary claim. It makes no unproved assertion that all partitions in `STATEMENT.md` meet its graph hypotheses, and therefore does not purport to settle the campaign target on its own.

## Proof verification and adversarial checks

### Cycle space and allowable graph types

The spanning-forest proof of \(\dim\mathcal C(K)=m_K-n_K+k_K\) works for disconnected multigraphs with isolated vertices. Each nonforest edge gives a cycle with a unique nonforest coordinate, including a length-two cycle when the edge is parallel to a forest edge. Eliminating these coordinates from any even edge set leaves an even set on a forest; such a set is empty by the degree-one property. The dimension formula consequently gives \(c=15-q\), and the assumptions give \(0\leq c\leq5\).

With fifteen edges, at least fourteen distinct endpoint pairs leave precisely two possibilities: all pairs are distinct, or exactly one pair occurs twice and every other pair once. A triple pair or two doubled pairs would leave at most thirteen distinct pairs and is excluded by the actual hypothesis, not by an extra assumption.

### Complete short-even-set bound

For a simple graph of cycle dimension \(s\), indicators of triangles through a fixed edge \(uv\) are independent: the edge \(uw\) distinguishes the triangle with third vertex \(w\) from all other triangles through \(uv\). This remains true in a disconnected graph. Thus any one edge lies in at most \(s\) triangles. Removing an edge belonging to a triangle leaves an alternate path between its endpoints, so it preserves the component count and lowers the cycle dimension by exactly one. Induction gives the stated triangle bound \(T(K)\leq s(s+1)/2\), with both the forest base case and the case of no triangles covered.

A nonzero even set with one edge is impossible because there are no loops. Two edges form an even set exactly when they have the same endpoints. For three edges, every participating vertex has even positive degree and degree at most three, hence degree two; the total degree six forces three participating vertices. Their three pair multiplicities solve the stated degree equations and are all one. These observations classify every nonzero even set with at most three edges.

In the simple case this gives \(B(G)=T(G)\leq c(c+1)/2\). In the doubled-pair case, deleting one copy preserves vertices and components and gives a simple graph of dimension \(s=c-1\). There is one two-edge even set. Each triangle not using the distinguished remaining edge has one lift, and each triangle using it has two lifts. Thus \(B(G)=1+T(K)+t\) with \(t\leq s\). The bound simplifies exactly as
\[
1+\frac{(c-1)c}{2}+(c-1)=\frac{c(c+1)}2.
\]
In particular, the boundary case \(c=1\) allows the doubled pair and gives exactly the permitted one short even set; \(c=0\) necessarily falls in the simple case. No class of short even sets is omitted.

### Exact probabilities and incidence count

For any nonzero \(z\), its perpendicular hyperplane contains exactly seven nonzero frequency vectors. Bijectivity gives exactly seven edges in \(G_z\). Every original vertex is retained, so isolated vertices contribute both to \(|W|\) and to \(k_z\).

Since \(Q_z\) is exactly the complement of the nonzero part of \(H_z\), the event \(D(e)\subseteq Q_z\) is equivalent to requiring equality of endpoint bits on every edge of \(G_z\). Those requirements mean exactly that each connected component has a constant bit. Consequently there are \(2^{k_z}\) successful assignments among \(2^{|W|}\), and the probability is exactly
\[
2^{k_z-|W|}=2^{-7+c_z}.
\]
The argument correctly uses the same original bits for every hyperplane, and does not assume the hyperplane events are independent.

The cycle-space injection from \(G_z\) into \(G\) identifies its vectors exactly with the even edge sets supported in that hyperplane. If a support's labels span a subspace of dimension \(r\), the nondegenerate dot product gives exactly \(2^{4-r}-1\) nonzero vectors perpendicular to that subspace. Double-counting therefore proves the stated identity for \(\sum_{z\ne0}2^{c_z}\), including the zero cycle vector, which contributes fifteen.

Every nonzero even set has at least two individual edges. Their labels are distinct nonzero binary vectors, and two such vectors are independent, so \(r\geq2\). A subspace of dimension two has only three nonzero vectors; hence \(r=2\) implies support size at most three. For \(r=2\), the incidence contribution is three and is bounded by the proposed right side with equality. For \(r=3\) it is one, and for \(r=4\) it is zero; both obey the same proposed bound whether or not the support is short. In particular, the proof only uses the valid implication from low rank to short support and does not incorrectly assert its converse.

There are \(2^c-1\) nonzero cycle vectors. The complete count is therefore bounded by
\[
15+(2^c-1)+2B(G)\leq14+2^c+c(c+1)\leq14+32+30=76.
\]
The last step holds for every integer \(0\leq c\leq5\): separately \(2^c\leq32\) and \(c(c+1)\leq30\). No extremal graph or extremal labeling is assumed to exist.

### Final inequality and degenerate assignments

The union bound gives the upper bound \(76/128=19/32\) for the existence of a containing \(Q_z\); taking the complement gives \(13/32\), with the required inequality direction. Overlap among events only weakens this upper bound and cannot invalidate it. The zero cut support belongs to all fifteen subset events exactly as the contract requires. In particular, constant bit assignments, all-zero/all-one assignments, and assignments activating only one vertex are included in the direct assignment count. Components, bridges, arbitrary degrees, isolated vertices in restrictions, and the allowed parallel pair need no separate probability law. This is an analytic proof for all admitted graphs and labelings, not finite experimental evidence.

### Dependencies and circularity

The proof uses only its proved cycle-space formula, proved short-even-set bound, elementary binary linear algebra, direct counting, and the union bound. None invokes the target score bound, a sharpness catalog, a numerical classifier, an incidence-slack reformulation, or an unproved compatibility assertion. Its mention of a provenance manifest is not a mathematical dependency, and that manifest was not inspected. Every mathematical step needed for the exact contract is present in the authorized candidate.

## Disposition of every checklist item through `AC-0009`

| ID | Applicability and disposition |
|---|---|
| `AC-001` | Applicable scope check: the candidate proves its auxiliary graph probability inequality only, not an optimum statement or a target refutation. No conflation occurs. |
| `AC-002` | The sixteen-row/thirty-token score domain is outside this contract. The candidate covers its entire fifteen-edge domain and every independent vertex-bit assignment, without a class-count truncation. |
| `AC-003` | Applicable and passed: all restrictions use the same original vertex bits; the union bound needs no independence between events. |
| `AC-004` | Applicable and passed: every one of the fifteen nonzero \(z\) is counted; all original vertices are retained in each \(G_z\), with no splitting or merging of vertices. |
| `AC-005` | Not used: no sharpness classification, numerical equality, catalog transport, or catalog-cardinality argument enters the contract or proof. |
| `AC-006` | Applicable graph analogue passed: looplessness is explicit; arbitrary identifications across different edges are covered through arbitrary vertices and endpoints. The proof adds no separation condition. |
| `AC-007` | Applicable and passed: disconnected graphs, arbitrary degrees, bridges, singleton local vertices, disappearing local incidences, and the possible doubled pair are covered. More parallel multiplicity is excluded only by the stated endpoint-pair count. |
| `AC-008` | Applicable and passed: all double counts are identities; short-support estimates and the union bound are upper bounds; complementing yields the asserted lower bound. No maximum exchange is used. |
| `AC-009` | The local score bound and its residual gap are not used. The needed incidence fact here is exactly seven labelled edges in each hyperplane, proved from its dimension. |
| `AC-010` | No symmetry or orbit reduction is used. The labeling remains an arbitrary fixed bijection, and no endpoint constants or bits are transformed. |
| `AC-011` | Applicable and passed: the proof closes with independent elementary estimates, and uses neither the target nor an unproved equivalent global condition. |
| `AC-012` | Applicable and passed: integer dimension/counting identities and exact rational arithmetic give full coverage of the contract. No numerical experiment is a premise. |
| `AC-013` | Not a refutation; no counterexample validity or strict score violation is claimed. |
| `AC-014` | No equality conclusion or infinite-game consequence is claimed, so a matching partition and the factor \(1/30\) are not required for this contract. |
| `AC-015` | Applicable and passed: the contract has no promoted dependencies, and the proof establishes its ingredients internally. This audit does not advance the candidate's status by itself. |
| `AC-016` | The reconstruction brief is outside this hostile auditor's authorized input bundle and was not inspected. Its protocol check belongs to the separately required leakage record; it is not a mathematical premise of this proof. |
| `AC-017` | No positive statewise incompatibility is assumed. Empty cuts and constant or sparse bit assignments are covered by the exact component-constant assignment count and by overlapping subset events. |
| `AC-018` | No deficit-plus-slack identity is offered as a proof. The explicit short-even-set estimate supplies the quantitative mechanism for this separate probability contract. |
| `AC-019` | No activation-space weight enumerator is used. The span rank in the double count is taken from the actual support labels, preserving their placement. |
| `AC-020` | No minimum-exponent extraction or averaging of decoding polynomials is used. |
| `AC-021` | No inference about sharpness from an unoriented graph is made. The contract and the cut-support event do not involve endpoint orientation. |
| `AC-022` | There is no global forbidden-pattern classification. Dense graphs excluded by the explicit dimension hypothesis are not claimed covered; a forest of fifteen disjoint edges is covered at \(c=0\). |
| `AC-023` | Applicable and passed: the calculation starts with fully independent uniform vertex bits and directly counts assignments; covariance is not substituted for their joint law. |
| `AC-024` | No score monotonicity or class-coarsening assumption is made. Deleting one parallel edge is only used to count short even sets with its exact change in dimension. |
| `AC-025` | No Fourier-width score normalization is used. Probability normalization is verified directly as \(2^{k_z-|W|}=2^{-7+c_z}\). |
| `AC-026` | No pairwise compatibility is upgraded to a common maximizing row. Event overlaps are allowed without any compatibility assertion. |
| `AC-027` | No circuit-packing weights, state-dependent optima, or transversal equivalence is used. The proof counts actual cycle-space vectors. |
| `AC-028` | No local partition gluing or inferred transitivity is used. Each restriction is explicitly built from the fixed graph and retains its vertex identities. |
| `AC-029` | No quadratic endpoint-parity claim or basis test for a nonlinear identity is used. The only linear independence claim concerns actual triangle indicators with distinguishing coordinates. |
| `AC-030` | No component averaging changes a partition or sharpness. Components enter only in exact dimension and bit-assignment counts. |
| `AC-031` | No saturated range bound or orientation consistency at equality is asserted. The rank counts used here are the exact perpendicular-subspace counts, checked above. |
| `AC-032` | No uniqueness claim about affine eight-sets occurs. All possible containing \(Q_z\) are included in the union bound, even if several contain the same cut support. |
| `AC-033` | No sharp-template connectedness or graph catalog exclusion is used. Disconnected graphs are included directly. |
| `AC-034` | No unlabeled graph isomorphism or frequency-orbit identification is used. The proof holds for each actual edge-label bijection separately. |
| `AC-035` | No coefficient-feasibility relaxation or prescribed output means are involved. |
| `AC-036` | No threshold catalog or score classification is combined. All graph cases admitted by this contract are the explicit simple and single-doubled-pair cases. |
| `AC-037` | Applicable and passed: \(G_z\) retains all vertices and explicitly includes isolated vertices in \(k_z\); no constant surviving local-class count is presumed. |
| `AC-038` | The inspected contract contains the final graph claim and its hypotheses, domain clarifications, and no promoted dependencies; it does not disclose an internal cycle case split or intermediate classifier count. The unseen brief and full leakage protocol are reserved to the leakage checker. |

## Final version-bound disposition

**PASS.** No mathematical failure, missing graph case, unsupported probability identity, arithmetic error, unproved dependency, or circular step was found in the exact candidate version identified above. This hostile audit checks the complete contract against every applicable item of `AC-0009`. It supplies no verdict on an unseen reconstruction or brief, and cannot replace the other verification stages.
