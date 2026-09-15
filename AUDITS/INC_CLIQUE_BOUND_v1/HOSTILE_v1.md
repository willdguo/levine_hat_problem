# Hostile audit — INC-CLIQUE-BOUND-001, candidate version 1

Audit-record version: 1. Verdict: **PASS** for the complete mathematical claim in the exact audited contract. This verdict does not promote the candidate or certify completion of the campaign target. All mathematical assertions made by this audit record have status **candidate**; the candidate itself receives no status change from this record.

## Exact input binding and scope

The complete substantive input set was the following four files. Every file was read in full, and its actual SHA256 matched the assigned hash before the audit.

~~~text
STATEMENT.md
  revision S-0001
  SHA256 e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020

CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md
  contract INC-CLIQUE-BOUND-001, version 1
  SHA256 44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a

CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md
  candidate INC-CLIQUE-BOUND-001, version 1
  SHA256 443547080c7a59ad6e9e827b7dcbd5d0ff3db6e80e373e338e8aaaffbc7b35e4

AUDIT_CHECKLIST.md
  revision AC-0009, including AC-001 through AC-038
  SHA256 00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200
~~~

There are no promoted dependencies. No source reference, reconstruction brief, search transcript, route file, registry, other audit, or other candidate was opened. The assignment and ambient user/developer instructions were also seen, as recorded in the accompanying input manifest. No web access, subagent, mathematical computation, or git operation was used.

The audited claim quantifies over every finite connected simple undirected graph \(G\) having exactly \(15\) edges and vertex count \(C\in\{7,8,9\}\). Copies of \(K_4\) are counted by four-element vertex subsets. The required respective upper bounds are \(9,6,5\). The candidate proves these exact three bounds. It does not claim that all projection graphs satisfy these hypotheses, and it does not claim the hat-problem target as a conclusion. Any application to projection graphs needs its own checked argument.

## Hostile examination of each argument

### 1. The neighbor transfer is a valid graph operation

For adjacent vertices \(u,v\), the set
\[
W=N_F(v)\setminus\bigl(N_F(u)\cup\{u\}\bigr)
\]
contains neither \(u\) nor \(v\). For every \(w\in W\), the old edge \(vw\) exists and the proposed new edge \(uw\) does not. Distinct \(w\)'s specify distinct edges, and an added edge cannot equal a removed edge: such equality would require one of the excluded identifications with \(u\) or \(v\). Thus this operation preserves simplicity, the vertex set, and the edge count. It retains \(uv\) and every old edge incident with \(u\).

The connectivity argument covers arbitrary removed-edge occurrences along an old path. Each removed edge \(vw\) is replaced by the available walk \(v,u,w\), and reverse traversals are replaced in reverse order. The concatenation can repeat vertices; this causes no gap because deleting closed portions of a finite walk produces a path with the same endpoints. No special structure of the remaining graph is assumed. The case \(W=\varnothing\) is the identity operation and satisfies the same conclusions.

### 2. The clique injection is valid and cannot double count a survivor

A destroyed four-clique must contain a removed edge \(vw\), and hence \(v\). It cannot contain \(u\), because \(uw\) was absent before the transfer. Its other three vertices therefore form a set \(T\) disjoint from \(\{u,v\}\).

All three edges inside \(T\) survive, since only edges incident with \(v\) are removed. For each \(x\in T\), the edge \(vx\) existed. If \(ux\) already existed, it survives; if it did not, then \(x\in W\), so \(ux\) is added. Consequently \(\{u\}\cup T\) is a new four-clique. It really is newly created, because at least one member \(w\) of \(T\) lies in \(W\) and the old edge \(uw\) was absent.

