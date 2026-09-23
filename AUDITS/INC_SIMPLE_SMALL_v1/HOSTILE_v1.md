# Hostile audit — INC-SIMPLE-SMALL-001 version 1

**Verdict: PASS.** This verdict is bound to exactly `CANDIDATES/INC_SIMPLE_SMALL_v1/CANDIDATE_PROOF_v1.md`, SHA256 `54e3a2f7ca1310ffc489ddc9fc128844596479e1a859a5cbd36e8d85ecff3daa`, and `CLAIM_CONTRACT_v1.md`, SHA256 `100b42bb813602d83bfc36205a7afbedd96c8cc24fbdb904e3ee518b6b6bbfc2`. Checklist examined: `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`. Exact inputs and isolation restrictions are recorded in `HOSTILE_INPUT_MANIFEST_v1.md` in this directory.

Status of the examined mathematical claims: **candidate**. This hostile audit alone neither advances their status nor proves the fixed hat-problem target. The verdict certifies the complete mathematical proof of the standalone contract, subject to the remaining separately assigned verification stages.

## Claim and quantifier audit

The contract quantifies over every finite connected simple graph with exactly \(15\) edges and \(C\in\{7,8,9\}\), every bijection from those edges to \(\mathbb F_2^4\setminus\{0\}\), and independent fair original vertex bits. Its required outputs are exactly \(p\geq3/8\), \(p\geq25/64\), and \(p\geq93/256\) for those three respective vertex counts. The proof uses all those hypotheses, introduces none stronger, and supplies all three conclusions. In particular, it never assumes a generic frequency labelling, an endpoint orientation, nonsharpness, a graph-score relation, or a favorable labelling distribution. No promoted dependencies or external mathematical citations occur.

The contract is a genuine auxiliary statement. It expressly excludes a conclusion about \(A_4\), and the candidate does not present its special graph scope as resolution of `STATEMENT.md`.

## Detailed adversarial checks

### Cut law, hyperplanes, and union count

The vertex-to-edge map has precisely the constant assignments as its kernel because the original graph is connected. Its image has dimension \(q=C-1\); the two preimages of every vector give exactly the uniform cut law claimed, without replacing the original independent-bit distribution. For a seven-edge hyperplane subgraph, including isolated original vertices, the local kernel has dimension \(C-r_H\). Quotienting this kernel by the global constant assignments gives \(\dim U_H=q-r_H\). Thus the asserted subspace cardinality is correct even when the local graph is disconnected or loses all incident edges at some original vertex.

There are \(15\) distinct binary frequency hyperplanes, each having \(7\) nonzero labels. Two distinct normals are linearly independent, so their kernels meet in dimension \(2\), with \(3\) nonzero labels. A cut vanishes on \(H_z\setminus\{0\}\) exactly when its support lies in \(Q_z\). All subspaces use the same global cut vector and shared bits. Removing zero before applying the union bound yields equation (2) in the correct direction. A specified nonzero vector occurring in eight sets contributes seven excess occurrences, so subtracting seven remains valid even in the presence of additional overlaps. The all-zero and all-one original assignments both map to the one zero cut; it is retained exactly once and is good.

### Seven-edge ranks and isolation counting

For each nontrivial component the number of vertices is its rank plus one. Simplicity bounds its edges by the corresponding binomial coefficient. Merging positive ranks raises the sum of these coefficients by their product, proving equation (3), including equality restrictions. Seven edges therefore force rank at least four. The rank-four component-rank partitions are exhaustively \(4\), \(3+1\), \(2+2\), \(2+1+1\), and \(1+1+1+1\). Only the first two permit seven edges; the second forces \(K_4\sqcup K_2\). The two forms have respectively \(C-5\) and \(C-6\) isolated vertices, proving (4).

A fixed global \(K_4\) has six distinct frequency labels and hence cannot occur within two distinct frequency hyperplanes, whose intersection has only three labels. Consequently planes of the second form inject into the global \(K_4\) occurrences. This proves \(J\leq K\) and (5), without assuming connected local graphs.

