# Exact comparison — `INC-CLIQUE-BOUND-001`, version 1

Verdict: **PASS** for the exact candidate, contract, brief, and reconstruction versions identified below. This is a comparison verdict only. All mathematical claims retain status **candidate** pending completion of the campaign's full verification cadence; this record confers no status promotion or outside-family audit.

## Exact version binding

The seven substantive inputs were read in full, and their actual-byte SHA256 values matched the assignment:

| Input | Version | SHA256 |
| --- | --- | --- |
| `STATEMENT.md` | `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md` | `INC-CLIQUE-BOUND-001`, version 1 | `443547080c7a59ad6e9e827b7dcbd5d0ff3db6e80e373e338e8aaaffbc7b35e4` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md` | version 1 | `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/PREAUDIT_BRIEF_v1.md` | version 1 | `3b217ef01343d8e7f2fa2fbc786d1b394ad46d1b2f0e4edf2ea828ae80f679ae` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/INPUT_MANIFEST_v1.md` | version 1 | `c669cc8c2b069dcca5c134be4f6298f637df5a20f501530ed6bbd0f6d7f86e8a` |
| `AUDITS/INC_CLIQUE_BOUND_v1/RECONSTRUCTION_v1.md` | version 1 | `a66a5017b3165c4119882141f791d3d66abbb93c1754e98fd622609353d89316` |
| `AUDITS/INC_CLIQUE_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md` | version 1 | `c3f0c281451523d685e517cda8e5c4c899712998b15501238df5948b50ff3911` |

The accompanying `COMPARISON_INPUT_MANIFEST_v1.md` records the complete input and access scope. No other substantive source was inspected, including references mentioned inside these inputs.

## Contract mapping: every hypothesis, object, quantifier, and output

| Contract element | Candidate realization | Reconstruction realization | Comparison |
| --- | --- | --- | --- |
| Every finite graph in the stated class | The theorem begins with arbitrary \(G=(B,E)\); all later steps apply to it. | The exact claim begins with any \(G=(B,E)\), and Section 1 applies to it. | Same universal quantifier; no special-family restriction. |
| Undirected simple graph | Edges are unordered pairs of distinct vertices without repetitions. | The graph is simple and undirected; transferred edges are unordered pairs, with absence and distinct endpoints checked. | Same object convention; loops and repeated edges are never introduced. |
| Connectedness of \(G\) | Transfers preserve connectedness; shortest paths supply nonempty transfers. | The same walk replacement and shortest-path arguments appear in Section 1. | Same hypothesis, used in the same two places. |
| Exactly \(15\) edges | Preserved through transfers and then reduced by \(C-1\). | Preserved through transfers and then reduced by \(C-1\). | Same exact count and inequality directions. |
| \(C=\lvert B\rvert\in\{7,8,9\}\) | Vertex set unchanged; residual edge counts are \(9,8,7\). | Vertex set unchanged; residual edge counts are \(9,8,7\). | All required input values are covered. |
| \(k_4(G)\) counts four-element subsets | Explicit subset definition; injection acts on subsets. | Each vertex subset is counted once; injection acts on subsets. | No ordered-copy multiplicity. |
| Required \(C=7\) conclusion | \(k_4(G)\le7+2=9\). | \(k_4(G)\le2+7=9\). | Exact match. |
| Required \(C=8\) conclusion | \(k_4(G)\le5+1=6\). | \(k_4(G)\le1+5=6\). | Exact match. |
| Required \(C=9\) conclusion | \(k_4(G)\le4+1=5\). | \(k_4(G)\le1+4=5\). | Exact match. |
| No additional structure | No frequency labels, partitions, local scores, or compatibility conditions. | None of these structures is imposed. | Same unrestricted graph claim. |
| Promoted dependencies: none | Every auxiliary fact is proved internally. | Every auxiliary fact is proved internally. | No external theorem or computation premise. |
| Complete proof of all three inequalities | Transfers, residual decomposition, triangle induction, and clique edge counting. | All four arguments are supplied in full. | Required output achieved at candidate mathematical status. |

The graph theorem is an auxiliary contract, not the full hat-problem statement in `STATEMENT.md`. Neither argument claims that it alone settles that target. The statement file's sharpness catalog and source references are not premises of either graph proof.

## Mathematical correctness of the reconstruction

### Transfer and termination

