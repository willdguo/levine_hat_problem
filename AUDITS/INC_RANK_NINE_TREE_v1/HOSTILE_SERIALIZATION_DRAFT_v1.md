# Hostile audit — \`INC_RANK_NINE_TREE_v1\`

Status: **candidate**.

Verdict: **PASS for the exact universally quantified claim in \`CLAIM_CONTRACT_v1.md\` and its exact candidate proof version.** This is an analytic mathematical audit, not promotion or an independent-family audit. It does not prove the full hat-problem target in \`STATEMENT.md\` or establish completion of the other verification stages.

## Exact input binding

The complete mathematical input bundle was:

| Input | SHA256 |
|---|---|
| \`STATEMENT.md\`, revision \`S-0001\` | \`e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020\` |
| \`AUDIT_CHECKLIST.md\`, through revision \`AC-0009\` | \`00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200\` |
| \`CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md\` | \`9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe\` |
| \`CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md\` | \`10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163\` |

These hashes were checked before review. The task assignment supplied the candidate, contract, and checklist hashes; they matched. No reference in the inputs was followed. In particular, the proof author's source manifest, reconstruction, all other candidates, route files, evidence, prior audits, and external sources were not read. No children were used and no agent inventory was requested. No mathematical computation or enumeration was executed. The review used direct reasoning on the four authorized documents.

Promoted dependencies: none.

## Contract and scope checks

The proof retains the contract's same connected loopless multigraph \(G\), its ten vertices, fifteen distinct edge objects, at least fourteen unordered endpoint pairs, and arbitrary bijection \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\). Parallel edges remain distinct objects. It quantifies over every such graph and bijection. It does not impose unmentioned restrictions on endpoint orientation, frequency placement, local sharpness, or admissible vertex-bit assignments.

Its final event is exactly that \(D_\varepsilon\) is contained in no one of the fifteen sets \(Q_z\), with the empty set excluded from this event. Its required bound is exactly \(201/512\). The argument proves this entire auxiliary contract. A graph lemma for this class is not, by itself, a proof of the none-sharp all-separated hat conjecture; the candidate correctly limits its theorem and conclusion to its stated contract.

## Adversarial mathematical review

### Halfspaces and compatible subsets

For a nonzero normal \(z\), the functional \(a\mapsto a\cdot z\) is nonzero on a four-dimensional space, so its one-fiber has eight elements, none zero. Distinct nonzero normals over \(\mathbb F_2\) are independent. Thus two distinct \(Q_z\)'s meet in four elements and their union has twelve.

For one or two distinct nonzero vectors, the respective one or two independent equations with right-hand side one are solvable; any solution is nonzero. For a triple of distinct nonzero vectors, the only possible dependence is that the three sum to zero. This is precisely the inconsistent case for three right-hand sides equal to one.

Four distinct nonzero vectors have rank at least three. At rank three, their dependence space has dimension one, and a dependence cannot have support one or two. Hence the only obstruction is a dependence on three elements; a dependence on all four has even support and is consistent. This validates the four-element compatibility characterization, including both rank-three and rank-four cases.

Two different zero-sum triples cannot share two elements, since those two determine the third. Thus a four-element set contains at most one such triple. In a nine-element set, each triple has exactly six four-element extensions. The low-cardinality count is therefore
\[
1+9+36+(84-l)+(126-6l)=256-7l.
\]

A compatible subset with at least five elements cannot span a space of dimension at most three: on such a space a nonzero restricted functional has at most four one-values, and a zero restricted functional has none. It therefore spans all of \(W\), and the normal of a containing halfspace is uniquely determined. This proves, rather than assumes, that high-cardinality compatible subsets are not counted twice. Under the no-complete-halfspace hypothesis \(n_8=0\), their count is exactly
\[
n_5+7n_6+29n_7.
\]
The numbers \(7\) and \(29\) are the sums of the relevant binomial coefficients for six and seven points. Combining the two counts gives the claimed exact expression for \(N(S)\).

### The two intersection cases cover every nine-element set in scope

Two seven-point intersections inside a nine-element set would intersect in at least five points, contrary to the four-point intersection of different halfspaces. Therefore \(n_7\) is either zero or one.

If \(n_7=1\), write \(S\cap Q=Q\setminus\{p\}\) and \(S\setminus Q=\{a,b\}\). The distinct nonzero vectors \(a,b\) in the kernel of the normal of \(Q\) are independent, and \(p\) is outside that kernel. The three vectors are independent. A different halfspace meeting \(S\) in six points must contain both \(a,b\) and all four points of its intersection with \(Q\), and must omit \(p\). The resulting three independent equations on its normal have exactly two solutions. They are nonzero because their value at \(a\) is one. Hence \(n_6\leq2\). The further bound \(n_5\leq14-n_6\) is valid even when other intersection sizes occur. Since \(l\geq0\),
\[
N(S)\leq256+(14-n_6)+7n_6+29
=299+6n_6\leq311.
\]
Only necessity of the three equations is required, so no converse or exact classifier is silently used.

If \(n_7=0\), pair incidence gives
\[
\sum_j n_j\binom j2=4\binom92=144.
\]
Every term is nonnegative, and a six-point intersection contributes fifteen, so the integer \(n_6\) is at most nine. Also \(n_5\leq15-n_6\). For each \(a\in S\), the fourteen nonzero vectors different from \(a\) form seven disjoint pairs \(\{b,b+a\}\). There are eight other elements of \(S\), so at least one pair is wholly present. Thus every element belongs to a zero-sum triple; counting incidences yields \(3l\geq9\), hence \(l\geq3\). Therefore
\[
N(S)\leq256-21+(15-n_6)+7n_6
=250+6n_6\leq304\leq311.
\]
No nine-element set satisfying the counting lemma's hypotheses is omitted.

### Spanning-tree existence and exchange argument

A connected graph on ten vertices has spanning trees of nine edges. The argument that deletes cycle edges works for finite multigraphs, including a two-cycle formed by parallel edges. The exchange step adding an edge of \(T'\setminus T\) and deleting an edge of the resulting cycle outside \(T'\) increases intersection with \(T'\); otherwise that entire cycle would lie in \(T'\). It supplies the needed connectivity of the exchange graph without assuming simplicity.

A nine-label set contains at most one complete halfspace because two complete halfspaces have twelve distinct labels. Two trees differing by one edge have ten edges in their union. Injectivity of the label map therefore prevents their containing distinct complete halfspaces. Under the contradiction assumption that every tree contains a halfspace, exchange connectivity forces the same halfspace into every tree.

Every one of its eight edges is a bridge: if its deletion preserved connectedness, a spanning tree of the deletion graph would avoid it. Deleting the eight bridges gives exactly nine components, since a remaining selected bridge cannot gain an alternative path after other deletions. Nine nonempty components on ten vertices consist of one two-vertex component and eight singleton components. The seven remaining edges can only join the two vertices of that component, since loops are forbidden. The original graph would then have at most nine unordered endpoint pairs, counting at most eight for the removed bridges and one for all remaining edges. This contradicts the hypothesis of at least fourteen endpoint pairs.

There is no gap from graphs with fewer than eight bridges, parallel edges, leaves, or high-degree vertices: the contradiction argument forces eight particular bridges and then rules that configuration out. It never assumes beforehand that the graph has them. The hypothesis on the number of distinct endpoint pairs is stronger than this particular contradiction needs, which is harmless.

### Probability and event direction

Root the selected tree. Each of the \(2^9\) assignments of its edge cut bits extends to exactly two of the \(2^{10}\) vertex-bit assignments, by choosing the root value and then determining all other vertex values recursively. The nine tree cut bits are therefore jointly uniform. This uses the full independent fair vertex-bit law and makes no independence assertion for non-tree edges.

The label bijection identifies these tree cut-bit assignments with the \(512\) subsets of \(S=\lambda(T)\). If the full cut-label set \(D_\varepsilon\) lies in a halfspace, its restriction \(R_\varepsilon=D_\varepsilon\cap S\) lies in the same halfspace. Accordingly,
\[
\Pr[\exists z\ne0:D_\varepsilon\subseteq Q_z]
\leq \frac{N(S)}{512}\leq\frac{311}{512}.
\]
The direction is correct: compatibility of the tree restriction is a necessary, not a sufficient, condition for compatibility of the whole cut. Taking complementary events gives exactly \(201/512\).

The compatible-subset count includes the empty set. In a connected graph the all-zero tree cut assignment extends to the two constant vertex assignments, giving empty full cut; these are correctly placed in the compatible event. Small cut supports, arbitrary non-tree dependencies, and coincident cut bits on parallel edges do not affect the necessary-condition bound.

## Explicit checklist dispositions

Here, “not applicable” means the item concerns an object or inference absent from this auxiliary proof; it is not a passed check of a separate protocol artifact.

| Item | Disposition and evidence |
|---|---|
| \`AC-001\` | **Pass, scoped.** The proof proves its graph-cut probability contract; it does not identify it with a partition score, optimum, or refutation of the main target. |
| \`AC-002\` | **Not applicable to rows and tokens.** The auxiliary theorem quantifies over exactly ten graph vertices and fifteen edges, with all vertex states included. No restriction of the sixteen hat rows or thirty tokens is asserted. |
| \`AC-003\` | **Pass.** One global vertex-bit assignment defines every cut edge. Only the tree restriction is proved jointly uniform; no independence of hyperplane restrictions is used. |
| \`AC-004\` | **Pass for its actual normal sets.** All fifteen nonzero normals are included. No local token classes are split, merged, or independently resampled. |
| \`AC-005\` | **Not applicable.** The theorem has no sharpness hypothesis and uses no sharp catalogue or transported catalogue membership. |
| \`AC-006\` | **Pass for contract scope.** The graph is loopless and parallel edges are distinct. No additional condition on cross-frequency vertex identifications or token separation is imposed. |
| \`AC-007\` | **Pass within scope.** Parallel edges, bridges, leaves, and high degrees are covered. The theorem explicitly requires connectedness; disconnected graphs are not claimed. Local class disappearance is not used. |
| \`AC-008\` | **Pass.** Full-cut compatibility implies tree compatibility, giving the stated upper bound before complementation. No exchange of maxima is made. |
| \`AC-009\` | **Not applicable.** No hat-plane incidence sum or local score bound is used. The frequency-pair incidence is four and is separately proved. |
| \`AC-010\` | **Pass.** No symmetry quotient or orbit reduction is used. Tree exchanges preserve the actual graph edges and their fixed injective labels. |
| \`AC-011\` | **Pass.** The counting and tree lemmas are established in the proof. No unproved compatibility theorem equivalent to the desired conclusion is invoked. |
| \`AC-012\` | **Pass.** The reasoning covers every graph and label bijection in the contract; all counts and probability bounds are exact. No finite experiment is a premise. |
| \`AC-013\` | **Not applicable.** This is not a refutation of the hat target and offers no candidate violating partition. |
| \`AC-014\` | **Not applicable.** No equality for the hat optimum or consequence for \(V_2\) is asserted by the auxiliary contract. |
| \`AC-015\` | **Pass.** Promoted dependencies are explicitly none; the substantive auxiliary lemmas are proved in the candidate. The candidate label is retained. |
| \`AC-016\` | **Outside this audit's authorized bundle.** No reconstruction brief was read. This audit makes no leakage verdict for a brief and does not replace its required fresh leakage check. |
| \`AC-017\` | **Pass for analogous state edge cases.** Empty cuts are included in compatibility. Small supports are directly included in the subset count. No positive loss in every state is asserted. |
| \`AC-018\` | **Pass.** The quantitative mechanism is the proved bound of \(311\) compatible tree subsets out of \(512\); no deficit identity substitutes for an inequality. |
| \`AC-019\` | **Pass.** Exact frequency labels and their linear dependencies are retained. No unpositioned weight enumerator is used. |
| \`AC-020\` | **Not applicable.** No polynomial minimum or interchange of statewise decoding and averaging occurs. |
| \`AC-021\` | **Not applicable to sharpness.** The contract is explicitly orientation-free and has no sharpness claim. This does not purport to determine a hat partition's sharpness from its unordered graph. |
| \`AC-022\` | **Pass, scoped.** The graph class is explicitly ten vertices with the given edge-pair threshold. No structural theorem covering all hat partitions is claimed. |
| \`AC-023\` | **Pass.** Uniformity of tree bits is derived from exactly two vertex preimages per edge-bit assignment, not inferred from pairwise independence or covariance. |
| \`AC-024\` | **Not applicable.** No vertex or class merging and no monotonicity of partition scores are used. |
| \`AC-025\` | **Not applicable.** No Fourier-width or \(A_4\) normalization enters the theorem. The probability denominator \(512=2^9\) is derived directly. |
| \`AC-026\` | **Pass.** No pairwise intersection criterion is used to deduce a common maximizing row. The sole common-halfspace conclusion follows from uniqueness for each tree and exchange connectivity. |
| \`AC-027\` | **Not applicable.** There is no circuit packing, state-dependent optimization, or transversal argument. |
| \`AC-028\` | **Not applicable.** No partition gluing or inferred transitivity occurs. The same graph and label map are used throughout. |
| \`AC-029\` | **Not applicable.** There is no endpoint-orientation parity test or quadratic-form reduction. Cut bits are explicitly defined from vertex bits. |
| \`AC-030\` | **Not applicable.** Bridge deletion is a graph contradiction, not an averaging reduction to sharp or nonsharp partitions. |
| \`AC-031\` | **Pass for rank and counting issues.** All invoked independent equation counts and the uniqueness of a normal for a spanning set are justified. No saturated range bound or orientation consistency is assumed. |
| \`AC-032\` | **Pass.** The proof establishes four-point intersections and twelve-point unions of different affine halfspaces before using uniqueness in nine labels or impossibility in ten labels. |
| \`AC-033\` | **Not applicable.** No assertion about connectedness of sharp catalogue templates is made. |
| \`AC-034\` | **Pass.** No unlabelled isomorphism is substituted for a linear frequency action. Arbitrary actual label bijections remain covered. |
| \`AC-035\` | **Not applicable.** No coefficient feasibility, output means, cell masses, or total-variation contraction occurs. |
| \`AC-036\` | **Not applicable.** No local score catalogue or score-threshold combination is used. |
| \`AC-037\` | **Not applicable.** No local class count is asserted. The nine components after removing eight bridges are explicitly counted and their vertex sizes derived. |
| \`AC-038\` | **Pass for the read contract; separate brief unreviewed.** The contract states its graph, labels, distribution, event, universal conclusion, and no promoted dependencies. It does not transmit the candidate's subset count, tree-exchange case structure, bridge count, or derivation as contract acceptance conditions. No reconstruction brief was in the authorized inputs. |

## Final verdict and limits

**PASS.** The exact candidate version proves the exact contract by a complete analytic argument. I found no mathematical failure, uncovered quantified case, incorrect count, inequality reversal, or circular dependency.

The result remains **candidate** until all remaining required version-bound verification stages pass. This hostile audit alone neither promotes it nor certifies the main hat-problem statement. No cross-family review was conducted.