At a vertex of positive degree, the isolation equations require the linear functional \(a\mapsto a\cdot z\) to equal one on every incident label. If inconsistent there are no isolating planes. If consistent, a spanning family of rank \(s\) imposes exactly \(s\) independent equations and has \(2^{4-s}\) solutions, none zero. The functional is nonzero on the span, and its one-level set there has \(2^{s-1}\) elements. Distinctness of incident labels therefore gives \(d\leq2^{s-1}\), proving all entries of (6), including degrees \(7\) and \(8\). These are upper bounds and do not assume simultaneous attainability at different vertices.

For \(C=7,8,9\), the respective nonzero-subspace sizes for rank four are \(3,7,15\); the upper bounds for larger ranks are \(1,3,7\). Equation (7) therefore correctly becomes \(16+2n_4\), \(46+4n_4\), and \(106+8n_4\). Larger local ranks only improve these upper bounds.

### Every clique estimate in Section 3

A clique through a vertex chooses three neighbours, so degrees at most two, three, and four lose at most zero, one, and four cliques upon deletion. Two distinct four-subsets of a five-vertex set intersect in exactly three vertices; their cliques require nine distinct edges. Therefore at most seven or six edges on five vertices allow at most one clique. Completing any graph with at most nine edges to \(K_5\) minus an edge leaves exactly two cliques, proving that bound for every such graph.

In \(K_6\), a missing edge occurs in six four-subsets. Two missing edges jointly occur in three four-subsets if incident, and one if disjoint. For thirteen retained edges, inclusion-exclusion gives six or four cliques. For twelve retained edges, the three missing edges give \(15-18+(3+2A)-B=2A-B\). When \(A\leq2\) the expression is at most four. When \(A=3\), the three edges form a star or triangle: a third edge meeting two incident edges either uses their shared endpoint or joins their other endpoints. The values of \(B\) are respectively one and three, giving five or three cliques. Thus the claimed six-vertex bounds of six and five are established.

At most ten or nine edges on six vertices imply a vertex of degree at most three. Deleting a vertex of degree at most two loses no clique and uses the stated five-vertex bounds; deleting degree three leaves respectively at most seven or six edges and adds at most one clique. This proves the remaining six-vertex bounds of five and two. The seven-vertex thirteen- and twelve-edge bounds follow from deletion degree at most three: the degree-three branch leaves respectively ten and nine edges on six vertices. The seven-vertex ten- and nine-edge bounds use deletion degree at most two, since their average degrees are below three. Finally, the eight-vertex thirteen- and twelve-edge bounds use deletion degree at most three, leaving respectively ten and nine edges on seven vertices in the degree-three branch. These arguments verify all ten entries of (8). Every averaging inequality is strict enough to give the stated integer degree, and isolated vertices are permitted. Graph completion is used only for increasing the number of cliques at a fixed vertex count.

### Bridge restrictions and overlap correction

An original bridge lies in no original cycle and thus in no subgraph cycle. Deleting any selected set of original bridges increases the component count by the set's size, reducing rank by that size. A rank-four seven-edge subgraph containing two bridges would leave five edges of rank two, impossible by (3). If it contains one specified bridge, deleting that edge leaves six edges of rank three, forcing exactly a \(K_4\) among nontrivial components. Two rank-four planes containing the specified bridge would give two such cliques with exactly two shared edges, because their seven-edge sets intersect in three edges, one the bridge. In a simple graph two clique edge sets intersect in \(\binom t2\) edges, where \(t\) is the size of their vertex intersection; this is never two. Thus each original bridge occurs in at most one rank-four plane.

For one or two distinct nonzero labels, the avoidance equations have respectively eight or four nonzero solutions. Three distinct labels either are independent, with two solutions, or sum to zero, with no solution because three required right sides sum to one. This verifies every alternative behind (9): \(n_4\leq9,6,5\) for exactly one, two, or three bridges. Removing one bridge from the connected original graph produces exactly two components. Assigning opposite bits to those components creates the actual cut supported solely on that edge. It occurs in exactly the eight bridge-avoiding subspaces. Its multiplicity therefore justifies the extra subtraction in (10) under the original distribution.

