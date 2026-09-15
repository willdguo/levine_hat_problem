# Hostile audit — `INC_SMALL_COMPRESSION_v1`, version 1

Record frozen on `2026-09-14`. Auditor task: `/root/hostile_small_compression`.

**Verdict: PASS for the exact candidate and contract identified below.** No mathematical defect or unproved step was found. This is a hostile-audit verdict only; the theorem remains **candidate** pending the other required verification stages. This audit neither promotes a claim nor asserts an outside-family audit.

## Exact input binding and scope

- Fixed statement: `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Checklist: `AUDIT_CHECKLIST.md`, through revision `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- Candidate: `CANDIDATES/INC_SMALL_COMPRESSION_v1/CANDIDATE_PROOF_v1.md`, SHA256 `f8368751bc88979143d3b2c35f71750521312df70185d1c803f6c533d7f4699a`.
- Contract: `CANDIDATES/INC_SMALL_COMPRESSION_v1/CLAIM_CONTRACT_v1.md`, identifier `INC-SMALL-COMPRESSION-001`, version 1, SHA256 `7890d3c3ac86a47785acdb188d93fe5c643dabf074f09104214e89c269687220`.
- Promoted dependencies: none.
- Complete input and access accounting: `AUDITS/INC_SMALL_COMPRESSION_v1/HOSTILE_INPUT_MANIFEST_v1.md`.

The audited statement concerns every connected simple graph with exactly \(15\) edges, \(C\in\{7,8,9\}\) vertices, and every bijection from its edges to \(\mathbb F_2^4\setminus\{0\}\). Its sole probabilistic input is the product law of independent uniform vertex bits. The three required lower bounds are respectively \(1/2\), \(53/128\), and \(101/256\) for the probability that the cut-label set is contained in no affine set \(Q_z=\{a:a\cdot z=1\}\), with \(z\ne0\).

The fixed hat-problem statement has a wider domain. In particular, this candidate does not claim to cover parallel edges, disconnected global graphs, other class counts, token orientations, sharpness, token scores, or the full target. The narrower contract is explicit, and no target conclusion is inferred here.

## Analytic attack and verification evidence

### Probability space, quotient, and overlap subtraction

The complement operation on vertex-bit assignments is fixed-point-free, preserves the cut-label set, and has two-element orbits. Thus its \(2^{C-1}\) quotient classes are equiprobable under the actual product law. Every \(G_z\) retains precisely the seven labels in the nonzero part of the kernel of \(a\mapsto a\cdot z\). The event \(D_\varepsilon\subseteq Q_z\) says exactly that every retained edge has equal endpoint bits; this is equivalent to constancy on each of its connected components, including isolated vertices. Its quotient set consequently has exactly \(2^{c_z-1}\) elements. Taking the union over all fifteen nonzero normals counts the complement of the event in the contract, so \(p=1-U/2^{C-1}\) has the correct direction and normalization.

The zero quotient class is in every set \(S_z\); the empty cut is therefore correctly included in the union. Each singleton class \(e_v\) is nonzero, and distinct vertices give distinct singleton quotient classes because \(C>2\). Its multiplicity in the union sum is exactly the number \(t_v\) of hyperplanes in which that vertex is isolated. After first removing the repeated zero class, subtracting \(t_v-1\) for a singleton with \(t_v>0\) removes exactly its excess count, never its last occurrence. The subtraction does not affect any other nonzero class. If \(m\) singleton classes occur, the resulting bound is

\[
U\le 1+\sum_{z\ne0}(2^{c_z-1}-1)-T+m
\le 1+C+\sum_{z\ne0}(2^{c_z-1}-1-i_z).
\]

The second inequality follows from \(m\le C\), in the safe direction. Extra overlaps among nonsingleton classes only improve the bound. No independence among the fifteen events is assumed.

### Rank classification and exceptional hyperplanes

For positive component ranks \(r_h\), simplicity bounds each component's edge count by \(\binom{r_h+1}{2}\). Combining ranks increases this bound by the nonnegative product of the combined ranks. Hence seven edges force total rank at least four; the upper bound is the smaller of seven and \(C-1\).

The partitions of rank four are exactly \(4\), \(3+1\), \(2+2\), \(2+1+1\), and \(1+1+1+1\). Their maximum edge counts are \(10,7,6,5,4\). Thus the only two possible component types have either a five-vertex component with seven edges, or a \(K_4\) component and a separate edge. The numbers of isolated vertices are exactly \(C-5\) and \(C-6\), respectively. This covers the disconnected exceptional type explicitly.

