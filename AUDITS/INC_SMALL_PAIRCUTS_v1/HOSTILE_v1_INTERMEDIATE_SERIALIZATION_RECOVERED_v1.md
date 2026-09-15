# Hostile audit — `INC-SMALL-PAIRCUTS-001`, version 1

Verdict: **PASS** for the exact auxiliary claim contract and exact candidate version identified below. This is an audit verdict, not a mathematical status promotion. Every mathematical claim under review remains **candidate** until the orchestrator completes the required cadence.

This audit was analytic. No mathematical computation, search program, external theorem, web source, child agent, other agent's discussion, reconstruction, brief, author input manifest, or prior verdict was used. Administrative tools read the four authorized files, obtained their hashes, and serialized this record.

## Exact input binding

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `AUDIT_CHECKLIST.md`, revision `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CANDIDATE_PROOF_v1.md`, SHA256 `2874f47a8c3d2ba99d78cda5dd79e201f0bb7bc2d8f0c467530fd8db3a396172`.
- `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `5ca0c3005b69b0e4a93178bb3a43586d924ff1f54641ef6f2f6ee26bf3434f26`.

The actual file hashes matched every hash in the assignment. Promoted dependencies: none. The companion input record is `HOSTILE_INPUT_MANIFEST_v1.md` in this directory.

## Claim and quantifier check

The candidate and contract concern every finite connected simple graph \(G=(B,E)\) with \(15\) edges and \(C=|B|\in\{7,8,9\}\), every bijection \(\ell:E\to\mathbb F_2^4\setminus\{0\}\), and all \(2^C\) independent fair vertex-bit assignments. The event is failure of containment of the resulting cut-label support in every set \(Q_z=\{a:a\cdot z=1\}\), for nonzero \(z\). The candidate proves precisely the contracted lower bounds \(1/2\), \(53/128\), and \(110/256\) for the respective vertex counts. The hypotheses of connectedness, simplicity, and label bijectivity are used explicitly. There is no additional orientation, sharpness, score, degree, or label-genericity hypothesis.

The candidate does not claim to resolve the fixed hat-problem target. Its explicit scope exclusion of token scores and of the full target agrees with the auxiliary contract. Passing this audit therefore provides no audit verdict on the main conjecture.

## Adversarial examination of the argument

### Original probability law and cut identity

For any two vertex sets \(S,T\), the indicator of the boundary of \(S\mathbin\triangle T\) is the sum modulo two of their boundary indicators edge by edge. Connectedness makes an empty boundary equivalent to the set being empty or the full vertex set. Consequently equal cuts arise exactly from complementary vertex sets (or the same vertex set). Thus every distinct edge cut has exactly two original assignments, and there are \(2^{C-1}\) distinct cuts. Label bijectivity preserves distinctness of their supports. If \(U\) counts supports contained in at least one \(Q_z\), then \(p=1-U/2^{C-1}\) has the correct normalization and direction.

Both constant assignments produce the empty cut, and the empty cut is contained in every \(Q_z\). They are included with combined mass \(2/2^C\); the proof never conditions them away. The argument uses the full independent uniform bit law, not merely first or second moments.

### Common-bit hyperplane families and overlap charging

For each nonzero \(z\), its orthogonal kernel has seven nonzero elements. The bijection therefore makes \(G_z\) an actual seven-edge spanning subgraph, with all original vertices retained. A vertex set has no crossing \(G_z\)-edge precisely when it is a union of components of \(G_z\). The only duplicate global cuts among those component unions are complements, by connectedness of the original graph. This proves \(|\mathcal U_z|=2^{c_z-1}\) without an independence assumption across \(z\).

The empty cut and the singleton cuts in \(\mathcal U_z\) correspond respectively to the empty/full set and to isolated vertices. A two-vertex set is a union of components exactly if it consists of two isolated vertices or is itself a component of order two. Hence its count is exactly \(\binom{i_z}{2}+j_z\). Because \(C\ge7\), subsets of sizes zero, one, or two cannot be complementary to one another. Their global cuts are pairwise distinct. Thus subtracting the stated counts from each \(\mathcal U_z\) gives the number of its cuts outside the chosen global families, without double-subtraction or mistaken identification with complements.

For any finite families, their union outside a fixed global family has size at most the sum of the individual outside counts. Charging all global singleton cuts, or all singleton and two-vertex cuts, even if some are not good, can only increase the upper bound. This proves equations \(2\) and \(3\) with the required inequality direction. It also handles repeated witnesses \(z\) correctly: repetitions increase the bound, not the event probability.

### Seven-edge component classification and exceptional hyperplanes

For nontrivial component orders \(r_i+1\), simplicity gives seven edges at most \(\sum_i\binom{r_i+1}{2}\). The latter is at most \(\binom{r+1}{2}\), where \(r=\sum_i r_i\), because the difference is \(\sum_{i<j}r_ir_j\). Thus \(r\ge4\). Since \(r=C-c_z\), every hyperplane subgraph satisfies \(c_z\le C-4\).

The complete list of positive integer partitions of \(4\) is exactly the list in the candidate. The capacities of \((2,2)\), \((2,1,1)\), and \((1,1,1,1)\) are respectively \(6,5,4\), so they cannot supply seven edges. The remaining cases give either one five-vertex component, or a four-vertex component and a two-vertex component. The latter has total capacity seven and therefore must be \(K_4\) together with \(K_2\). Isolated vertices remain included, and no connectivity assertion about a sharp template is involved.

A Type B subgraph has a unique \(K_4\) component. Its six distinct nonzero labels cannot all lie in a vector space of dimension at most two; since they lie in \(H_z\), their span is exactly \(H_z\). Equal kernels of nonzero binary linear functionals imply equal functionals, and the nondegenerate binary dot product implies equal \(z\). Consequently distinct Type B hyperplanes cannot choose the same \(K_4\), proving \(b\le k_4(G)\). This does not require arbitrary four-cliques to occur in a hyperplane.

### Neighbor transfer: attempted failure points and resolution

The graph transfer uses adjacent \(u,v\) and \(W=N\(v\)\setminus(N\(u\)\cup\{u\})\). Every removed edge is \(vw\), and every inserted edge \(uw\) was previously absent. Since \(w\ne u,v\), simplicity and edge count are preserved. The edge \(uv\) is retained. Each removed edge can be replaced by the retained/inserted path through \(u\), which proves connectedness after all transfers in that operation.

Any destroyed four-clique contains \(v\) and at least one \(w\in W\). It cannot contain \(u\), because the original edge \(uw\) is absent. Replacing \(v\) with \(u\) keeps the three other vertices and their mutual edges unchanged. Each of those three vertices is now adjacent to \(u\), so the replacement is a clique. It is newly created because it contains the newly inserted edge \(uw\). For this fixed transfer the replacement is injective: replacing \(u\) by \(v\) recovers the original clique. Thus neither collisions among the images nor compensation with a preexisting clique invalidate the clique-count inequality.

If \(u\) is not universal in a connected graph, a shortest path from it to a nonneighbor has initial vertices \(u,v,w\) with \(uw\) absent; otherwise the path could be shortened. The resulting \(W\) is nonempty. A transfer increases the degree of the fixed \(u\) and removes no edge at \(u\), so finitely many transfers give a universal vertex. Removing it leaves \(m=16-C\) edges. Four-cliques through it correspond exactly to triangles in the remaining graph; other four-cliques are exactly those of that graph. The transfer therefore bounds \(k_4\) as used, without asserting any monotonicity of \(p\) or any preservation of label statistics.

### Small-edge bounds without computational premises

Deleting isolated vertices makes a chosen minimum degree positive. A graph with at most five edges cannot have minimum degree at least three, since that requires at least four vertices and six edges. A graph with at most nine edges cannot have minimum degree at least four, since that requires at least five vertices and ten edges. These facts justify every permitted degree in the induction table.

Removing a degree-\(d\) vertex deletes at most \(\binom d2\) triangles and exactly \(d\) edges. For \(m=3,4,5,6,7,8,9\), the candidate's respective lists of upper bounds are \((0,1)\), \((1,1)\), \((1,2)\), \((2,2,4)\), \((4,3,4)\), \((4,5,5)\), and \((5,5,7)\). Each follows by substitution in the preceding table values, and each is bounded by the displayed \(T_m\). The base \(m\le2\) is immediate because a triangle has three distinct edges. Thus the induction is complete for graphs of arbitrary vertex count, including isolated vertices.

Two distinct four-cliques share at most three vertices and hence at most three edges. Their union therefore has at least nine edges. With exactly nine available edges, two four-cliques must share three vertices and use every edge, giving \(K_5\) minus the edge between the two nonshared vertices, together with isolated vertices. Of the five four-subsets, exactly two avoid containing both endpoints of the missing edge. Thus there are at most two four-cliques at nine edges and at most one at seven or eight edges. Combining this with the triangle bounds gives \(k_4(G)\le9,6,5\), respectively. No numerical experiment or unexplained extremal graph theorem is a premise.

### Exhaustion of local component counts and final arithmetic

For \(C=7\), \(c_z\le3\). Counts \(c_z\le2\) contribute at most \(1\) to equation \(2\). At \(c_z=3\), Type A has two isolated vertices and contributes \(1\), while Type B has one and contributes \(2\). Therefore \(U\le1+7+15+b\le32\), and \(p\ge1-32/64=1/2\).

For \(C=8\), \(c_z\le4\). Counts \(c_z\le3\) contribute at most \(3\), which is at most \(4\). At \(c_z=4\), Type A has three isolated vertices and contributes \(4\), and Type B has two and contributes \(5\). Hence \(U\le1+8+60+b\le75\), giving \(p\ge1-75/128=53/128\).

For \(C=9\), \(c_z\le5\). The remainder \(R_z\) in equation \(3\) is at most \(3\) when \(c_z\le3\). If \(c_z=4\) with no isolated vertex, the four component orders would have to be \(3,2,2,2\); their simple-graph capacities total only six edges. Thus at least one isolated vertex exists, giving \(R_z\le8-1-1=6\). At \(c_z=5\), Type A has \(i_z=4,j_z=0\) and remainder \(16-1-4-6=5\); Type B has \(i_z=3,j_z=1\) and remainder \(16-1-3-3-1=8\). These exhaust all component counts, proving \(R_z\le6+2b_z\). Consequently \(U\le1+9+36+90+10=146\), and \(p\ge1-146/256=110/256\).

No incompatible equality cases are imposed simultaneously. The estimates are upper bounds on each summand, so their possible lack of simultaneous sharpness only weakens them. No claimed source or citation requires checking: none is used.

## Complete checklist disposition at revision `AC-0009`

| ID | Disposition and evidence |
|---|---|
| `AC-001` | Pass, scope controlled. The contract is a universal auxiliary cut-probability bound, neither a partition-score assertion nor a target refutation. |
| `AC-002` | Not applicable to the auxiliary output: no token-score or row maximum is used. The analogous required sample-space coverage is explicit: all \(2^C\) vertex assignments and every \(C\in\{7,8,9\}\). |
| `AC-003` | Pass. Hyperplane cut families use the same original vertex bits; only a union bound is used across them. |
| `AC-004` | Pass. All fifteen nonzero \(z\) occur. Each \(G_z\) retains every original vertex and exactly the edges whose actual labels lie in \(H_z\). No class restriction or bit identification is modified. |
| `AC-005` | Not applicable. Neither sharpness equality nor catalog membership is used or concluded. |
| `AC-006` | Scope exclusion verified. The contracted objects are simple graphs with arbitrary bijective labels; token separation is not asserted from them. |
| `AC-007` | Pass within exact scope. Parallel edges and disconnected original graphs are explicitly excluded by the contract. Arbitrary degrees are allowed. All isolated vertices and all disconnected components of \(G_z\) are retained and counted. |
| `AC-008` | Pass. Removing globally charged cut families and applying a union bound gives upper bounds on \(U\), hence lower bounds on \(p\). The neighbor transfer acts only on the clique statistic. No maximum/expectation exchange occurs. |
| `AC-009` | Not applicable. No global incidence-score inequality or local rank-three score is used. Each \(H_z\) has exactly seven nonzero labels, and the sum uses fifteen hyperplanes as required for this argument. |
| `AC-010` | Pass. There is no symmetry-orbit reduction. The kernel-uniqueness argument concerns the actual binary dot product. The graph transfer is not claimed to preserve labelled probability. |
| `AC-011` | Pass. Every auxiliary inequality used is proved within the candidate. No unresolved global compatibility assertion or reformulation of the hat target is a premise. |
| `AC-012` | Pass. All bounds are exact integers or rationals. The small table is a complete analytic induction over the needed edge counts, and no finite experiment substitutes for quantified graph coverage. |
| `AC-013` | Not applicable. No target refutation is offered. |
| `AC-014` | Not applicable. No equality claim or infinite-game consequence is offered. |
| `AC-015` | Pass. The contract and proof identify no promoted dependencies and retain candidate status. This audit does not promote anything. |
| `AC-016` | Not reviewed by this role. The reconstruction brief is outside the explicit input allowlist and was not read. No verdict on its hints is inferred. |
| `AC-017` | Pass as applicable sample-space check. Zero/full vertex sets give the empty cut and are included as good. No positive statewise maximizing-row incompatibility is asserted, and singleton/two-vertex cuts are explicitly counted. |
| `AC-018` | Not applicable. There is no deficit-plus-incidence-slack assertion. The contracted probability bound has an explicit component/clique counting proof. |
| `AC-019` | Not applicable. No activation weight enumerator or row-code substitution is used. |
| `AC-020` | Not applicable. No polynomial, decoding exponent, or averaging of minima occurs. |
| `AC-021` | Pass, scope controlled. The auxiliary event depends only on the labelled edge cut. The proof makes no assertion that unordered class edges determine sharpness. |
| `AC-022` | Not applicable beyond explicit scope. The contract restricts \(C\) and assumes a connected simple graph; it does not purport to classify all partitions or exclude the thirty-singleton partition. |
| `AC-023` | Pass. Uniformity of original independent vertex bits gives exactly two assignments per cut. Pairwise independence or coefficient covariance is never substituted for this law. |
| `AC-024` | Pass. No class coarsening is used. The only graph mutation has a proved, limited clique-count direction, with no probability monotonicity claim. |
| `AC-025` | Not applicable. No Fourier width or score normalization is used. The only probability normalization is \(2^{C-1}\) distinct cuts, derived directly. |
| `AC-026` | Pass. No pairwise intersection is promoted to common global compatibility. Good cuts are counted in the actual union of witness families. |
| `AC-027` | Not applicable. No circuit packing, transversal, or state-dependent optimization is used. |
| `AC-028` | Not applicable. No local-to-global partition gluing occurs. All subgraphs arise from one given graph and the actual given label bijection. |
| `AC-029` | Not applicable. No endpoint-parity polynomial or polarization argument is used. |
| `AC-030` | Not applicable. There is no component averaging or sharpness claim for resulting leaves. |
| `AC-031` | Pass as a structural warning. The proof does not infer simultaneous saturation from a sum. Type B saturation is local and justified because the two component capacities sum to exactly seven edges. The six labels spanning a three-dimensional kernel are counted explicitly. |
| `AC-032` | Not applicable. The proof does not use uniqueness of an affine eight-set in a cut support. Its only hyperplane uniqueness claim follows from the span of six actual distinct labels. |
| `AC-033` | Not applicable to the sharp catalog. The candidate uses no template graph or catalog exclusion. Its seven-edge component classification explicitly includes disconnected Type B. |
| `AC-034` | Pass. No unlabelled graph isomorphism is asserted to imply linear frequency transport. Each Type B hyperplane is identified using the six actual labels in its complete component. |
| `AC-035` | Not applicable. No first-level coefficient realization, prescribed means, or cell-mass constraint is used. |
| `AC-036` | Not applicable. No local score thresholds or higher-than-five catalog is combined. |
| `AC-037` | Pass in the analogous graph setting. Each \(G_z\) retains all vertices, and its isolated and two-vertex components are counted from its actual component type. The proof never asserts a constant count of surviving local classes. |
| `AC-038` | Contract reviewed; no violation found. It states only the graph, labels, bit law, event, ranges, final bounds, and scope. It contains no component case split, neighbor-transfer mechanism, classifier count, or internal derivation. The unseen brief requires the separate leakage role's verdict. |

## Final version-bound verdict

**PASS.** No mathematical counterexample, hidden hypothesis, quantifier mismatch, reversed inequality, omitted component case, circular premise, or unsupported citation was found in the exact candidate. The argument proves every output of the exact auxiliary claim contract analytically. The reconstruction brief, leakage cadence, independent reconstruction, comparison, and any subsequently appended checklist items are outside this verdict. No mathematical status is advanced by this record.