### Seven vertices

For minimum degree at least three, degrees are in \(\{3,4,5,6\}\), where each \(\phi(d)\leq(8-d)/2\); summing gives \(I\leq13\). Minimum degree two leaves \(K_6\) minus two edges after deleting such a vertex, so the remaining original degrees are all at least three; hence \(I\leq4+6\cdot2=16\). Minimum degree one leaves \(K_6\) minus one edge, and attachment to its missing-edge endpoint or to a different vertex gives exactly the two degree multisets displayed in the candidate. Their \(\phi\)-sums are fifteen and sixteen.

For cliques, the degree-one branch leaves exactly nine, the degree-two branch at most six, and minimum degree at least three permits deletion of degree three or four because the average degree is \(30/7<5\). That deletion loses at most four and leaves at most twelve edges on six vertices, hence at most five further cliques. Thus \(K\leq9\). It follows that \(2n_4\leq25\), \(n_4\leq12\), \(g\leq40\), and \(p\geq24/64=3/8\). Positive minimum degree follows from connectedness, so these cases exhaust this vertex count.

### Eight vertices

With minimum degree at least two, four degree-two vertices would remove at most eight edges when deleted, leaving at least seven on four vertices, violating simplicity. Thus \(t\leq3\). The lower bound on degree sum yields \(4h\leq6+t\). The stated pointwise bound on \(\phi\) is valid at every degree from two through seven and sums to \(I\leq17+t+h/2\). For \(t=0,1,2,3\), the allowed \(h\) are at most \(1,1,2,2\), respectively. All cases round to at most twenty except \(t=3,h=2\); there, the remaining three degrees must be \(3,3,4\), whose direct substitution gives exactly the upper bound twenty. Even if a degree pattern is not graphically realizable, using its upper bound introduces no invalid omission.

Deletion of degree two leaves thirteen edges on seven vertices without clique loss. When no such vertex exists, average degree \(30/8<4\) forces degree three, whose deletion loses at most one and leaves twelve edges on seven vertices. Equation (8) therefore gives \(K\leq6\), so \(3n_4\leq26\), \(n_4\leq8\), and \(g\leq78\). The probability is \(50/128=25/64\).

Three original bridges would leave twelve edges of rank four, exceeding ten, so there are at most two. Exactly one bridge gives \(g\leq46+36-7=75\), with failure probability at least \(53/128>50/128\). Exactly two give \(g\leq46+24=70\), with failure probability at least \(58/128>50/128\). A graph outside the minimum-degree-at-least-two case has a leaf and therefore a bridge. Hence the cases are exhaustive, with overlaps harmless.

### Nine vertices

Four original bridges would leave eleven edges of rank four, exceeding ten, so at most three bridges occur. Counts two and three give respectively \(g\leq154\) and \(g\leq146\), hence failure probabilities at least \(102/256\) and \(110/256\), both greater than required.

For minimum degree at least two, eight degree-two vertices would force the last degree to be fourteen; nine would give the wrong total degree. Thus \(0\leq t\leq7\). The eight cases in Section 9 give the following bounds, verified using the specified degree sums and deletions:

\[
\begin{array}{c|rrrrrrrr}
t&7&6&5&4&3&2&1&0\\ \hline
I\text{ upper bound}&30&28&27&25&24&22&20&18\\
K\text{ upper bound}&0&0&1&5&5&5&6&6\\
I+K\text{ upper bound}&30&28&28&30&29&27&26&24
\end{array}
\]

For the delicate \(t=3\) case, deleting the low-degree vertices removes \(6-e_{LL}\) edges. The value \(e_{LL}=3\) would exhaust all their incident degrees within a triangle, giving a disconnected component. Therefore at most eleven edges remain on six vertices. For \(t=2\) the residual count is eleven or twelve edges on seven vertices. These counts correctly use edge multiplicity one and do not double-subtract low-to-low edges. The remaining bounds follow from the already checked clique table and the degree sums. Thus \(4n_4\leq30\), \(n_4\leq7\), \(g\leq162\), and \(p\geq94/256\).

