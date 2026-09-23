# Hostile audit — `INC_SIMPLE_SMALL_STARS_v1`, `HOSTILE_v1`

Exact verdict: **PASS — no mathematical failure found in the exact candidate version under the exact contract.**

The audited mathematical claim remains **candidate**. This hostile record alone does not establish `verifier-backed`, `promoted`, or `independently audited` status. No outside-family audit was performed. The verdict concerns the auxiliary graph theorem only and does not resolve the fixed hat-problem statement.

## Immutable identity and scope

- Candidate: `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CANDIDATE_PROOF_v1.md`, SHA256 `7be9b2eac16792999c682cd65e77a18b68a44e01fa4f0cb7696887f3e487b0da`.
- Contract: `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CLAIM_CONTRACT_v1.md`, `INC-SIMPLE-SMALL-STARS-001`, version 1, SHA256 `a1220f614d7e11146e983256f13ce53e42d00f388a3e3501e3c9ffb0a6ce4f04`.
- Fixed statement: `STATEMENT.md`, `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Checklist: `AUDIT_CHECKLIST.md`, through `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- Promoted dependencies: none.
- Complete input record: `HOSTILE_INPUT_MANIFEST_v1.md` in this audit directory.

All four hashes matched the authorized values on initial reading. I read no source references, reconstruction brief, previous audit, search transcript, registry, other mathematical file, or other agent content. The review was analytic. No numerical experiment, exhaustive search, external citation, or web lookup was used.

The exact quantified object is any connected simple graph \(G\) with fifteen edges, \(C\in\{7,8,9\}\) vertices, and any bijection from its edges to \(\mathbb F_2^4\setminus\{0\}\). The random variables are mutually independent uniform vertex bits. The required event excludes the empty cut, because its support is contained in every \(Q_z\). All three required bounds are proved for that same object and probability law. No endpoint orientation, token partition, score hypothesis, sharpness condition, or extra label constraint is introduced.

## Analytic attempt to break the argument

### Cut law and hyperplane incidence

The map from vertex subsets to edge cuts has kernel consisting precisely of \(\varnothing\) and \(B\): connectedness makes every other vertex subset have a nonempty boundary. Thus each edge cut has precisely two bit-assignment preimages, and all \(2^{C-1}\) cuts are equiprobable. This checks both the denominator and the treatment of complementary assignments. If \(U\) is the number of good cuts, including the empty cut, then \(p=1-U/2^{C-1}\) is exact.

For any nonzero \(z\), the bijective label map puts exactly seven edges in \(G_z\). A cut has its labels in \(Q_z\) if and only if its bits agree across each edge of \(G_z\), equivalently if and only if they are constant on every component of that spanning graph. This equivalence retains every original vertex, including vertices isolated in \(G_z\). Its \(2^{c_z}\) assignments give exactly \(2^{c_z-1}\) cuts; exactly one is the empty cut. No independence between different hyperplanes is invoked.

For a simple graph with component ranks \(s_j\), the edge count is at most \(\sum_j\binom{s_j+1}{2}\le\binom{1+\sum_j s_j}{2}\). At total rank at most three this is at most six. Therefore every seven-edge \(G_z\) has rank at least four. The incidence bounds are consequently
\[
S_0\le15+2a\quad(C=7),\qquad S_0\le45+4a\quad(C=8),\qquad S_0\le105+8a\quad(C=9).
\]
For each bound, all ranks above four are bounded by the rank-five term in the correct direction. Even a connected \(G_z\), whose only qualifying cut is empty, has a nonnegative incidence count and satisfies this bound.

### Repeated stars and the rank-four exception