The six distinct labels of a fixed \(K_4\), if contained in a linear hyperplane, span dimension three: dimension at most two has only three nonzero vectors. Their span therefore determines that hyperplane uniquely. Over \(\mathbb F_2\), a nonzero normal is uniquely determined by its kernel. Consequently exceptional hyperplanes inject into actual copies of \(K_4\) in the original graph, proving \(b\le k_4(G)\) without a label transformation or a graph-isomorphism assumption.

### Compression: possible loss or collision of cliques

The main transformation risk is a lost clique whose purported image collides with a surviving clique or another image. That risk is resolved by the specific move in the candidate. For adjacent \(u,v\), every transferred edge \(vw\) has \(w\notin N(u)\cup\{u\}\). Thus every new edge \(uw\) was absent, the move preserves simplicity and edge count, and \(uv\) remains. Replacing a removed edge in any old path by \(v,u,w\) proves preservation of connectivity.

A destroyed \(K_4\) contains \(v\) and a transferred neighbor \(w\). It cannot contain \(u\), since \(uw\) was absent. Replacing \(v\) by \(u\) creates a clique because each of the other three vertices is either an existing neighbor of \(u\) or a transferred neighbor. The other three vertices determine the destroyed clique uniquely, so this map is injective. Every image contains at least one newly added edge, and hence was not an old clique at all; in particular it cannot be a surviving old clique. The number of copies of \(K_4\) cannot decrease.

When \(u\) is not universal, connectedness supplies a shortest path from \(u\) to a nonneighbor, whose first two edges supply an eligible \(v\) and a nonempty transfer set. Its degree strictly increases. The process terminates at a universal vertex with the same vertex and edge counts. Removing that vertex leaves \(q=16-C\) edges, and

\[
k_4(G)\le k_4(G^*)=k_4(J)+k_3(J).
\]

This transformation is used only for an unlabelled clique upper bound. It asserts neither a monotonicity of \(p\) nor any transported labelling.

### The residual graphs with seven, eight, or nine edges

A subgraph of a graph with at most nine edges cannot have minimum degree at least four: such a simple graph has at least five vertices and at least ten edges. Successive deletions of vertices of degree at most three are therefore available, including in disconnected residual graphs with isolates. If \(J\) has no \(K_4\), a degree-three deletion destroys at most two triangles; otherwise its three neighbors form a triangle, yielding a \(K_4\). Degree-two deletions destroy at most one triangle, and lower-degree deletions destroy none. These contributions are individually at most two thirds of the respective deleted edge counts. Each triangle and each edge is deleted once, so the resulting bound is \(k_3(J)\le\lfloor2q/3\rfloor\).

If \(J\) has a \(K_4\) on \(W\), exactly \(s=q-6\in\{1,2,3\}\) edges are not internal to \(W\). Every triangle outside \(W\) uses at least two such edges. A specified pair of distinct edges is in at most one triangle, so selecting two such edges from each triangle gives the injection needed for \(k_3(J)\le4+\binom{s}{2}\). Any further \(K_4\) using at most two vertices of \(W\) needs at least five outside edges and is impossible. One using three vertices of \(W\) needs three outside edges; when these are available, all three fix the unique possible additional clique. Thus \(k_4(J)\le1+\mathbf1_{\{s=3\}}\). The resulting combined bounds, with the order of \(q\) and \(C\) tracked explicitly, are

| \(C\) | \(q\) | No-\(K_4\) bound for \(k_3(J)+k_4(J)\) | Bound when a \(K_4\) exists | Final \(k_4(G)\) bound |
|---|---|---|---|---|
| \(7\) | \(9\) | \(6\) | \(9\) | \(9\) |
| \(8\) | \(8\) | \(5\) | \(6\) | \(6\) |
| \(9\) | \(7\) | \(4\) | \(5\) | \(5\) |

### Nine-vertex incidence and degree constraints

For a vertex of degree \(d\), isolation in \(G_z\) is exactly the system \(\ell(e)\cdot z=1\) on its incident edges. Connectivity ensures \(d\ge1\), so zero is never a solution and the count over all \(\mathbb F_2^4\) equals the desired nonzero-normal count. Distinctness of the incident labels gives counts eight for \(d=1\) and four for \(d=2\). If \(d\ge3\) and their span has dimension at least three, a consistent system has at most two solutions. If the span has dimension at most two, there must be exactly three labels, forming the three nonzero vectors of a two-dimensional space; their sum is zero but the sum of their three required right-hand sides is one. This last system is inconsistent. Accordingly,

\[
T\le 18+6n_1+2n_2.
\]

