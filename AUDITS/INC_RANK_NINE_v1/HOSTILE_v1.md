# Hostile audit — `INC_RANK_NINE_v1`

Verdict: **PASS**.

This verdict is bound only to `CANDIDATES/INC_RANK_NINE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `a5832f054d7fa2c03acda0153f3ab19568296c3b6e9ebd55ec2b5a9345c5dd39`, and its exact `CLAIM_CONTRACT_v1.md`, SHA256 `ded9b44f64a8f4d5f7a4febd9ceffbd0ac584f81a0624aab5c0b1d256df461b9`. Checklist revision: `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`. The exact authorized inputs and access record appear in `HOSTILE_INPUT_MANIFEST_v1.md` in this directory.

Status of this auditor's mathematical findings: **self-audited**. This hostile-audit pass does not itself advance the candidate to verifier-backed or promoted status. No reconstruction, comparison, leakage review, cross-family review, or target assembly is represented by this record.

## Exact claim checked

For every connected loopless multigraph on ten vertices with fifteen edges and at least fourteen distinct unordered endpoint pairs, and every bijection from its edges to \(\mathbb F_2^4\setminus\{0\}\), independent uniform vertex bits induce a cut support contained in no set \(Q_z=\{a:a\cdot z=1\}\), with \(z\ne0\), with probability at least \(99/256\). This is the entire contract; no hypothesis about sharpness, orientations, or local hat scores is added. The graph's possible parallel edges are different labelled edges throughout. The empty cut is counted as contained in every \(Q_z\).

I checked the full nine-section proof. The proof establishes this auxiliary theorem; it does not assert that this contract alone resolves the campaign target.

## Section-by-section hostile checks

### Multiplicity, incidence rank, and global cycles

The excess of edge multiplicity over distinct endpoint pairs is at most one. Thus the graph is simple or has exactly one doubled pair and all other pairs simple. There cannot be two doubled pairs, a triple edge, or a loop. This assertion applies to every induced edge subset as well.

For a component on \(t\) incident vertices, the even-coordinate-sum condition gives incidence rank at most \(t-1\). A spanning tree supplies \(t-1\) independent columns: any nonempty subset of tree edges has a nontrivial tree component, and a leaf of that component has odd incidence. Summing over disjoint vertex supports gives the stated rank formula, including isolated vertices. Rank-nullity therefore gives the cycle-space dimension formula. The intersection identity for two cycle spaces follows from their edge supports and the same incidence equations. Connectedness of the whole graph yields total incidence rank nine and total cycle-space dimension six.

The bridge characterization is valid in a loopless multigraph, including the two-edge cycle of a doubled pair. A nonbridge has an alternate path; a bridge is the sole edge crossing an appropriate vertex cut and cannot occur in an even-degree edge set. A global bridge remains a bridge in any edge subset containing it. Consequently, sequential deletion of distinct global bridges lowers the rank of any containing subgraph by their number, even if isolated vertices appear. No doubled edge is a bridge.

For total incidence rank \(r\), the distinct-edge bound \(m\le\binom{r+1}{2}\) follows by summing the component bounds. The difference between the total bound and that sum is \(\sum_{i<j}r_i r_j\). For positive total rank, equality forces just one nontrivial component, which must be complete. This equality condition is needed later and is valid.

Any three edges have at least two distinct endpoint pairs under the multiplicity restriction. The corresponding two distinct nonzero binary incidence columns are independent, so the three-edge rank is at least two and its cycle space has dimension at most one. A three-edge set has a cycle exactly if it includes both doubled edges or is a simple triangle. In the simple case, no nonempty even-degree subset of size one or two exists; an even three-edge subset must use exactly three vertices of degree two. These facts do not assume connectedness of local subgraphs.

### Hyperplanes and counting the event

There are fifteen distinct nonzero normals and fifteen distinct linear hyperplanes. Each hyperplane has seven nonzero labels. Two different hyperplanes meet in a two-dimensional linear subspace, giving exactly three common edge labels. If three share that subspace, their four-label sets outside it are pairwise disjoint. All statements concern actual labels, with no quotient by unproved label symmetries.

Connectedness makes the kernel of the vertex-to-cut map exactly the two constant assignments. Thus the cut image has dimension nine and each of its \(512\) words occurs with the same probability. Restricting the map to a hyperplane edge set has rank \(r_H\), because its matrix is the transpose of that incidence matrix. Its kernel on ten vertex bits has dimension \(10-r_H\); each cut word still has exactly two preimages. Hence \(\lvert U_H\rvert=2^{9-r_H}\).

Vanishing on the seven zero-set labels is exactly the condition that the cut support be contained in the corresponding \(Q_z\). The good event is therefore precisely the union of these fifteen subspaces. Their common zero word is counted once, and the ordinary union bound on the nonzero words gives
\[
N_{\mathrm{good}}\le 1+\sum_H\bigl(2^{9-r_H}-1\bigr).
\]
This uses no independence between local events. The overlap terms are discarded in the upper-bound direction, as required.

### Local ranks and all local graph classifications

Rank at most two permits at most three distinct pairs and at most one additional parallel edge, so it cannot carry seven edges. Thus every local rank is at least three.

At rank three, seven edges require exactly six distinct pairs and the doubled pair. Equality in the distinct-edge bound forces a \(K_4\), with one edge doubled. Every edge is in a local cycle, so none is a global bridge. If two such hyperplanes existed, both would include the globally unique doubled pair and its endpoints. Their vertex-set intersection has size \(t\in\{2,3,4\}\), and their common labelled-edge count is exactly \(\binom t2+1\), respectively two, four, or seven. It cannot equal the required three. This proves \(n_3\le1\), including all cases of coincident underlying vertex sets.

For a rank-four local graph with seven simple edges, a connected graph has five incident vertices. A disconnected rank split \(3+1\) can reach seven edges only as \(K_4\) together with \(K_2\); the split \(2+2\) permits at most six, and every finer split at most five. The disconnected case has four triangles. In the connected case, positive minimum degree and average degree \(14/5\) force minimum degree one or two. Deleting a degree-one vertex leaves a four-vertex graph with at most four triangles. Deleting a degree-two vertex leaves exactly five simple edges on four vertices, a \(K_4\) minus one edge with two triangles, and the deleted vertex adds at most one triangle. Hence four triangles is a valid common upper bound.

If the local graph includes both doubled edges, its underlying simple graph has six edges and rank four. For a disconnected rank split \(3+1\), the four-vertex component has five edges and at most two triangles; for \(2+2\), there are at most two triangles total. Finer disconnected splits cannot supply six edges. In the connected case there are five vertices and minimum degree one or two. The degree-one deletion leaves five edges on four vertices and at most two triangles. The degree-two deletion leaves four edges on four vertices and at most one triangle; at most one triangle is reintroduced. Two different triangles on four vertices use at least five edges, justifying the four-edge bound.

Each underlying triangle using the doubled pair has two possible labelled realizations, but at most one can be a frequency line: the distinct labels on that pair cannot both give zero sum with the other two fixed labels. Each triangle avoiding it has only one realization. There is at most one frequency line containing both doubled labels, because its third label is their sum. The preceding three-edge cycle characterization accounts for every cyclic line. Thus at most three cyclic lines occur in the doubled case and at most four in all rank-four cases. No labelled realization or disconnected graph type is omitted.

### Rank-four intersections and the small-bridge case

Each rank-four local cycle space has dimension three. Two such spaces intersect in the cycle space of their three common edges and hence in dimension at most one. If their intersection is zero, their six-dimensional sum is the whole global cycle space. Every global cycle is then supported on their eleven-edge union. All four outside edges must be global bridges by the previously proved characterization.

If three rank-four hyperplanes share a frequency line, a vector in one local cycle space and in the sum of the other two must be supported on that common line. Conversely, each cycle on the line belongs to that intersection. The four-label parts outside the line being pairwise disjoint justifies this support calculation even though a vector in a sum is not separately given as two disjoint vectors. Thus that intersection has dimension at most one. The first two local spaces span dimension at least five; adding the third then forces dimension at least seven, contradicting the six-dimensional global cycle space.

With at most three global bridges, any two rank-four hyperplanes must consequently meet in a cyclic frequency line. Fixing one such hyperplane, each other gives a different cyclic line, since repetition would make three hyperplanes share a line. The local four-line bound yields \(n_4\le5\). This also holds when no rank-four hyperplane exists.

### Every bridge count and bridge-label rank

If at least six global bridges existed, deleting six would leave incidence rank three and at least eight distinct pairs. This contradicts the maximum of six distinct pairs at rank three. Hence \(0\le b\le5\). If a rank-four hyperplane contained two bridges, deleting those two would leave five edges of rank two, whereas at most four edges are permitted. Thus a rank-four hyperplane contains at most one global bridge.

For bridge labels spanning dimension \(s\), the dot-product pattern map has rank \(s\); its image is exactly the space satisfying all label relations, and each image word has \(2^{4-s}\) preimages. A hyperplane contains at most one of \(b\) bridges if and only if this word has weight at least \(b-1\). These high-weight words are nonzero, so no counted preimage is the zero normal.

For four bridge labels, distinctness and nonzeroness restrict the rank to three or four. At rank four there are five patterns of weight at least three. At rank three, the unique relation has support size three or four. With support size three, exactly three weight-three patterns qualify, each with two preimages; weight four fails. With support size four, only weight four qualifies, with two preimages. There are therefore at most six qualifying hyperplanes, and reaching six forces bridge-label rank three.

For five bridge labels of rank four, the unique relation has size three, four, or five. An odd-sized relation permits precisely those one-zero patterns whose zero is in its support, so there are three or five qualifying patterns. A size-four relation permits the all-one pattern and the one-zero pattern whose zero is outside its support, so there are two. Each pattern now has one preimage. For rank three, the labels are five of the seven nonzero points of their span. A nonzero functional takes value one on four points, so qualifying means those four points avoid the two omitted points. Its kernel must contain both omitted independent points and therefore must be their two-dimensional span. Exactly one nonzero functional has this kernel, and it has two extensions to the ambient four-space. The zero functional does not qualify. Thus at most five qualifying hyperplanes occur in every five-bridge case.

### Completion when no rank-three hyperplane exists

All ranks then are four or at least five, so the union bound becomes \(226+16n_4\). For \(b\le3\) or \(b=5\), the established bounds give \(n_4\le5\) and hence at most \(306\) good cut words. For \(b=4\), either the same bound applies or \(n_4=6\). In the latter case the bridge-label span has dimension three, so its annihilator gives a nonzero normal whose hyperplane contains all four bridges. Its other three edges have rank at least two. Deleting the four bridges lowers the local rank by four, proving rank at least six. This hyperplane is not one of the six of rank four. Its nonzero contribution is at most seven instead of fifteen, saving eight. The resulting count is
\[
1+6\cdot31+9\cdot15-8=314.
\]
This argument covers every bridge count allowed above.

### Completion with the exceptional rank-three hyperplane

The unique rank-three hyperplane has cycle-space dimension four. Against any rank-four hyperplane, dimension counting inside the six-dimensional global space forces intersection dimension at least one; the three-edge bound forces at most one. Thus the intersection is exactly one-dimensional and the sum is the entire global cycle space. The four outside edges are global bridges. Existence of a rank-four hyperplane therefore requires at least four bridges.

With exactly four bridges, every rank-four hyperplane and the exceptional hyperplane avoid all four. The four distinct nonzero bridge labels have rank at least three, so their consistent all-one equations have at most two normal solutions. The exceptional normal uses one, leaving at most one rank-four hyperplane.

With five bridges, all bridge labels lie in the exceptional affine eight-set. Their span must have dimension four: a nonzero functional on a space of dimension at most three has at most four points where its value is one. Every other linear hyperplane meets this affine eight-set in an affine plane of four points. A rank-four hyperplane contains at most one bridge, so its intersection contains all three nonbridge points of the eight-set. Over \(\mathbb F_2\), three distinct affine points determine a unique affine plane: translating one to zero leaves two distinct nonzero and therefore independent difference vectors. There is at most one ambient linear hyperplane with that intersection. Indeed, two binary linear functions with the same zero set on the eight-set agree there, and that affine eight-set spans the full four-space. Thus again \(n_4\le1\). When fewer than four bridges exist, there is no rank-four hyperplane.

The resulting union bound is
\[
1+63+31+13\cdot15=290.
\]
If no rank-four hyperplane exists, replacing the displayed contribution of thirty-one by fifteen only lowers this bound. Thus the exceptional case is fully covered.

### Final arithmetic, quantifiers, dependencies, and circularity

The two possibilities \(n_3=0\) and \(n_3=1\) exhaust all local-rank cases. The larger good-cut bound is \(314\). Uniformity on \(512\) cut words then gives bad-cut probability at least
\[
\frac{512-314}{512}=\frac{198}{512}=\frac{99}{256}.
\]
The proof never selects or restricts the label bijection beyond its stipulated bijectivity. It quantifies over arbitrary allowed vertex degrees, both multiplicity patterns, all possible local disconnectedness, and every vertex-bit assignment through uniform cut-space counting. Isolated local vertices are retained in the rank computations; global isolated vertices are excluded by the contract's connectedness hypothesis.

The candidate's reference to a source candidate identifies provenance only. I did not open it, and no statement from it is used as a premise. Every required graph, linear-algebra, affine-space, and counting assertion is proved in the submitted candidate or checked above from its explicit elementary argument. There are no promoted dependencies, external theorem citations requiring verification, computational certificates, finite enumerations, sharpness classifications, or appeals to the campaign target. In particular, no remaining compatibility lemma or reformulation of the target is assumed.

## Explicit checklist disposition

| ID | Disposition and evidence |
|---|---|
| `AC-001` | Applicable to scope: the contract is explicitly an auxiliary cut-support probability theorem, neither a partition optimum nor a refutation of the campaign target. No overclaim occurs. |
| `AC-002` | The row-score and thirty-token conventions are inapplicable to this graph-only contract. All ten vertices, all fifteen labelled edges, and all vertex assignments required here are included. |
| `AC-003` | Pass: every local event is defined from the same global cut word and vertex bits; the proof uses a union bound and does not assume restriction independence. |
| `AC-004` | Pass for applicable content: all fifteen distinct frequency hyperplanes are included. Local graphs retain actual global vertices and edge identities; no splitting or merging occurs. |
| `AC-005` | Inapplicable: no sharp catalogue or numerical sharpness criterion appears as a premise or conclusion. |
| `AC-006` | Pass for contract scope: looplessness is required and used. No further endpoint identifications across distinct labels are excluded beyond the explicit distinct-pair hypothesis. Hat-token orientations are not part of this contract. |
| `AC-007` | Pass: both permitted parallel-edge patterns are checked; local disconnectedness, isolated local vertices, arbitrary high degrees, and bridge attachments are covered. Global disconnectedness and global isolated vertices are explicitly outside the connected-graph contract. |
| `AC-008` | Pass: the sole relaxation is an upper bound on the union of good cuts, which yields the desired lower bound on its complement. No maxima or expectations are exchanged. |
| `AC-009` | Inapplicable: the local-score incidence average and its gap are never used. The seven labels per frequency hyperplane are verified directly. |
| `AC-010` | Pass: no orbit reduction or label symmetry quotient is used; all bijections are covered by linear-subspace identities. The affine translation used to count independent differences changes no graph object or score. |
| `AC-011` | Pass: the complete combinatorial bound is proved directly; no target-equivalent compatibility assertion is assumed. |
| `AC-012` | Pass: the proof is symbolic and universally covers the contract; integer counts and the rational conversion are exact. |
| `AC-013` | Inapplicable: this is a proof of an auxiliary inequality, not a target refutation. |
| `AC-014` | Inapplicable: no equality for the hat optimum or infinite-game bound is claimed. |
| `AC-015` | Pass: the exact proof and contract versions are pinned; promoted dependencies are empty. This audit does not advance status by itself. |
| `AC-016` | Outside hostile-audit authorization: no reconstruction brief was supplied or inspected. Leakage and brief compliance require their own record and are not asserted passed here. |
| `AC-017` | Applicable zero-state issue passes: the zero cut is good and is counted exactly once in the union bound. The contract makes no statewise maximizing-row incompatibility claim; all other states are included without activity exclusions. |
| `AC-018` | Inapplicable: no deficit-plus-slack identity substitutes for a quantitative mechanism. The actual cut count is explicitly bounded. |
| `AC-019` | Pass for applicable label-placement risk: every local edge set is selected by the actual frequency labels. No weight enumerator discards coordinate placement. |
| `AC-020` | Inapplicable: no generating polynomial, exponent extraction, or decoding averaging is used. |
| `AC-021` | Inapplicable to sharpness: no sharpness inference is drawn from unordered edges. The contract itself is orientation-free. |
| `AC-022` | Inapplicable outside the explicit ten-vertex, near-simple graph contract. The candidate makes no universal forbidden-pattern claim for all hat partitions. Within its contract, both multiplicity cases are covered. |
| `AC-023` | Pass: full independent fair vertex bits are used to derive uniformity on the nine-dimensional cut space. Covariance or pairwise independence is not substituted. |
| `AC-024` | Inapplicable: no class coarsening or merge is performed. |
| `AC-025` | Inapplicable: no Fourier-width or hat-score normalization is used. The only probability normalization is the explicitly derived cut-space count. |
| `AC-026` | Pass for applicable multiple-intersection risk: the proof does not infer a global common witness from pairwise compatibility. The triple cycle-space intersection is separately proved by support and dimension. |
| `AC-027` | Inapplicable: no fractional packing, circuit transversal, or state-dependent optimization is used. |
| `AC-028` | Inapplicable: no partition gluing or inferred token transitivity occurs. |
| `AC-029` | Inapplicable: no quadratic endpoint-parity function or polarization argument occurs. Every bit map used is explicitly linear. |
| `AC-030` | Inapplicable: no component averaging or sharpness-changing reduction is used. Local components are only counted by incidence rank. |
| `AC-031` | Pass for applicable rank/image concern: the rank of the restricted vertex map and the two preimages per cut word are justified. There is no saturated score-range equality or endpoint orientation assertion. |
| `AC-032` | The named support-cardinality claim is not used. The related affine-set uniqueness argument in the five-bridge case is checked directly using the unique plane through three distinct binary affine points and the full span of the exceptional eight-set. |
| `AC-033` | Inapplicable: no sharp template graph or catalogue-connectedness assertion is used. Local disconnected graph alternatives are explicitly classified independently. |
| `AC-034` | Pass: no two labelled graph orbits are identified from an unlabelled isomorphism. Frequency-line membership retains the actual labels and its zero-sum test. |
| `AC-035` | Inapplicable: no coefficient feasibility, cell masses, output means, or contraction argument appears. |
| `AC-036` | Inapplicable: no local score threshold catalogue is used or combined. |
| `AC-037` | Pass for applicable local-disappearance concern: vertices becoming isolated are explicitly retained, and local rank is calculated from actual nontrivial component sizes. No constant surviving-class count is asserted. |
| `AC-038` | The contract contains only the graph hypotheses, probability event, quantifiers, dependency declaration, and final required proof. It does not state internal rank cases or bridge counts. No brief was authorized or inspected; the separate leakage check remains necessary. |

## Disposition

**PASS** for the entire exact candidate version and exact claim contract named above. No mathematical objection, unproved case, quantifier mismatch, incorrect inequality direction, arithmetic error, circular dependency, or required proof repair was found. This verdict is limited to this hostile audit and checklist revision; the remaining verification cadence must be completed before status promotion.
