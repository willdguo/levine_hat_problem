# Hostile audit — `INC-SIMPLE-SMALL-CUTS-001`, version 1

**Exact version-bound verdict: PASS.** This is a mathematical hostile-audit verdict only. The audited candidate and its assertions retain status **candidate**; this record does not perform leakage review, reconstruction, comparison, promotion, or an outside-family audit.

The candidate is `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CANDIDATE_PROOF_v1.md`, SHA256 `ed727f4f42e71aaa2a67bf7178db3e456b18d7431ece510bddbf36f2fa26cc87`. Its contract is `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503`. The checklist read was `AUDIT_CHECKLIST.md`, revision `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.

## Scope and method

Only the four files listed in `HOSTILE_INPUT_MANIFEST_v1.md` and the audit assignment were read. No referenced provenance file, source, route, reconstruction brief, other candidate, audit, or evidence file was read. No children, web searches, or mathematical executions were used. All checks below are analytic.

The exact claim concerns connected simple graphs with fifteen edges and respectively seven, eight, or nine vertices, with an arbitrary bijective labelling by the nonzero vectors of \(\mathbb F_2^4\). It does not assert the full hat-problem target. The three probability bounds and the original vertex-bit probability space match the contract exactly. No promoted dependency is claimed or needed.

## Detailed mathematical checks

### Original bit law and zero cut

The map from vertex bits to edge differences has kernel consisting exactly of the two constant assignments: connectedness gives equality along paths. Hence its image has \(2^{n-1}\) distinct elements and every element has exactly two preimages among the \(2^n\) original assignments. Uniformity on cut-space elements, and therefore equation (1), follow without any replacement of the original law. The argument uses the connectedness hypothesis explicitly. The two constant assignments produce the single zero cut, whose support is contained in every \(Q_z\); this cut is included in \(N\) once.

### Complete four-vertex subgraph bound

The table in equation (2) passes its induction conditions. It is nondecreasing. For superadditivity, if either input is below three its table value is zero, and monotonicity suffices. With both inputs at least three and sum at most nine, the listed unordered pairs are complete. Their left sides \(2,2,3,6,2,3\) do not exceed the corresponding right sides \(5,5,6,9,6,9\). Iteration is legitimate because all partial sums remain at most nine.

For a cut vertex, the induced pieces are connected proper subgraphs, their edges partition the original edges, and their vertex counts minus one sum to the original vertex count minus one. Thus their cycle ranks add exactly. A clique cannot use vertices from two components of the deletion, because such vertices are nonadjacent, so its count adds as claimed. The induction is therefore valid at cut vertices, including graphs with bridges or pendant trees.

For a connected graph on at least three vertices with no cut vertex, a leaf is impossible, so minimum degree is at least two. Minimum degree at least five forces at least six vertices and cycle rank at least ten, outside the domain. For minimum degrees two, three, and four, deleting a chosen minimum-degree vertex leaves a connected proper subgraph and decreases cycle rank by exactly \(d-1\). The number of lost four-vertex cliques is at most \(\binom d3\), without requiring that every neighbor triple be a clique.

The degree-three case can occur only at cycle rank at least three, and the seven displayed values \(1,1,2,2,3,6,6\) have the correct arguments and all satisfy the table bound. The degree-four case can occur only at cycle rank at least six, and its four values \(5,5,6,9\) agree with the relevant table entries. Degree two uses monotonicity at a nonnegative argument. The initial one- and two-vertex cases and this induction also cover the three-vertex case. Consequently equation (2) establishes the required bounds \(9,6,5\) at cycle ranks \(9,8,7\), respectively. This is a finite-domain analytic induction, not a claim based on graph enumeration.

### Hyperplane ranks and isolated incidences

Every nonzero normal gives seven nonzero orthogonal labels. Distinct normals give distinct hyperplanes because the standard binary dot product is nondegenerate and the only nonzero scalar is one. Bijectivity of the labelling makes each spanning graph \(G_z\) a simple graph with exactly seven edges, retaining all \(n\) vertices.

For a simple component of rank \(r_i\), its vertex count is \(r_i+1\), so its edge count is at most \(\binom{r_i+1}{2}\). The merger identity has difference \(ab\), with the claimed nonnegative sign. Thus total rank at most three allows at most six edges, proving \(r_z\ge4\). Isolated vertices contribute rank zero and are harmless in this argument.

The five listed partitions of rank four exhaust all positive component ranks. The maximum edge counts for the last three partitions are six, five, and four. In partition \(3+1\), attaining seven edges forces both components to be complete. In partition \(4\), there is precisely one nontrivial component on five vertices. Thus the two stated rank-four forms and the respective isolated counts \(n-5\) and \(n-6\) are complete.

Each second-form hyperplane subgraph determines an actual four-vertex clique of \(G\). The six distinct labels of that clique cannot span dimension at most two, and they lie in a three-dimensional hyperplane. Their span is therefore precisely that hyperplane, which uniquely determines its nonzero normal. This proves injectivity and \(t\le k_4(G)\); no claim about unlabelled frequency orbits is needed.

At a vertex of degree one, the isolation equation has eight solutions. At degree two, its distinct nonzero labels are independent, giving four solutions. In both cases zero fails the prescribed equations and is not accidentally included. At degree at least three, a consistent system cannot have rank at most two: in rank two, three distinct nonzero labels would be all the nonzero vectors of their span and sum to zero, whereas the prescribed three values sum to one. Thus consistency forces rank at least three and at most two solutions. Inconsistency contributes zero. The graph has no degree-zero vertex. This proves equation (6) for every allowed degree pattern, including high degrees.

Counting incidences only in the rank-four subgraphs gives \((n-5)(m-t)+(n-6)t=(n-5)m-t\). Every omitted incidence is nonnegative. The division in equation (7) is by \(n-5\), positive in each contracted case. No disappearing local vertex is omitted.

### Covered-cut multiplicities and collision checks

A support is contained in \(Q_z\) exactly when its edge differences vanish on \(G_z\). There are \(2^{c_z}\) assignments constant on the components of \(G_z\), including independent values at isolated vertices. Division by the same original two-element kernel is valid and yields equation (8). When \(G_z\) is connected this gives one cut, namely zero; when its rank is four it gives \(2^{n-5}\). All other ranks are at least five and therefore contribute at most \(2^{n-6}\).

Every one-edge cut is in exactly eight covering sets, and every two-edge cut is in exactly four, for the same independent-equation counts used above. Summing \(|K_z|-1\) removes fifteen copies of zero. Every nonzero covered cut then has at least one copy, while supports of sizes one and two have respectively seven and three extra copies. Subtracting those extra copies and ignoring all other extras gives an upper bound on \(N\), with the stated inequality direction. This proves equation (9) without independence of covering events.

Distinct leaves cannot be adjacent in the connected graph of at least seven vertices, and their incident edges are distinct. They therefore give \(u\) different one-edge cuts and \(\binom u2\) different two-edge cuts. Distinct degree-two vertices cannot have identical incident edge sets in a simple graph: each of the two supposed common edges would have to join the same two vertices. Finally, if a degree-two vertex supplied the same pair of edges as two leaves, those three vertices would be a component of the graph. This contradicts connectedness and the vertex count. Consequently the two collections of two-edge cuts are disjoint. Cuts having different support sizes also cannot collide. This establishes equation (10), including the cases \(u=0\), \(u=1\), or \(v=0\). Additional bridge cuts or two-edge cuts only strengthen the lower bounds used.

### All three evaluations

For \(n=7\), equation (9) has constant term \(16\) and coefficient \(2\) on \(m\). Substituting equation (7) with \(t\le9\) gives exactly \(39-u-v-3\binom u2\le39\).

For \(n=8\), the constant term and coefficient are \(46\) and \(4\). Substituting \(t\le6\) gives exactly \(226/3+u-v/3-3\binom u2\). On all nonnegative integers, \(u-3\binom u2\le1\): the initial values and the difference \(1-3u\) prove this without restricting the possible degree sequences. Hence \(N\le229/3\), and integer-valuedness gives \(N\le76\).

For \(n=9\), the constant term and coefficient are \(106\) and \(8\). If a four-vertex clique is present, its four vertices all have degree at least three, so \(u+v\le5\). Substitution of \(t\le5\) gives \(152+5u+v-3\binom u2\le157+4u-3\binom u2\). The integer expression \(4u-3\binom u2\) has values \(0,4,5\) at \(u=0,1,2\) and strictly decreases thereafter; its bound by five proves \(N\le162\). If no such clique is present, then \(t=0\) and \(u+v\le9\), giving \(N\le151+4u-3\binom u2\le156\). The dichotomy is exhaustive, and either case gives the required bound of \(162\).

Finally, \(1-39/64=25/64\), \(1-76/128=13/32\), and \(1-162/256=47/128\). These are precisely the three contracted probability bounds. Every labelling argument used only its stated bijectivity and the elementary structure of \(\mathbb F_2^4\), so the universal quantifier over labels is preserved.

## Checklist disposition — all items through `AC-0009`

| Item | Disposition and evidence |
| --- | --- |
| `AC-001` | Passed for scope. The contract and proof explicitly state an auxiliary graph theorem and make no partition-optimum or full-target claim. |
| `AC-002` | Not a token-score calculation. The contracted four-dimensional frequency space and all original \(2^n\) bit assignments are preserved; there is no deletion of the zero cut. No claim is made about unrestricted class counts. |
| `AC-003` | Passed. Every \(K_z\) is a subset of the same cut space induced by the original vertex bits. The union count assumes no event independence. |
| `AC-004` | Passed in the graph setting. All fifteen normals occur. Every \(G_z\) is spanning, with isolated vertices retained, and no vertex is split or merged. |
| `AC-005` | Not invoked. There is no sharpness-catalog membership or score-equality premise. |
| `AC-006` | Not an additional token hypothesis here. Simplicity and a bijection of fifteen edges are explicit graph hypotheses; the proof does not assert they cover every target partition. |
| `AC-007` | Passed at the exact scope. Parallel edges and disconnected global graphs are expressly excluded by the contract. Leaves, high degrees, and disconnected or locally isolated hyperplane subgraphs are handled explicitly. |
| `AC-008` | Passed. Equations (7), (9), and (10) are used in the correct directions; positive coefficients multiply upper bounds on \(m,t\), and negative coefficients multiply lower bounds on small-cut counts. |
| `AC-009` | No local-score incidence bound is used. The seven hyperplane labels and fifteen hyperplanes are counted correctly; the unrelated score deficit is not claimed to be removed. |
| `AC-010` | No orbit reduction or coordinate symmetry is used. The hyperplane and linear-system counts follow directly from the fixed dot product. |
| `AC-011` | Passed. The proof derives its cut counts, clique bound, and overlap deductions internally. It invokes no unproved compatibility assertion or equivalent version of the hat-problem target. |
| `AC-012` | Passed. All numerical comparisons are exact rational or integer inequalities. The graph induction and case coverage are complete; there is no finite-experiment premise. |
| `AC-013` | Not invoked. This is no refutation of a partition statement. |
| `AC-014` | Not invoked. No optimum equality or game-value conclusion is asserted. |
| `AC-015` | Passed. The proof declares no promoted dependencies and is self-contained. This audit preserves the candidate label. |
| `AC-016` | Role boundary recorded. No reconstruction brief was authorized or read. This proof-aware hostile audit cannot certify that separate brief's leakage requirements and does not purport to replace leakage review. |
| `AC-017` | Passed for relevant empty and small supports. The zero cut is covered and counted once; every one- and two-edge cut is covered with its exact multiplicity. No positive statewise score-loss claim is used. |
| `AC-018` | Not invoked. The candidate proves explicit covering probabilities, with actual counting mechanisms, and makes no deficit-plus-slack implication to the target. |
| `AC-019` | Not invoked. No weight-enumerator substitution or loss of coordinate placement is used; label-dependent hyperplanes are retained. |
| `AC-020` | Not invoked. There are no generating polynomials or extracted exponents. |
| `AC-021` | Not invoked. Sharpness and token endpoint orientation are absent from the contracted graph event, which depends only on edge labels. |
| `AC-022` | Scope respected. Neither dense multigraph partitions nor the thirty-singleton partition is claimed to fall within this simple connected seven-to-nine-vertex graph theorem. |
| `AC-023` | Passed. The full independent vertex-bit law is used to derive uniform cut probabilities; it is not replaced by pairwise information or covariance. |
| `AC-024` | Not invoked. No class merge or coarsening is performed. |
| `AC-025` | Not invoked. No Fourier-width or token-score normalization is present. |
| `AC-026` | Passed. No pairwise-to-global compatibility inference is made. The union multiplicity identity counts the actual global cut objects. |
| `AC-027` | Not invoked. There is no circuit packing, static-weight optimization, or state-dependent transversal. |
| `AC-028` | Not invoked. No locally specified partitions are glued; the single global graph is fixed throughout. |
| `AC-029` | Not invoked. The only bit map used is the explicitly linear edge-difference map; no quadratic endpoint condition is replaced by basis checks. |
| `AC-030` | Not invoked. Components are counted in subgraphs for a fixed graph and fixed law; there is no component averaging or sharpness claim. |
| `AC-031` | Passed for rank/image counts. Kernel and component counts are explicit. No equality in a sum of range bounds or endpoint-orientation saturation is asserted. |
| `AC-032` | Not invoked. There is no uniqueness claim about affine eight-sets inside cut supports. |
| `AC-033` | Not invoked. No sharp-template connectivity claim is made. The disconnected rank-four form consisting of a clique and separate edge is expressly included. |
| `AC-034` | Passed. No unlabelled graph isomorphism is used to transport labels. The sole uniqueness inference uses the span of the six actual distinct clique-edge labels. |
| `AC-035` | Not invoked. No coefficient-feasibility, prescribed-mean, or common-output realization step occurs. |
| `AC-036` | Not invoked. No local score thresholds or catalogues are combined. |
| `AC-037` | Passed for the relevant disappearance issue. Each \(G_z\) is spanning and its actual isolated vertices and components are counted. The two rank-four forms have different isolated counts, both used correctly. |
| `AC-038` | The read contract specifies exact objects, hypotheses, final probabilities, and no dependencies; it does not encode the proof's internal decomposition or counts. The separate reconstruction brief was not read, so its acceptance remains the leakage checker's responsibility. |

## Findings and required continuation

No mathematical failure, missed contracted case, incorrect count, changed quantifier, or circular dependency was found. The exact candidate version supplies a complete proof of the exact auxiliary contract. The remaining campaign verification steps must still be completed before any status advance. This audit supplies no claim that the full fixed hat-problem statement is resolved.