For exactly one bridge and a leaf, removing that leaf leaves a connected eight-vertex fourteen-edge core. A bridge in the core would also be an original bridge, because a cycle cannot use the removed leaf; hence the core has no bridges and has minimum degree at least two. A missing core edge exists; adding any such edge with the removed label gives a graph satisfying every hypothesis of Section 6, including bijectivity and simplicity.

The rank transfer in this last step has the correct direction. A plane avoiding the removed label has unchanged rank after removal of the isolated original leaf. A plane containing it has six core edges; adding the original leaf edge raises rank by one, while adding the replacement core edge raises rank by zero or one. Therefore completed local rank is at most original local rank. For an original rank-four plane it is also at least four, since seven simple edges cannot have smaller rank. Every original rank-four plane is consequently counted among the completed rank-four planes, implying \(n_4\leq8\) in the original graph. This does not transfer a probability distribution between graphs. Applying the original bridge-cut multiplicity correction gives \(g\leq106+64-7=163\), hence \(p\geq93/256\).

A graph with no leaf has minimum degree at least two. A remaining graph with a leaf has at least one bridge; if it has at least two the earlier bridge case applies, and otherwise it is exactly the final case. This exhausts all nine-vertex graphs in the contract.

## Checklist dispositions

Each item in the named checklist revision is disposed of below. “Not applicable” means the specific mechanism or conclusion is absent from this standalone contract and proof; it is not a claim that an unexamined part of the campaign has passed. No applicable mathematical check remains incomplete.

