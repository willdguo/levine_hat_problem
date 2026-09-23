# Hostile audit — `INC-SPARSE-CYCLE-001` v1

**Exact verdict: PASS.**

This verdict concerns only `CANDIDATES/INC_SPARSE_CYCLE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `3dde5e96fb2ae807f1d75644e12a13dc4cc852d9f75af63070a38a17553774ef`, against `CLAIM_CONTRACT_v1.md`, SHA256 `99affdce2b6b1310c93672587bfa157a2d48aa6d0d9f41d5275ba189e09b3b86`. The checklist examined was `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`. The complete input record is `AUDITS/INC_SPARSE_CYCLE_v1/HOSTILE_INPUT_MANIFEST_v1.md`.

Status of the mathematical claim remains **candidate**. This hostile-audit pass is one component of the required cadence; it neither promotes the claim nor resolves the campaign's target by itself.

## Contract coverage and attempted falsification

The contract quantifies over every finite loopless multigraph with no isolated vertices, fifteen individually labeled edges, at least fourteen distinct unordered endpoint pairs, and \(q=|W|-\kappa\geq10\). It then quantifies over every bijection of its edges with \(\mathbb F_2^4\setminus\{0\}\), using independent uniform bits on all original vertices. The proof covers precisely this domain and proves the stated probability lower bound, with no added connectedness, degree, orientation, score, or sharpness hypothesis.

I tried to break the argument at the possible doubled pair, at locally isolated vertices, at the rank-two cycle classification, at sums of triangles or of a triangle and the doubled pair, at the zero cut, and at the extremal cycle dimension. The checks below found no mathematical failure. In particular, the sum-free assertion has a complete mechanism specific to the near-simple graph hypothesis; it is not an assumed global compatibility claim.

## Analytic verification

### Original-bit probability and the union bound

For each of the fifteen nonzero \(z\), the seven edge labels in \(H_z\setminus\{0\}\) specify an actual spanning subgraph on the fixed set \(W\). Every original vertex, including each locally isolated one, contributes to both \(|W|\) and the component count \(\kappa_z\). Constancy on its components gives exactly \(2^{\kappa_z}\) original assignments, out of \(2^{|W|}\). Consequently the event probability is exactly \(2^{-r_z}\).

The complement of \(Q_z\) among nonzero labels is exactly \(H_z\setminus\{0\}\), so the event being counted is precisely \(D(e)\subseteq Q_z\). A union bound uses the correct direction and requires no independence between these events. When all component bits agree so that the cut is empty, the assignment belongs to every one of the fifteen events. Its repeated counting increases the upper bound and does not invalidate it. Arbitrary partial assignments and single-vertex activations are also counted by the same event identity without exceptions.

### Cycle spaces, including parallel edges and disconnected graphs

A spanning forest has \(|W|-\kappa=q\) edges even in a disconnected graph. Each of the other \(15-q\) edges supplies its fundamental even-degree cycle. This includes a length-two cycle if that edge is parallel to a forest edge. Their unique nonforest-edge coordinates prove independence; cancellation of those coordinates followed by leaf deletion proves spanning. Thus \(\beta=15-q\), with \(0\leq\beta\leq5\).

Applying the same argument to each seven-edge spanning subgraph gives local cycle dimension \(7-r_z\). An edge subset supported there is even at every original vertex in the local graph if and only if it is even in the global graph. The local cycle space therefore equals the subspace of the global cycle space supported on those seven edges. Local isolated vertices cause no discrepancy in this identity or the dimension formula.

### Frequency incidence

A nonzero even-degree edge subset cannot have one edge because loops are forbidden. Its support therefore contains at least two distinct labels. Any two distinct nonzero vectors over \(\mathbb F_2\) are linearly independent, so its frequency rank belongs to \(\{2,3,4\}\).

A support of rank \(d\) has an annihilator of dimension \(4-d\). Exactly \(2^{4-d}-1\) of its nonzero vectors specify containing hyperplanes. Hence each nonzero cycle of rank two, three, or four is counted respectively three, one, or zero times, whereas the zero cycle is counted fifteen times. This proves the exact identity

\[
\sum_{z\ne0}2^{7-r_z}=15+3N_2+N_3.
\]

There is no missing multiplicity or division: multiplying by \(2^{-7}\) gives the candidate's probability sum.

### Rank-two supports and the sum-free assertion

The support of a rank-two cycle fits among the three nonzero vectors of a two-dimensional frequency subspace. Since it cannot contain only one edge, it has exactly two or three edges.

With two edges, even degree at both endpoints forces the two edges to be parallel. Fifteen edges on at least fourteen unordered endpoint pairs permit at most one such pair and prohibit any triple pair or second doubled pair. Thus there is at most one cycle vector of this type.

With three edges, every incident vertex has positive even degree. In a loopless three-edge graph each vertex has degree at most three, so each incident degree is exactly two. The degree sum is six, hence there are three incident vertices. Each has degree two, which forces the edges to form a triangle; a doubled pair would use all degree at its two vertices and leave the third edge with odd endpoints. The candidate's compact three-edge classification is therefore justified by its stated loopless hypothesis. The three distinct frequency labels have rank two exactly when their sum is zero.

For two distinct rank-two triangle vectors, their label triples are the full nonzero sets of two distinct two-dimensional frequency subspaces. They cannot be the same frequency subspace because the edge labeling is injective and a cycle vector is its edge subset. Two distinct such subspaces share at most one nonzero vector. The symmetric difference of the triples has at least four labels, so cannot have rank two.

A triangle cannot use both edges of a parallel pair: this follows already from its three distinct vertices and degree-two condition. If the triangle and the unique pair have disjoint supports, their sum has five labels. If their supports meet in one edge, their sum has three distinct labels and label sum equal to the sum of the pair's two distinct labels, which is nonzero. This excludes rank two in both cases. There is no case of two distinct pair vectors. These arguments exhaust all sums of distinct elements of the rank-two set \(A\). Sums of an element with itself are zero and zero is not in \(A\). Therefore \(A\) is indeed sum-free.

### Counting and final normalization

For nonempty \(A\) and \(a\in A\), an intersection point of \(A\) with \(a+A\) would give a sum of two distinct elements of \(A\) lying in \(A\), unless the translated element equals \(a\), in which case the point is zero. Both alternatives are excluded. Translation is a bijection, so disjointness yields \(2|A|\leq2^\beta\). The empty case requires no choice of \(a\).

For \(\beta\geq1\), it follows that

\[
3N_2+N_3=2N_2+(N_2+N_3)
\leq2\cdot2^{\beta-1}+(2^\beta-1)
=2^{\beta+1}-1\leq63.
\]

For \(\beta=0\), there are no nonzero cycle vectors, so the same final bound holds. The union probability is consequently at most

\[
\frac{15+63}{128}=\frac{39}{64},
\]

and its complement, with the contract's universal quantifier over \(z\), has probability at least \(25/64\). All numbers are exact.

## Boundary stress checks

These are analytic checks, not computational verification and not extra premises.

- A fifteen-edge forest, connected or disconnected, has \(q=15\) and \(\beta=0\). Every seven-edge restriction is a forest with local rank seven, giving probability sum \(15/128\), consistent with the formulas.
- One doubled pair together with thirteen bridge edges has \(q=14\), \(\beta=1\), \(N_2=1\), and \(N_3=0\) for every bijective labeling. The double-counting sum is \(18/128\), since exactly three label hyperplanes contain both labels of the pair. This tests the exceptional pair directly.
- At \(q=10\), the available cycle-space bound is precisely \(\beta=5\). It permits \(N_2\leq16\) and \(N_2+N_3\leq31\); even simultaneous numerical saturation yields only \(3N_2+N_3\leq63\). The proof needs neither existence nor compatibility of this saturation pattern.
- Adding a locally isolated vertex increases both the local vertex and local component counts by one, leaving \(r_z\) unchanged. Factoring out its free original bit gives the same probability. Thus local disappearance is explicitly accounted for.
- Separating connected components merely gives additional freely chosen component bits. Both the cycle-space calculation and local event probability use the complete component count, so no connectedness reduction is hidden.

## Checklist dispositions

Every item of `AC-0009` is recorded below. “Not applicable” identifies an assertion absent from this auxiliary probability claim; it does not certify any omitted target-assembly argument.

| ID | Disposition | Exact check |
|---|---|---|
| `AC-001` | PASS | The proof establishes its auxiliary graph probability claim only; it makes no claim about a partition optimum or target refutation. |
| `AC-002` | Not applicable to row scores; graph coverage PASS | No row maximum or token score is used. All fifteen edge labels and all original vertex-bit assignments in the contract are retained. |
| `AC-003` | PASS | All local events use the same original independent vertex-bit family. Their union is bounded without treating restrictions as independent. |
| `AC-004` | PASS | All fifteen hyperplanes are included; restrictions keep the original vertex set and actual edge incidence. |
| `AC-005` | Not applicable | No sharpness, catalog membership, or transport is asserted. |
| `AC-006` | PASS for contract scope | Looplessness is explicit and essential for excluding one-edge cycles. The proof imposes no further forbidden endpoint identifications beyond the contract's pair-count hypothesis. |
| `AC-007` | PASS | The sole possible doubled pair, arbitrary degrees, disconnected components, degree-one vertices, and locally isolated vertices are all covered explicitly. |
| `AC-008` | PASS | The only probabilistic relaxation is the upper union bound; taking its complement gives the required lower bound. All double counts are equalities. |
| `AC-009` | PASS | Each restriction has seven labels. Nonzero cycle supports have their separately proved containing-hyperplane multiplicities three, one, or zero. No local-score incidence bound is imported. |
| `AC-010` | Not applicable | No symmetry or orbit reduction is used; every actual bijective labeling is covered. |
| `AC-011` | PASS | The sum-free property and its quantitative bound are proved from pair multiplicity and binary support geometry. No target-strength compatibility assertion is assumed. |
| `AC-012` | PASS | The proof is analytic over the entire finite graph domain and every labeling; all bounds are exact rational or integer inequalities. |
| `AC-013` | Not applicable | This is a probability-bound proof, not a refutation of the target. |
| `AC-014` | Not applicable | No equality partition or game-value consequence is claimed. |
| `AC-015` | PASS | There are no promoted dependencies. The exact candidate and contract are hash-bound; this audit does not inflate their status. |
| `AC-016` | Not applicable to hostile input | No reconstruction brief was authorized or read. Leakage checking is a separate cadence step and is not asserted to pass here. |
| `AC-017` | PASS | Zero and constant component states may belong to every event; the union bound tolerates this. The event-count identity covers every partial activation; no positive statewise incompatibility is assumed. |
| `AC-018` | PASS | No deficit/slack identity is substituted for a mechanism. The numerical gain comes from the fully proved sum-free bound on rank-two cycle vectors. |
| `AC-019` | Not applicable | No activation-space weight enumerator or row-code placement reduction is used. Actual label supports are retained. |
| `AC-020` | Not applicable | No polynomial minimum or averaging of decoding polynomials is used. |
| `AC-021` | Not applicable | Endpoint orientation and sharpness are not part of the contract; the stated cut event depends only on unordered endpoints and actual frequency labels. |
| `AC-022` | PASS for limited scope | This is explicitly a near-simple, large-\(q\) auxiliary theorem. It does not claim a forbidden-pattern classification covering excluded dense graphs. The thirty-singleton partition's graph is a forest and is covered. |
| `AC-023` | PASS | The original full independent fair vertex-bit law is used exactly in counting \(2^{\kappa_z}\) assignments; covariance is never substituted. |
| `AC-024` | Not applicable | No class merge or monotonicity claim is made. |
| `AC-025` | Not applicable | No Fourier-width or \(A_4\) rescaling is used. The only normalization is the verified factor \(2^{-7}\). |
| `AC-026` | Not applicable | No pairwise maximizer intersection or global maximizer inference appears. |
| `AC-027` | Not applicable | No circuit-packing or transversal optimization is used. Cycle vectors are counted as actual elements of one fixed binary cycle space. |
| `AC-028` | Not applicable | No partition gluing or inferred transitivity is used. The complete graph is an input object. |
| `AC-029` | Not applicable | No endpoint-parity quadratic or basis-only compatibility test is used. |
| `AC-030` | Not applicable | No component averaging or sharpness-changing reduction occurs. |
| `AC-031` | PASS where relevant | No equality/saturation classification is needed. Cycle dimensions, annihilator dimensions, and support counts are independently justified. |
| `AC-032` | Not applicable | The proof does not infer uniqueness of an affine eight-set or of a row difference. |
| `AC-033` | Not applicable | No sharp template is used and no connectivity property is attributed to a catalog. |
| `AC-034` | PASS where relevant | No unlabeled isomorphism is substituted for a linear label transport. The triangle calculation uses the actual three labels and their XOR. |
| `AC-035` | Not applicable | No output means, cell masses, or affine-contraction argument is used. |
| `AC-036` | Not applicable | No local-score thresholds or local classifications are combined. |
| `AC-037` | PASS | Each local component count is calculated on the whole original vertex set, including isolated vertices. No constant surviving local-class count is assumed. |
| `AC-038` | Contract-scope PASS; brief not reviewed | The supplied contract contains the exact objects, hypotheses, and final probability inequality, with no intermediate cycle-space bounds or derivation. The reconstruction brief was not read and receives no verdict from this audit. |

## Residual scope and conclusion

No repair is requested for this exact candidate version. Its claimed universal probability inequality follows from the supplied argument under all stated hypotheses. There is no unresolved mathematical gap within its contract.

The argument does not by itself establish that every none-sharp all-separated partition satisfies this graph contract, nor does it prove an \(A_4\) bound. Any such use remains a separate claim requiring its own proof and verification. Full-cadence completion and any promotion remain the root's responsibility.