Connectedness and \(C>2\) make singleton cuts nonempty and pairwise distinct. A singleton cut occurs in precisely those hyperplanes in which its vertex is isolated. Subtracting \(m_v-1\) only for vertices with \(m_v>0\) therefore subtracts actual excess incidences of different good cuts, never first incidences and never the same excess twice. With \(I=\sum_v m_v\) and \(N=\#\{v:m_v>0\}\), this proves
\[
U\le1+S_0-I+N.
\]
This argument remains valid when no singleton cut is good, when many leaf stars repeat, and when further non-singleton cuts have arbitrarily overlapping incidence lists. The latter repetitions are simply left unsubtracted.

A rank-four simple graph with seven edges has either a connected nontrivial component on five vertices, or a complete four-vertex component and a disjoint edge. This follows by exhausting partitions of total component rank four. In particular, component-rank partitions with all parts at most two have at most six edges; a part of rank three leaves exactly one unit of rank and forces six edges in the rank-three component. Thus the number of isolated vertices is exactly \(C-5\) in the first case and exactly \(C-6\) in the second.

The six distinct labels of any complete four-vertex subgraph span a space of dimension at least three. Therefore they can all belong to \(H_z\) for at most one nonzero \(z\). This is a labelled argument, requiring no unlabelled-graph identification and no assumption that arbitrary labels have rank exactly three. If they span dimension four, they occur in no such hyperplane. Hence at most \(K\) rank-four hyperplanes can have the second component type, giving
\[
(C-5)a\le I+K.
\]
Substituting this inequality into the incidence bound gives exactly
\[
U\le16+N+K\quad(C=7),\qquad
U\le46+N+\frac{I+4K}{3}\quad(C=8),\qquad
U\le106+N+I+2K\quad(C=9).
\]
The positive coefficients of \(a\) make the substitution direction valid in all three cases.

### Complete four-vertex subgraph bound

The deletion proof does not assume a particular deletion order. A vertex of degree at most two belongs to no complete four-vertex subgraph. A degree-three vertex belongs to exactly one such subgraph precisely when its three neighbors form a triangle. In that case every remaining vertex of its former component is connected to a former neighbor, and the triangle joins all those neighbors. Thus that deletion cannot split the component and lowers cycle rank by exactly two.

For another positive-degree deletion of degree \(d\), every resulting component contains a former neighbor, so their number \(q\) satisfies \(q\le d\). The cycle-rank drop is \(d-q\ge0\); deleting an isolated vertex changes cycle rank by zero. Consequently, if \(t\) cliques disappear and \(F\) remains, then
\[
K=K(F)+t,\qquad 2t\le16-C-\kappa(F).
\]
This accounts for articulation vertices, bridges, and disconnected intermediate graphs. A lost clique cannot be charged twice because it is destroyed at its first deleted vertex.

If the terminal graph is nonempty, minimum degree four gives at least five vertices per component. Since \(C\le9\), there can be only one component. Also \(2|V(F)|\le|E(F)|\le15\), so the only terminal orders are five, six, and seven. Because the terminal graph is induced and connected, contraction inside the original connected graph proves
\[
m_0\le15-(C-n_0).
\]
The proof correctly allows parallel edges after contraction and needs only the elementary lower bound on the number of edges in a connected multigraph.

At order five the core is complete, has five complete four-vertex subgraphs, and has cycle rank six. The inequality for \(t\) gives total bounds \(6,6,5\) at \(C=7,8,9\).

At order six, minimum degree four makes the missing edges a matching. The permitted edge counts are \(12,13,14\), with complete four-vertex subgraph counts \(0,4,9\), respectively. These counts can be checked directly by choosing at most one endpoint from each missing pair. Combining the contraction bound and cycle-rank budget gives total clique bounds as follows:

| Vertex count | Allowed core edge counts | Bounds for the respective total clique counts |
|---|---|---|
| \(C=7\) | \(12,13,14\) | \(1,4,9\) |
| \(C=8\) | \(12,13\) | \(0,4\) |
| \(C=9\) | \(12\) | \(0\) |

At order seven, the allowed cases are \(C=7\) with \(m_0\in\{14,15\}\), or \(C=8\) with \(m_0=14\); there is no case for \(C=9\). The proof harmlessly includes \(C=7,m_0=14\), although retaining all original vertices would in fact retain all fifteen edges. When \(m_0=14\), the complement is a seven-cycle or a triangle plus a four-cycle, each with independence number three and hence no independent four-set. When \(m_0=15\), the complement has maximum degree two and exactly one path component, with isolated vertices counted as paths. The listed decompositions exhaust all ways to use seven vertices:
\[
P_7,\quad P_4\sqcup C_3,\quad P_3\sqcup C_4,\quad P_2\sqcup C_5,\quad P_1\sqcup C_6,\quad P_1\sqcup C_3\sqcup C_3.
\]
Their independent four-set counts are \(1,0,2,0,2,0\). In particular, the only size-four independent set of \(P_7\) occupies alternate positions; the positive product cases use the unique maximum independent set of \(P_3\) or the isolated vertex, together with one of two alternating choices in the even cycle. All these order-seven cases have \(t=0\) by the cycle-rank budget. If the terminal graph is empty, the budget instead gives \(K\le4,4,3\). These possibilities exhaust the deletion outcome and establish
\[
K\le9\quad(C=7),\qquad K\le6\quad(C=8),\qquad K\le5\quad(C=9).
\]

### Isolated-vertex incidence bound

Every vertex has positive degree. For a vertex of degree \(d\), the simultaneous equations \(\ell(e)\cdot z=1\) either have no solution or have exactly \(2^{4-r}\) solutions, where \(r\) is the rank of the distinct incident labels. The zero vector is not a solution. If the equations are consistent, all \(d\) labels lie in the one-fiber of a nonzero functional on their span, so \(d\le2^{r-1}\). This proves the stated bounds \(8,4,2,1\) for degrees \(1\), \(2\), \(3\) through \(4\), and \(5\) through \(8\), respectively. No independence approximation for these incidences appears.

For \(C=8\), each degree-specific bound is at most \(9-d\) for every integer \(1\le d\le7\). Summing and using total degree thirty gives \(I\le42\).

For \(C=9\), four selected leaves would cover at most four edges, leaving at most ten edges among the other five vertices; therefore at most three leaves exist. Eight vertices of degree at most two together with the remaining vertex could have total degree at most twenty-four, so the number \(L\) of vertices of degree one or two is at most seven. Counting edges among the other \(9-L\) vertices and then adding the low-degree degree sum yields
\[
15\le\binom{9-L}{2}+2L-a_1.
\]
Double counting any edge joining two low-degree vertices only increases the right side and preserves its use as an upper bound. At \(L=5,6,7\), the right sides are \(16-a_1,15-a_1,15-a_1\). They justify every row in the candidate's table of allowed \(a_1,a_2\). For all but \(a_1=3,a_2=1\), the bound
\[
I\le18+6a_1+2a_2
\]
is at most thirty-six. In the remaining case the other five vertices have total degree twenty-five, and at least one has degree at least five. Its contribution is at most one instead of two, lowering the preliminary bound thirty-eight to thirty-seven. Thus \(I\le37\) is valid without assuming that every numerically allowed degree list is graphical.

### Contract conclusions and arithmetic

Combining these universal bounds with \(N\le C\) gives
\[
U\le32\quad(C=7),\qquad U\le76\quad(C=8),\qquad U\le162\quad(C=9).
\]
Therefore
\[
p\ge1-\frac{32}{64}=\frac12,\qquad
p\ge1-\frac{76}{128}=\frac{13}{32},\qquad
p\ge1-\frac{162}{256}=\frac{47}{128},
\]
respectively. Each denominator counts the uniformly distributed distinct cuts, not an independent-hyperplane surrogate. Equivalently the corresponding counts of original vertex assignments are doubled, which leaves the probabilities unchanged. These are exactly the three required outputs in the contract. All bounds are weak inequalities, so equality and degenerate incidence patterns are covered.

## Explicit checklist disposition

| Item | Disposition and evidence |
|---|---|
| `AC-001` | Pass for scope. The proof establishes only the contracted auxiliary graph bounds, and explicitly makes no assertion about the optimum or a target refutation. |
| `AC-002` | Not used as a score argument. The full token set and sixteen scoring rows are outside this contract. Within the contract, all fifteen frequency labels, every allowed \(C\), and all \(2^C\) vertex assignments are included. |
| `AC-003` | Pass. The same vertex bits define every hyperplane event. Incidence counting and overlap subtraction require no independence between those events. |
| `AC-004` | Pass for the graph restriction actually used. All fifteen nonzero \(z\) occur. Each \(G_z\) retains all vertices, and restrictions only select labelled edges. No inherited bit is split or merged. |
| `AC-005` | Irrelevant to the contracted claim. No sharpness equality, template membership, or catalog transport is used. |
| `AC-006` | Irrelevant as a token condition. The auxiliary contract assumes a simple graph and arbitrary bijective frequency labels; it does not infer this scope from arbitrary separated token partitions. |
| `AC-007` | Pass within hypotheses. Parallel edges and disconnected original graphs are expressly excluded by the contract, not silently omitted. Bridges and positive degrees one through \(C-1\) are covered. Restricted and intermediate graphs may be disconnected and may contain isolated vertices, and their component counts include those vertices. |
| `AC-008` | Pass. The incidence union upper bound subtracts only actual excess multiplicities. All rank substitutions upper-bound positive contributions; all final probability bounds use \(p=1-U/2^{C-1}\). No exchange of maxima or expectation occurs. |
| `AC-009` | Not invoked. The seven edges in each \(G_z\) come directly from the binary hyperplane and label bijection. No rank-three score incidence estimate or multiplicity-based score conclusion is used. |
| `AC-010` | Pass. Complementary vertex assignments are identified by the proved kernel of the cut map. No frequency symmetry reduction, row transformation, or incomplete orbit list is used. The short complement-component classification concerns all graphs of maximum degree two on seven vertices with the stated edge counts. |
| `AC-011` | Pass. Every introduced counting or structural inequality is established in the candidate. No global compatibility assertion, target-equivalent premise, sharpness theorem, or conclusion of the hat-problem conjecture is assumed. |
| `AC-012` | Pass. The graph and label quantifiers are universal under the finite contract, with complete analytic case coverage and exact arithmetic. No finite sample or floating-point evidence supports the conclusion. |
| `AC-013` | Irrelevant. This is an auxiliary proof, not a refutation of the fixed target. |
| `AC-014` | Irrelevant. Neither target equality nor the infinite-game bound is asserted or assembled. |
| `AC-015` | Pass. There are no promoted dependencies or external mathematical citations. This audit does not advance the candidate's status beyond the full-cadence rules. |
| `AC-016` | Outside this hostile input bundle. No reconstruction brief was authorized or read, so this record makes no leakage-verdict claim about its hints. That separate protocol step remains mandatory. |
| `AC-017` | Not a maximizing-row argument. The analogous zero and full vertex assignments are explicitly counted as the empty cut; singleton supports and singleton vertex cuts are covered by the same incidence formulas. |
| `AC-018` | Irrelevant. No deficit-plus-score-slack reformulation is used. The quantitative incidence improvement is the explicit subtraction of excess singleton-cut incidences, proved from multiplicities. |
| `AC-019` | Irrelevant. No activation weight enumerator or loss of row-code coordinate placement occurs. Actual labels are retained when forming every \(G_z\). |
| `AC-020` | Irrelevant. No polynomial aggregation, minimum-exponent extraction, or decoding average occurs. |
| `AC-021` | Pass for scope. The theorem is about undirected labelled cuts only and draws no sharpness conclusion from unordered graph edges. It has no endpoint-orientation hypothesis to drop. |
| `AC-022` | Irrelevant as a forbidden-pattern theorem. The contract explicitly restricts to connected simple graphs of the three given orders and does not claim coverage of dense multigraphs or the thirty-singleton partition. |
| `AC-023` | Pass. The full independent uniform vertex-bit law is used to obtain precisely two equally weighted preimages per cut; it is never replaced by covariance or pairwise independence. |
| `AC-024` | Irrelevant. No class coarsening or score monotonicity under a merge is invoked. The core contraction is used only to bound an edge count in a connected multigraph. |
| `AC-025` | Irrelevant. No Fourier score formula, normalization, or conversion from this probability to \(A_4\) is used. |
| `AC-026` | Pass by nonuse. The union of qualifying cuts is bounded by exact incidence multiplicities; no common maximizer or pairwise-intersection-to-global-intersection implication is asserted. |
| `AC-027` | Irrelevant. No static or state-dependent circuit packing or transversal is used. |
| `AC-028` | Irrelevant. No token-partition gluing or inferred transitivity occurs. |
| `AC-029` | Irrelevant. No endpoint-parity kernel or basis-only test occurs. |
| `AC-030` | Irrelevant. No component averaging or preservation of sharpness is claimed. |
| `AC-031` | Irrelevant to score saturation. The needed rank and image counts here are proved directly by the cut kernel and linear-equation solution-space dimension; no termwise equality inference is made. |
| `AC-032` | Irrelevant. No uniqueness assertion about different affine eight-sets is used. The only uniqueness assertion is that six distinct nonzero labels lie in at most one linear hyperplane, proved by span dimension. |
| `AC-033` | Irrelevant to sharp catalogs. No claim is made about connectivity of a sharp template. The disconnected rank-four graph consisting of a complete four-vertex component and an edge is explicitly included. |
| `AC-034` | Pass. No two labelings or unlabelled graph cases are identified through an unproved linear transport. Arbitrary bijective labels are handled through their actual spans and actual binary equations. |
| `AC-035` | Irrelevant. No first-level coefficient relaxation, prescribed output means, or common-output realization occurs. |
| `AC-036` | Irrelevant. No local score threshold classification is used. The only classifications are exhaustive graph-component and small complement-graph cases proved directly. |
| `AC-037` | Pass. The local graphs are spanning graphs. The quantities \(c_z\) and \(i_z\) explicitly account for isolated vertices, with \(C-5\) or \(C-6\) isolates in the two rank-four types. No constant local active-class count is assumed. |
| `AC-038` | Pass for the supplied contract's content: it states the objects, hypotheses, probability convention, three required final bounds, and absence of promoted dependencies, without internal classifier counts or ordered proof steps. The separate reconstruction brief was not seen or assessed. |

## Verdict limits and remaining verification

There is no mathematical objection requiring a new candidate version from this hostile review. The argument covers all hypotheses and outputs of `INC-SIMPLE-SMALL-STARS-001` as written. Its explicit exclusion of disconnected or nonsimple original graphs is part of the contract, not a gap in this auxiliary theorem.

This record does not certify the leakage check, proof-blind reconstruction, comparator decision, current-checklist supplementation after `AC-0009`, later applications of the auxiliary theorem, or outside-family review. Those steps retain their own independent input boundaries and must be recorded separately. In particular, this PASS cannot be represented as completion of the fixed target or as a promotion by itself.