| ID | Disposition and evidence |
|---|---|
| `AC-001` | PASS for scope. This is a cut-support probability theorem, explicitly not a partition optimum or target refutation. |
| `AC-002` | PASS within the contract. All fifteen nonzero frequency labels and all original vertex-bit assignments are retained. The sixteen hat rows, thirty tokens, and other class counts are outside the claim, with no assertion of their coverage. |
| `AC-003` | PASS. Every \(U_H\) is a subspace of the same global cut image; no independence of restrictions is assumed. |
| `AC-004` | PASS. All fifteen hyperplanes occur, and all original vertices, including isolated local vertices, are retained for rank calculations. No local bit identity is split or merged. |
| `AC-005` | Not applicable. Neither sharpness, sharp templates, nor their transport is used. |
| `AC-006` | PASS for scope. Simplicity and connectedness are explicit hypotheses of the auxiliary theorem; it is not asserted that arbitrary target partitions satisfy them. No endpoint-token identification is performed. |
| `AC-007` | PASS within the contract. Global parallel edges and disconnected global graphs are expressly excluded by the contract. Disconnected local graphs, local isolated vertices, leaves, and high degrees are handled explicitly. |
| `AC-008` | PASS. Union bounds upper-bound good cuts; their complements lower-bound \(p\). Clique completion only increases possible cliques. The completion rank transfer in Section 10 is checked in the correct direction. |
| `AC-009` | PASS as relevant. Each hyperplane has seven edge labels and distinct ones meet in three. No local score average or insufficient \(161/32\) incidence bound is used. |
| `AC-010` | PASS. There is no orbit reduction or averaging over frequency labels. All binary linear-system counts hold for the actual arbitrary labels. |
| `AC-011` | PASS. Every internal combinatorial bound is proved; there is no unproved compatibility assertion, circular dependence, or assumption equivalent to the target. |
| `AC-012` | PASS. Integer rank, degree, clique and cut counts yield exact rational bounds, without computation or unproved enumeration. |
| `AC-013` | Not applicable. No refutation of the fixed target is claimed. |
| `AC-014` | Not applicable. No equality for the optimum or game consequence is asserted. |
| `AC-015` | PASS. The candidate declares no promoted dependency and derives all mathematical premises internally. This record does not advance its status. |
| `AC-016` | Outside this hostile role's authorized input. The reconstruction brief was deliberately not read, so this record does not certify its hint boundary; that belongs to the separate leakage check. The claim contract itself contains no strategy hints. |
| `AC-017` | PASS as relevant. Constant assignments give the explicitly retained empty cut. A singleton bridge support is constructed exactly. A one-selected-vertex assignment is an actual cut under the unchanged law, with its incident support subject only to valid isolation upper bounds. No claim of uniformly positive statewise incompatibility is made. |
| `AC-018` | Not applicable. There is no deficit-plus-slack identity or theorem-strength missing inequality. The quantitative mechanism here is the fully proved finite-dimensional union count and graph bounds. |
| `AC-019` | Not applicable. No activation-space weight enumerator or code-coordinate relaxation is used. Actual frequency placement remains in every hyperplane edge set. |
| `AC-020` | Not applicable. No polynomial minimum or interchange of statewise extraction and averaging is used. |
| `AC-021` | Not applicable. The contract depends only on cut support and imposes no sharpness conclusion, so it does not infer endpoint-oriented sharpness from unordered edges. |
| `AC-022` | PASS for scope. The theorem has the explicit simple connected \(C\in\{7,8,9\}\) scope, with no forbidden-pattern claim about other class counts or multigraphs. |
| `AC-023` | PASS. The full independent uniform vertex-bit law is used to prove uniformity of the cut image; covariance or pairwise independence is never substituted. |
| `AC-024` | PASS. No class coarsening monotonicity is assumed. The final edge replacement transfers only a proved count of local ranks, not scores or cut probabilities. |
| `AC-025` | Not applicable. No Fourier-width or \(A_4\) normalization occurs. |
| `AC-026` | PASS as relevant. There is no inference of common maximizers from pairwise intersections. The only overlap improvement subtracts the verified multiplicity of one actual cut. |
| `AC-027` | Not applicable. No circuit packing, state-dependent optimization, or transversal bound is used. |
| `AC-028` | Not applicable. No partition gluing or transitivity construction occurs. |
| `AC-029` | Not applicable. No quadratic parity, kernel polarization, or basis-only parity check occurs. |
| `AC-030` | PASS as relevant. The auxiliary completion does not assert preservation of sharpness or scores. It is used solely to compare local ranks, as proved directly. |
| `AC-031` | Not applicable. No saturated range-bound equality is asserted. All ranks and image dimensions used in the proof have direct kernel justifications. |
| `AC-032` | Not applicable. No uniqueness conclusion about an affine eight-set in a larger support is used. |
| `AC-033` | PASS as relevant. No sharp-template graph claim is made. The rank-four classification explicitly includes disconnected \(K_4\sqcup K_2\). |
| `AC-034` | PASS. No unlabelled graph isomorphism is used to identify frequency orbits. Hyperplane intersections and label avoidance are computed for actual bijective labels. |
| `AC-035` | Not applicable. No first-level coefficients, means, output-cell masses, or contraction principle is used. |
| `AC-036` | Not applicable. No local score catalog or threshold coverage is used. |
| `AC-037` | PASS. Local isolated vertices are retained; component and rank formulas explicitly include them. Section 10 separately checks the deleted leaf as an isolated local vertex in every plane avoiding its label. |
| `AC-038` | PASS for the supplied contract. It gives only the exact graph, labels, law, numerical final outputs, scope, and dependency declaration. It contains none of the proof's rank, clique, bridge, isolation, or completion derivation. The withheld reconstruction brief is not certified by this hostile record. |

## Final version-bound conclusion

The exact candidate proves every implication in its exact contract by a complete analytic argument. All applicable adversarial mathematical checks and the entire stated graph scope passed. No proof defect, unproved internal dependency, quantifier loss, distribution substitution, or incorrect arithmetic was found. The separate leakage, reconstruction, comparison, and any future checklist supplement remain the responsibility of their assigned roles; this audit does not claim their completion or any cross-family independence.