Distinct destroyed cliques have distinct \(T\)'s, so the map is injective. Its images cannot be surviving cliques because they were not old cliques. This establishes
\[
k_4(F')\ge k_4(F)
\]
by an injection between exactly the lost and gained portions of the finite clique sets. The proof does not assume that every new clique is an image, nor that every clique containing \(v\) is destroyed.

### 3. Iteration reaches a universal vertex

If the fixed vertex \(u\) is not universal in the current connected graph, choose a nonneighbor and a shortest path to it. Its initial segment \(u,v,w\) has distinct vertices, edges \(uv,vw\), and no edge \(uw\); otherwise replacing the first two edges by \(uw\) shortens that path. Therefore \(w\in W\), so the available transfer has \(W\ne\varnothing\).

A nonempty transfer increases \(\deg(u)\) by exactly \(|W|\) and removes none of its incident edges. The integer degree is bounded by \(C-1\), so only finitely many such steps are possible. At a stopping graph, failure of universality would supply another strict increase by the same shortest-path argument. The stopping graph must therefore have \(u\) universal.

Each intermediate graph remains connected and simple and has the original vertex and edge counts, so the hypotheses needed for every subsequent shortest-path argument are retained. If the initial \(u\) is already universal, zero steps are sufficient. No unproved global compatibility or limiting assertion is being used.

### 4. Deleting the universal vertex gives exactly the needed residual problem

The final graph \(G^*\) has \(C\) vertices, \(15\) edges, and a universal vertex of degree \(C-1\). Its residual graph \(R=G^*-u\) therefore has
\[
|E(R)|=15-(C-1)=16-C.
\]
It may be disconnected and may contain isolated vertices. Both later residual estimates expressly allow those possibilities.

Every four-clique containing \(u\) corresponds bijectively to a triangle of \(R\); every four-clique avoiding \(u\) is exactly a four-clique of \(R\). The two cases are disjoint and exhaustive. Hence
\[
k_4(G)\le k_4(G^*)=t(R)+k_4(R).
\]
There is no symmetry quotient, induced-subgraph reinterpretation, or vertex-ordering factor hidden in this identity.

### 5. The triangle bounds cover every finite simple graph of the stated edge counts

The base cases \(m\in\{0,1,2\}\) have no triangles. At every induction step \(3\le m\le9\), deleting isolated vertices preserves both \(m\) and \(t(F)\), and leaves a nonempty graph with positive degrees.

For \(m\le5\), the assumption that all remaining degrees are at least three forces at least four vertices by simplicity. The degree sum would then be at least \(12\), contradicting \(2m\le10\). Thus there is a vertex of degree \(1\) or \(2\).

For \(m\le9\), the assumption that all remaining degrees are at least four forces at least five vertices. The degree sum would be at least \(20\), contradicting \(2m\le18\). Thus there is a vertex of degree at most three. Combining this with positive degree gives every candidate degree listed in the proof.

A vertex of degree \(d\) lies in at most \(\binom d2\) triangles: each such triangle determines a different unordered neighbor pair. Deleting the vertex leaves precisely \(m-d<m\) edges, so the strong induction hypothesis applies, regardless of any newly isolated vertices or disconnectedness. This proves the claimed recurrence upper bound.

Every numerical entry of the candidate's recurrence table is correct. Explicitly, the bounds for successive edge counts are
\[
\begin{aligned}
m=3 &: \max\{0,1\}=1,\\
m=4 &: \max\{1,1\}=1,\\
m=5 &: \max\{1,2\}=2,\\
m=6 &: \max\{2,2,4\}=4,\\
m=7 &: \max\{4,3,4\}=4,\\
m=8 &: \max\{4,5,5\}=5,\\
m=9 &: \max\{5,5,7\}=7.
\end{aligned}
\]
Each entry uses only an already established smaller edge count. Allowing a degree case that might not occur for some particular graph only weakens an upper bound; no possible positive degree of the selected vertex is omitted. This is a finite arithmetic component of a universal induction, not a computational enumeration claim.

### 6. The residual four-clique bounds are exact upper-bound arguments

Two distinct four-cliques share at most three vertices. Their common edges are exactly the pairs within their common vertex set, so they share at most three edges. Their edge union therefore contains at least \(6+6-3=9\) edges. Graphs with seven or eight edges cannot contain two distinct four-cliques, which proves the bound \(k_4(F)\le1\) in those two cases.

For a nine-edge graph with at least two four-cliques, their union must have exactly nine edges and exhaust the graph's edges. An intersection with at most two vertices would share at most one edge and require at least eleven union edges; therefore the common vertex set \(T\) has exactly three vertices.

Writing the two remaining vertices as \(a,b\), the union consists of every pair in the five-vertex set \(T\cup\{a,b\}\) except \(ab\). The missing edge cannot exist because the nine union edges exhaust the graph's budget. There are no edges involving any vertex outside this five-vertex set, so all such vertices are isolated. Every four-element subset of the five vertices is obtained by omitting one vertex. Omitting \(a\) or \(b\) gives the two original cliques; omitting a member of \(T\) retains the nonadjacent pair \(a,b\) and fails to give a clique. Hence the graph contains exactly two four-cliques in this case, and always at most two.

This argument handles the zero-clique, one-clique, and at-least-two-clique alternatives exhaustively. It does not assume an external extremal-graph theorem.

### 7. Every required final case follows with the correct inequality direction

For \(C=7\), the residual edge count is \(9\), so \(t(R)\le7\) and \(k_4(R)\le2\), giving \(k_4(G)\le9\).

For \(C=8\), the residual edge count is \(8\), so \(t(R)\le5\) and \(k_4(R)\le1\), giving \(k_4(G)\le6\).

For \(C=9\), the residual edge count is \(7\), so \(t(R)\le4\) and \(k_4(R)\le1\), giving \(k_4(G)\le5\).

Adding two separately valid upper bounds does not require their extrema to be simultaneously attainable. Every required case appears, and no stronger graph hypothesis was introduced during the proof.

## Explicit dispositions for checklist AC-0009

A disposition of “scope exclusion” below means the listed phenomenon is not used or asserted anywhere in this graph-only contract and proof; it is not an unresolved premise of this proof. Later uses of the result must still satisfy their own projection-specific obligations.

| ID | Disposition and evidence |
|---|---|
| AC-001 | Scope exclusion. The conclusion bounds \(k_4(G)\), not a partition score or a maximum over partitions; no target refutation is claimed. |
| AC-002 | Scope exclusion. No rows, tokens, or projection-class enumeration is used. The contract's exact graph counts \(C=7,8,9\) are all covered in the conclusion. |
| AC-003 | Scope exclusion. No random bits, restrictions, or independence assumption occurs. |
| AC-004 | Scope exclusion. There is no hyperplane restriction or operation on inherited projection classes. |
| AC-005 | Scope exclusion. Sharpness and the sharp catalog are not premises or conclusions. |
| AC-006 | Scope exclusion. No token-separation inference is made; graph simplicity is an explicit contract hypothesis. |
| AC-007 | Checked against the graph contract. Parallel edges and disconnected initial graphs are excluded by explicit hypotheses, so extending this lemma to those objects is not licensed. Arbitrarily high initial degrees and degree-one vertices are covered. Residual disconnectedness and isolated vertices are explicitly allowed and handled. No local-class assertion occurs. |
| AC-008 | Passed. The destroyed-to-new clique injection gives exactly the direction \(k_4(F')\ge k_4(F)\). Passing from \(G\) to \(G^*\) is therefore valid for an upper bound. All subsequent estimates are upper bounds applied to an exact residual identity. |
| AC-009 | Scope exclusion. No incidence multiplicity or local-score summation occurs. |
| AC-010 | Scope exclusion. No symmetry, orbit reduction, label transport, or coordinate change occurs. The vertex transfer changes the graph but has its own proved monotonicity, not an asserted symmetry. |
| AC-011 | Passed. All intermediate claims are proved within the candidate: transfer validity, clique monotonicity, termination, the residual identity, triangle induction, and four-clique counting. No premise invokes the target or an equivalent unresolved global assertion. |
| AC-012 | Passed. All arithmetic is integral and exact. The triangle argument is induction over every finite simple graph with at most nine edges, and the initial graph quantifier is fully covered. No finite sample or floating-point result substitutes for a proof. |
| AC-013 | Scope exclusion. The candidate is an auxiliary upper-bound proof, not a refutation of the target statement. |
| AC-014 | Scope exclusion. The contract requires only three graph upper bounds. It asserts neither equality in the hat problem nor a consequence for \(V_2\); no matching partition or conversion factor is needed here. |
| AC-015 | Passed. The candidate and contract name no promoted dependencies and explicitly have candidate status. Every auxiliary mathematical step is proved in the candidate. This audit makes no status promotion. |
| AC-016 | Scope exclusion for this hostile role. No reconstruction brief was authorized or read, and this audit cannot certify an unseen brief. The mathematical proof does not depend on such a brief. The separate leakage and reconstruction gates remain required before promotion. |
| AC-017 | Scope exclusion. No maximizing row or activation state appears, including zero, full, and single-token states. |
| AC-018 | Scope exclusion. No deficit-plus-incidence identity is used. The quantitative mechanism here is the explicitly proved clique injection followed by exact small-edge bounds. |
| AC-019 | Scope exclusion. No activation-space enumerator, coordinate placement, or row code occurs. |
| AC-020 | Scope exclusion. No statewise exponent extraction, averaging, or polynomial summation occurs. |
| AC-021 | Scope exclusion. The theorem concerns an arbitrary unlabelled simple graph and does not determine sharpness from it. No endpoint orientation is discarded in a claimed projection reduction. |
| AC-022 | Scope exclusion. There is no forbidden-pattern classification of all projections. Dense multigraphs and the thirty-singleton partition are outside this contract; the proof makes no claim that this auxiliary lemma covers them. |
| AC-023 | Scope exclusion. No probability law, covariance, or independence assertion occurs. |
| AC-024 | Checked for relevance. The transfer operation is not a class-coarsening assertion. Its graph-specific monotonicity is proved through a complete injection, so no universal merge-monotonicity assumption is used. |
| AC-025 | Scope exclusion. No Fourier transform or score normalization occurs. |
| AC-026 | Scope exclusion. No maximizing-row compatibility or pairwise-to-global intersection argument occurs. |
| AC-027 | Scope exclusion. No circuit packing, state-dependent optimization, fractional quantity, or integral transversal occurs. |
| AC-028 | Scope exclusion. No token gluing, equality relation, or transitivity claim occurs. |
| AC-029 | Scope exclusion. No endpoint parity or polarization assertion occurs. |
| AC-030 | Scope exclusion. No component-averaging reduction is used. The initial graph is connected by hypothesis, while the residual estimates permit all components without any sharpness claim. |
| AC-031 | Scope exclusion. The proof uses inequalities and never derives termwise equality from saturation. There are no rank, image, or endpoint-orientation constraints. |
| AC-032 | Scope exclusion. No affine eight-set, cut support, or uniqueness of a row difference is used. |
| AC-033 | Scope exclusion. The proof makes no assertion that sharp template graphs are connected. Connectedness is an explicit hypothesis of this independent graph theorem, and no catalog exclusion is inferred. |
| AC-034 | Scope exclusion. No identification of frequency orbits by unlabelled graph isomorphism occurs. |
| AC-035 | Scope exclusion. No coefficient feasibility, output means, cell masses, or contraction occurs. |
| AC-036 | Scope exclusion. The proof does not combine score-threshold classifications or assert a local catalog. The triangle table is proved directly and concerns only edge and triangle counts. |
| AC-037 | Scope exclusion. No hyperplane-local class count is asserted. The only deletion count is the exact graph identity \(\lvert E(R)\rvert=15-(C-1)\), justified by universality. |
| AC-038 | Checked within the authorized scope. The contract contains only the exact final graph claim, hypotheses, conventions, required conclusions, and absence of promoted dependencies. It does not disclose the transfer, residual decomposition, triangle table, or any internal case classification. No unseen reconstruction brief is certified here. |

## Final assessment

The candidate proves every conclusion of contract INC-CLIQUE-BOUND-001 version 1 for every graph in its stated domain. No counterexample, missing graph case, wrong inequality direction, circular premise, citation dependency, or unsupported compatibility step was found. Each intermediate lemma needed for the conclusion has a complete analytic proof in the candidate.

The exact version receives the hostile mathematical audit verdict **PASS**. This result is confined to the graph lemma and the four exact input hashes above. It does not certify the reconstruction or comparison steps, any later checklist additions, any bridge to projection graphs, or the campaign target. The candidate must retain its existing status until the root verifies the full required cadence.