The deletion arguments use original degrees, and deleting a set removes at most their sum even when the set has internal edges. This proves the lower bound on the surviving edge count in the needed direction. Four leaves would leave at least eleven edges on five vertices, so \(n_1\le3\). The stated tests for \((n_1,n_2)=(3,\ge2),(2,\ge3),(1,\ge5)\) would respectively leave at least eight edges on four vertices, seven on four vertices, and four on three vertices, all impossible in a simple graph. Thus the respective bounds on \(T\) for \(n_1=0,1,2,3\) are \(36,32,34,38\), proving \(T\le38\).

For nine vertices, a rank-four subgraph contributes four isolated vertices, or three if exceptional. Therefore \(4a-b\le T\), and \(b\le5\) implies \(4a\le43\), hence \(a\le10\). A rank-five subgraph has four components. If none were isolated, their sizes would be \(3,2,2,2\), permitting at most six edges. Its actual seven edges force an isolate, giving \(f_z\le6\). This is the only stronger-than-nonnegativity isolate assertion needed beyond the rank-four classification, and it is proved with actual component sizes.

### Final arithmetic and complete contracted coverage

For seven vertices, the rank-four values of \(f_z\) are one and two, while all higher ranks give at most one. Thus \(\sum f_z\le15+b\le24\) and \(U\le32\).

For eight vertices, the rank-four values are four and five, while all higher ranks give at most three. Thus \(\sum f_z\le60+b\le66\) and \(U\le75\).

For nine vertices, the rank-four values are eleven and twelve, while all higher ranks give at most six. Hence

\[
\sum f_z\le11(a-b)+12b+6(15-a)=90+5a+b\le145,
\]

and \(U\le155\). The normalized complementary probabilities are exactly

\[
1-\frac{32}{64}=\frac12,\qquad
1-\frac{75}{128}=\frac{53}{128},\qquad
1-\frac{155}{256}=\frac{101}{256}.
\]

Every rank permitted by seven edges and the relevant vertex count is addressed. No enumeration, generic-position assumption, or unproved extremal theorem is used.

## Item-by-item checklist disposition

Each disposition below is relative to this exact auxiliary contract. An item outside that contract is identified explicitly; this does not certify its satisfaction in a future assembly of the full target.