Reconstruction Section 1 forms \(S=N_F(u)\setminus(N_F(v)\cup\{v\})\) for adjacent \(u,v\). Every \(s\in S\) is distinct from \(u\), because open neighborhoods exclude their own vertex, and distinct from \(v\), by the exclusion. The removed edge \(us\) exists and the added edge \(vs\) does not. Distinct choices of \(s\) give distinct removed and added edges. No removed edge equals an added edge: such an equality would require a selected endpoint equal to \(v\) and another selected endpoint equal to \(u\), both excluded. The operation therefore preserves simplicity and edge count. The edge \(uv\) is retained, and no edge at the receiving vertex \(v\) is deleted.

Replacing every removed edge of an old path by the available walk \(u,v,s\), or its reverse, gives a walk with the same endpoints. Removing closed subwalks gives a path. Connectedness is therefore preserved.

Every lost four-clique contains \(u\) and some \(s\in S\), and cannot contain \(v\), because \(vs\) was absent. All edges among its other three vertices remain. Each of those vertices is either already adjacent to \(v\) or belongs to \(S\), so replacing \(u\) by \(v\) gives a four-clique after transfer. It is new because \(vs\) was absent. Replacing \(v\) by \(u\) uniquely recovers the lost subset, proving injectivity. The images cannot collide with surviving cliques because they were not old cliques. Thus \(k_4(F')\ge k_4(F)\) in the required direction.

For a fixed receiver \(v\) that is not universal, the first three vertices \(v,u,s\) of a shortest path to a nonneighbor satisfy that \(vs\) is absent, since that edge would shorten the path. Hence \(s\in S\) and the transfer is nonempty. Every such step increases the degree of \(v\), preserves connectedness and the vertex set, and removes no edge incident to \(v\). Its degree is bounded by \(C-1\), so this procedure terminates with \(v\) universal. Existence of each next transfer is proved in the current graph; no unproved global compatibility assumption is used.

### Triangle induction: all edge counts and degree cases

Section 2 covers every finite simple graph with exactly \(m\) edges for every integer \(0\le m\le9\), including disconnected graphs and arbitrarily many isolated vertices. Removing isolated vertices preserves both counts. For positive edge count the remaining graph has positive minimum degree.

Minimum degree at least three would require at least four vertices and at least six edges. Minimum degree at least four would require at least five vertices and at least ten edges. Thus the possible selected degrees in the induction are \(\{1,2\}\) for \(3\le m\le5\), and \(\{1,2,3\}\) for \(6\le m\le9\). Deleting that vertex leaves a graph with strictly fewer, nonnegative \(m-d\) edges. Every triangle containing the deleted vertex corresponds to a neighbor pair, giving the bound \(\binom d2\).

The reconstruction's function is exactly the candidate's \(T_m\):
\[
(f(0),f(1),f(2),f(3),f(4),f(5),f(6),f(7),f(8),f(9))
=(0,0,0,1,1,2,4,4,5,7).
\]
Every recurrence entry has been checked directly:
\[
\begin{array}{c|c|c}
m&d&\bigl(f(m-d)+\binom d2\bigr)_d\\ \hline
3&(1,2)&(0,1)\\
4&(1,2)&(1,1)\\
5&(1,2)&(1,2)\\
6&(1,2,3)&(2,2,4)\\
7&(1,2,3)&(4,3,4)\\
8&(1,2,3)&(4,5,5)\\
9&(1,2,3)&(5,5,7)
\end{array}
\]
Their maxima equal the respective \(f(m)\). The initial values for \(m\le2\) follow because a triangle requires three distinct edges. There is no omitted degree case or computational assumption.

### Four-clique edge counts

Section 3 correctly counts the union of two distinct four-cliques' required edges as \(12-\binom r2\), where the intersection cardinality satisfies \(0\le r\le3\). The union therefore requires at least nine edges, proving that graphs with at most eight edges have at most one four-clique.

If a graph with at most nine edges has two distinct four-cliques, their intersection must have three vertices: an intersection of at most two would require at least eleven edges. Their edge union then uses all nine edges. On their five-vertex union, every edge except the edge between the two noncommon vertices is present, and all other vertices of the graph are isolated.

A four-clique cannot contain both noncommon vertices. Omitting any common vertex from a four-element subset of the five vertices would retain both noncommon vertices. Thus exactly the two original subsets are four-cliques. This proves the bound of two. The reconstruction's statements for “at most” edge counts are valid internal strengthenings of the candidate's exact-count statements, using the same mechanism. In particular the required exact edge counts seven, eight, and nine are covered.

### Residual identity and final inequalities

The universal vertex of \(J\) has exactly \(C-1\) incident edges. Deleting it leaves a simple graph \(H\) with \(C-1\) vertices and \(16-C\) edges. The residual bounds allow its possible disconnectedness and isolated vertices.

Four-cliques of \(J\) containing the universal vertex correspond bijectively to triangles of \(H\). Those avoiding it are exactly four-cliques of \(H\). These cases are disjoint and exhaustive, proving
\[
k_4(J)=t(H)+k_4(H).
\]
For \(C=7,8,9\), the residual edge counts are respectively nine, eight, and seven. Combining the residual estimates gives respectively \(7+2=9\), \(5+1=6\), and \(4+1=5\). Prepending \(k_4(G)\le k_4(J)\) yields all three required inequalities for the original arbitrary graph.

## Exact mechanism comparison

The brief names neighbor-transfer graph compressions, universal vertices, and triangles. The reconstruction implements the candidate's actual mechanism in full:

| Candidate component | Reconstruction component | Exact relationship |
| --- | --- | --- |
| Receiver \(u\), donor \(v\), moved set \(W\) | Receiver \(v\), donor \(u\), moved set \(S\) | Swapping names \(u,v\) makes the neighborhood differences and all transferred edges identical. |
| Destroyed \(\{v\}\cup T\) maps to new \(\{u\}\cup T\) | Lost \(Q\) maps by replacing donor \(u\) by receiver \(v\) | Same subset injection, inverse, and newness proof after the name swap. |
| Removed edge replaced by walk through \(uv\) | Same replacement | Identical connectivity mechanism. |
| Shortest path gives a nonempty transfer; receiving degree grows | Same shortest-path and degree argument | Identical termination mechanism. |
| Terminal \(G^*\), universal \(u\) | Terminal \(J\), universal \(v\) | Same transformed object after renaming. |
| Residual \(R\), with \(16-C\) edges | Residual \(H\), with \(16-C\) edges | Same deletion and same unrestricted residual graph class. |
| Triangle function \(T_m\) | Triangle function \(f(m)\) | Equal for every \(0\le m\le9\); same deletion induction and all recurrence entries. |
| Choose a vertex within the degree bound | Choose a minimum-degree vertex within the bound | A valid specific choice; no changed hypothesis or argument. |
| Exact-count clique bounds for seven, eight, nine edges | First bound at most eight and at most nine edges, then specialize | Same intersection and exhausted-edge mechanism, with a proved internal strengthening. |
| Residual identity stated before the auxiliary estimates | Residual identity stated after the estimates | Exposition order only; no different logical dependency. |
| Sum triangle and residual four-clique estimates | Sum the same estimates | Identical final outputs and direction. |

Every needed step in the candidate has a corresponding proved step in the reconstruction. The injection, connectedness, termination, all recurrence cases, and exhausted-edge classification are proved rather than bypassed. No hostile-audit record was supplied or read; this statement concerns the candidate's actual steps and does not infer another auditor's objections.

## Manifest comparison and limitations

The candidate author's manifest declares the fixed statement and an earlier candidate proof as substantive files. It also records a bounded extraction assignment containing the intended graph strategy. The earlier candidate is not a promoted dependency or a premise cited in the standalone proof. This comparator did not inspect it. The author's greater exposure does not by itself contradict isolation of the separate reconstruction.

The reconstruction manifest declares only the fixed statement, exact contract, and brief as substantive files. Its recorded hashes match those read here. It explicitly declares no candidate, author manifest, audit, source, route, registry, failure log, or added dependency. It also records an administrative executable failure before successful reading; that failure supplied no mathematical information. No extra mathematical premise appears in the reconstruction.

This comparison checks the supplied manifests and written arguments; it does not claim forensic proof that no undeclared access occurred. The comparator itself read only the seven authorized substantive inputs and followed no reference.

## Verdict

**PASS**, bound only to the exact candidate, contract, brief, and reconstruction hashes above. The reconstruction completely proves the same graph theorem by the same central mechanism, with no changed hypotheses, quantified objects, conclusions, outputs, or dependencies. No new candidate is required on comparison grounds.

This verdict does not substitute for leakage checking or hostile auditing, does not resolve the full hat-problem target, and does not promote any claim.