| ID | Disposition and evidence |
|---|---|
| AC-001 | Satisfied in scope: the candidate proves a graph probability bound and explicitly claims no partition optimum or refutation of the target. |
| AC-002 | Satisfied in scope: all \(2^C\) assignments for each of \(C=7,8,9\) are represented by the exact two-to-one quotient. All fifteen nonzero frequency labels are retained. Sixteen token-score rows and thirty oriented tokens are outside this contract; no claim about them is made. |
| AC-003 | Satisfied: every \(S_z\) is a subset of the same global quotient assignment space. The union bound with overlap subtraction uses shared assignments and makes no restriction-independence assumption. |
| AC-004 | Satisfied in scope: every nonzero normal is included, and every \(G_z\) is a spanning subgraph on the original vertex set. No inherited vertex identity is merged or split. |
| AC-005 | Not applicable: neither sharpness nor catalogue membership is used. |
| AC-006 | Satisfied in scope: simplicity excludes loops and hence identical endpoints. The graph contract explicitly restricts to simple graphs; it does not purport to prove a token-partition reduction covering arbitrary parallel edges. |
| AC-007 | Satisfied within the hypotheses: disconnected hyperplane subgraphs, isolated vertices, and arbitrary allowed degrees are covered. The original graph is required connected and simple. Parallel edges and a disconnected original graph are excluded by the contract, rather than silently omitted from a claimed larger theorem. |
| AC-008 | Satisfied: union overcounting is reduced only by verified excess multiplicities; replacing \(m\) by \(C\) increases the upper bound; compression only increases the bounded clique count; complementing the union count reverses to the required lower probability bound. |
| AC-009 | Satisfied where relevant: each kernel restriction has seven edges and all fifteen normals are counted. The local score \(161/32\), incidence averaging of token scores, and the target slack are not used. |
| AC-010 | Satisfied: complementing all bits preserves cut support and gives exactly two-element orbits. Compression is not presented as a symmetry of labelled graphs or of the probability. No orbit completeness claim appears. |
| AC-011 | Satisfied: the proof gives explicit upper bounds on union size through component ranks, clique counts, and degrees. No target-equivalent compatibility lemma is assumed. |
| AC-012 | Satisfied: all counts and inequalities are exact and analytic; all graphs and bijective labellings in the finite contract are covered without finite-sample evidence. |
| AC-013 | Not applicable: this is a proof of an auxiliary inequality, not a refutation of the target. |
| AC-014 | Not applicable: no equality conclusion for the optimum or infinite-game consequence is claimed. |
| AC-015 | Satisfied: the contract names no promoted dependency and the candidate proves its auxiliary assertions internally. Its source-manifest reference is not used as a mathematical premise; no such reference was followed. |
| AC-016 | Separate-stage limitation: no reconstruction brief is an authorized input to this hostile audit, and none was read. Its hint count and leakage must be certified by the designated leakage record; this audit does not certify them. |
| AC-017 | Satisfied in scope: all-zero and all-one assignments are explicitly included in the union; singleton assignments have exact, possibly zero, multiplicities. No positive statewise incompatibility is asserted. Token-activation states are outside this graph contract. |
| AC-018 | Not applicable: no deficit-plus-incidence-slack identity or target-equivalent quantitative assertion is invoked. |
| AC-019 | Not applicable: no activation-space weight enumerator or code-coordinate erasure is used. |
| AC-020 | Not applicable: no exponent extraction, polynomial summation, or decoding average is used. |
| AC-021 | Not applicable to the contracted probability: it depends only on edge labels and cuts, with no endpoint constant-term orientation or sharpness conclusion. Such orientation independence is not asserted for token scores or catalogues. |
| AC-022 | Not applicable as a universal forbidden-pattern claim: none is made. The original graph domain is explicitly restricted to the three specified vertex counts, connectivity, and simplicity. |
| AC-023 | Satisfied: the full independent fair-bit law is used to obtain a uniform quotient. It is never replaced by pairwise independence or covariance data. |
| AC-024 | Satisfied: the argument does not coarsen classes or assume score monotonicity. Its distinct graph-edge compression has an explicit injective proof for the only quantity claimed monotone, \(k_4\). |
| AC-025 | Not applicable: no Fourier width, endpoint-sign difference, or token-score normalization appears. The probability normalization \(2^{C-1}\) is independently checked above. |
| AC-026 | Satisfied in scope: the proof bounds the actual union of global assignment subsets. It infers no common maximizer from pairwise compatibility. |
| AC-027 | Not applicable: there are no circuit packings, transversals, or state-dependent packing weights. |
| AC-028 | Not applicable: no local partitions are glued and no transitivity is inferred from patch compatibility. |
| AC-029 | Not applicable: there is no endpoint-parity polynomial or basis-only identity test. The binary systems used for isolation are explicitly linear in \(z\), with consistency handled. |
| AC-030 | Not applicable: no component-averaging reduction or sharp leaf occurs. Compression is confined to clique counts. |
| AC-031 | Satisfied where analogous counting risks arise: image injectivity in the clique compression and exact quotient sizes are proved. No saturation of Fourier range bounds or endpoint-orientation consistency is asserted. |
| AC-032 | Not applicable: no uniqueness of an affine eight-set inside a cut support is used. The only uniqueness claim concerns the linear span of six distinct labels of a \(K_4\), proved directly by dimension. |
| AC-033 | Satisfied in scope: no sharp-template connectivity claim is made. The disconnected rank-four possibility \(K_4\) plus an edge is explicitly retained as exceptional. |
| AC-034 | Satisfied: no unlabelled isomorphism is promoted to a frequency transport. The unique-hyperplane argument uses the actual six labels; the unlabelled compression is used only to bound their graph's clique count. |
| AC-035 | Not applicable: no first-level coefficient realization, prescribed means, or total-variation contraction appears. |
| AC-036 | Not applicable: no local score threshold or higher-than-five catalogue is used. |
| AC-037 | Satisfied in scope: every restricted graph is spanning and isolates are counted explicitly. Actual nontrivial component types determine the rank-four isolate counts; the nine-vertex rank-five assertion has its own capacity proof. The argument does not assert that all original vertices survive as nonempty local token classes. |
| AC-038 | Satisfied for the visible contract: it contains only graph objects, hypotheses, final probability bounds, assignment conventions, and the absence of promoted dependencies. It does not transmit the internal compression, singleton-overlap, degree, or rank case analysis through acceptance conditions. The unseen reconstruction brief remains outside this audit's certification. |

## Verdict limits and record integrity

The analytic review found no omitted contracted case, incorrect inequality direction, failure of the probability law, compression collision, quantitative gap, or circular dependency. No computation or external source was needed. The verdict is bound to the exact hashes above and to checklist revision `AC-0009`; later mathematical edits require a new candidate version and a fresh cadence, and later checklist additions require the prescribed supplement.

The candidate remains **candidate** until its separately required leakage check, independent reconstruction, comparison, and any checklist supplement all pass. This auxiliary theorem alone is not a resolution of the fixed hat-problem target.
