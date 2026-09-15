# Exact comparison — version 2

This version changes only Markdown table serialization in the comparator record: cardinality bars are written with LaTeX commands. The version 1 record is preserved; its verdict and mathematical assessment are unchanged.

Status of mathematical assertions reviewed here: **candidate**. No claim is advanced by this record.

Version-bound verdict: **NONVALIDATING** for `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CANDIDATE_PROOF_v1.md`, version 1, SHA256 `7be9b2eac16792999c682cd65e77a18b68a44e01fa4f0cb7696887f3e487b0da`.

The reconstruction is a mathematically sound complete argument for the exact contract, with stronger intermediate final bounds in two cases. Nevertheless, it replaces the candidate's central clique-count proof by monotone graph compression and replaces two of its final incidence estimates. It therefore supplies another candidate proof, rather than an independent reconstruction validating this exact candidate's mechanism. The contract and external dependencies agree; the reason for this verdict is the substantive mechanism change, not a change of quantified claim or an identified mathematical counterexample.

## Exact inputs

Only these seven mathematical files were read. Paths named inside them were not followed.

| Input | Exact revision and SHA256 |
|---|---|
| `STATEMENT.md` | `S-0001`; `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CANDIDATE_PROOF_v1.md` | Version 1; `7be9b2eac16792999c682cd65e77a18b68a44e01fa4f0cb7696887f3e487b0da` |
| `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CLAIM_CONTRACT_v1.md` | Version 1; `a1220f614d7e11146e983256f13ce53e42d00f388a3e3501e3c9ffb0a6ce4f04` |
| `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/PREAUDIT_BRIEF_v1.md` | Version 1; `99987e2775c7caf7b690f9766feb51fc1984b27fafecd6fb91f4f319ebfd1f1d` |
| `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/INPUT_MANIFEST_v1.md` | Version 1; `cb37f6aa6697b251445fde3e444efa84fe4c53521a2f105e91ff0ef9191e56a0` |
| `AUDITS/INC_SIMPLE_SMALL_STARS_v1/RECONSTRUCTION_v1.md` | Version 1; `2b4df6d336013fa54a38cd510f68f7d2cb3a8420a7eb672dc9f410625fb85a75` |
| `AUDITS/INC_SIMPLE_SMALL_STARS_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md` | Version 1; `52cdbb479a01978d2e154f8de57d5aa0c0e49a1ed48cf23e5d7eb00a25d241dd` |

Promoted dependencies: none. No hostile-audit record was supplied or read. Accordingly this comparison does not assert that a previously identified disputed step was bypassed; it identifies the mechanism replacement directly from the two permitted proofs.

## Contract, objects, and hypothesis mapping

| Contract item | Candidate implementation | Reconstruction implementation and result |
|---|---|---|
| Every finite connected simple graph \(G=(B,E)\) | Theorem and Sections 1–5 | Sections 1–5 keep this complete domain. Connectedness is used by the compression and the positive-degree incidence argument. |
| \(C=\lvert B\rvert\in\{7,8,9\}\) and \(\lvert E\rvert=15\) | Theorem; each final case | Same vertex and edge counts; each case is covered separately. |
| Every bijection \(\ell:E\to\mathbb F_2^4\setminus\{0\}\) | Theorem; hyperplane and incidence counts | Identical labels and quantifier. No labeling equivalence or restricted representative set is introduced. |
| Independent fair bits on all vertices | Uniform distinct cuts, each with two preimages | Uniform bit assignments modulo the all-one vector, each class with two preimages. The original connected graph makes these classes correspond bijectively to the candidate's cuts. |
| \(D_\varepsilon\) and every nonzero \(z\) | Labeled cut and \(Q_z\) in the theorem | Same definitions through the contract. \(D_\varepsilon\subseteq Q_z\) is equivalent to componentwise constancy on the same \(G_z\). |
| Empty support is contained in every \(Q_z\) | Empty cut included in \(U\) | Zero quotient class included in every \(S_z\); the two constant assignments are covered. |
| Exact probability event | Candidate equation (1) | Reconstruction Section 1 gives the same \(p=1-U/2^{C-1}\). |
| \(C=7\): \(p\ge1/2\) | \(U\le32\) | \(U\le32\), giving exactly the same output. |
| \(C=8\): \(p\ge13/32\) | \(U\le76\) | \(U\le75\), giving \(p\ge53/128\ge13/32\). This strengthens an intermediate conclusion without changing the contract. |
| \(C=9\): \(p\ge47/128\) | \(U\le162\) | \(U\le155\), giving \(p\ge101/256\ge47/128\). This also implies the exact required output. |
| No token-score or full-target conclusion | Explicit final scope limitation | Explicit dependency and scope paragraph; no claim of resolving `STATEMENT.md`. |
| Promoted or external dependencies | None | None; all auxiliary mathematical assertions used are justified internally. |

There is a notation collision across documents that causes no mathematical mismatch: the candidate's \(N\) counts vertices whose singleton cuts occur, whereas the reconstruction's \(N\) denotes \(2^{C-1}\). The reconstruction replaces the former quantity by its upper bound \(C\), and never substitutes its own \(N\) for that vertex count. Its \(T\) is the candidate's \(I\), its \(t_v\) is the candidate's \(m_v\), and its \(k_4(G)\) is the candidate's \(K\).

## Analytic check of the entire reconstruction

### Section 1: probability, quotients, and repeated singletons

Addition of the all-one vector is a fixed-point-free involution on the vertex assignments, preserves every cut, and gives exactly \(2^{C-1}\) equiprobable classes. There are \(2^{c_z}\) assignments constant on the components of \(G_z\), hence \(2^{c_z-1}\) quotient classes. Bijectivity of the labels gives exactly seven edges in each \(G_z\). The singleton classes are nonzero and distinct because \(C\ge7\); membership in \(S_z\) is exactly isolation of their vertex. Removing \(t_v-1\) excess incidences for each occurring singleton removes no required first occurrence and does not count any one singleton twice. Thus the stated union bound, including its use of at most \(C\) occurring singleton classes, is valid. No independence among the fifteen events is assumed.

### Section 2: rank and the exceptional graph

The componentwise edge-capacity inequality gives at most six edges at graphic rank at most three. The upper bound of seven on rank follows from the seven-edge count; when \(C=7\), rank is additionally at most six because a nonempty spanning vertex set has a component. The rank-four partitions that can support seven edges are exactly \(4\) and \(3+1\). The latter must attain both component edge capacities and is exactly \(K_4\sqcup K_2\), with the remaining vertices isolated. Six distinct nonzero binary labels span at least a three-dimensional space. If a linear hyperplane contains them, that span is precisely the hyperplane and identifies it uniquely. Consequently \(b\le k_4(G)\) is valid for all allowed labels, including labels whose six-vector span has dimension four and hence admit no such hyperplane.

### Section 3: the new compression proof of the clique bound

The neighbor-moving operation is valid. If \(u\) is not universal, a shortest path to a nonneighbor supplies an adjacent \(v\) with a neighbor outside \(N(u)\cup\{u\}\). Every removed edge \(vw\) is replaced by an absent edge \(uw\). The edge \(uv\) remains, so any old connection using a removed edge has a replacement path through \(u\). Thus simplicity, edge count, vertex count, and connectedness persist, while \(\deg(u)\) strictly increases.

Every destroyed four-clique contains \(v\) and a moved neighbor, and cannot contain \(u\). Replacing \(v\) by \(u\) gives a clique because each of its other vertices is either already adjacent to \(u\) or receives a moved edge. This map is injective, and its images contain newly added edges, so they cannot be unchanged old cliques. Repetition terminates with a universal vertex and does not decrease the number of four-cliques. Labels need not be carried through this operation: it proves an unlabeled graph inequality, after which the argument returns to the original labeled graph.

Deleting the universal vertex leaves exactly \(q=16-C\) edges, and the clique count of the compressed graph is \(k_4(J)+k_3(J)\). If \(J\) has no four-clique, every nonempty subgraph has a vertex of degree at most three, since a simple graph of minimum degree four needs at least five vertices and ten edges. A degree-three deletion then loses at most two triangles; a degree-two deletion loses at most one. Both are at most two-thirds of the number of removed edges. Counting each triangle at its first deleted vertex gives \(k_3(J)\le2q/3\) without multiplicity error.

If \(J\) contains a four-clique on \(W\), there are \(s=q-6\le3\) edges not internal to \(W\). Every other triangle has at least two such edges, and two edges can belong together to at most one triangle; the stated pair injection is valid. Any other four-clique with one, two, or at least three vertices outside \(W\) needs respectively at least three, five, or six edges not internal to \(W\). Therefore another four-clique can occur only when \(s=3\), with one outside vertex and exactly its three edges into \(W\); there is at most one. This proves the reconstructed bounds \(k_4(G)\le9,6,5\) for \(C=7,8,9\).

### Section 4: the first two vertex counts

For \(C=7\), rank four gives \(f_z=1\) except for an exceptional hyperplane, where \(f_z=2\). Rank five gives \(f_z\le1\); rank six gives \(f_z=0\). Thus \(\sum f_z\le15+b\le24\) and \(U\le32\).

For \(C=8\), rank four gives \(f_z=4\) or \(5\), whereas ranks five through seven give respectively upper bounds \(3,1,0\). Hence \(\sum f_z\le60+b\le66\) and \(U\le75\). Both probability calculations have the correct denominators and inequality directions.

### Section 5: nine vertices and the incidence bound

For a vertex of degree one or two the incidence count is respectively eight or four, because distinct nonzero binary vectors are linearly independent in pairs. With at least three incident labels, either their span has dimension at least three, giving at most two solutions, or the labels are precisely the three nonzero vectors in a two-dimensional space, whose three equations with right-hand side one are inconsistent. Zero is never a solution, since connectedness gives positive degree. Thus \(T\le18+6n_1+2n_2\) is valid.

The five cases used to obtain \(T\le38\) exhaust the possible degree-one counts. Each vertex-deletion obstruction uses an upper bound on removed edges, so its inferred lower bound on remaining edges has the correct direction even when selected vertices are adjacent. The stated impossible residual edge counts are \(11>10\), \(8>6\), \(7>6\), and \(4>3\). The resulting upper bounds on \(T\) are \(36,32,34,38\), as written.

Rank-four isolated-vertex counts give \(4a-b\le T\), and \(b\le5\) then yields \(4a\le43\), hence the integral bound \(a\le10\). For rank five, a nine-vertex graph with four components and no isolated vertex has component sizes \(3,2,2,2\) and at most six edges, contradicting the seven-edge count. Thus \(f_z\le6\) at rank five. Ranks six and seven also satisfy that bound. Therefore \(\sum f_z\le90+5a+b\le145\), \(U\le155\), and \(p\ge101/256\). No omitted rank or degree case is needed to reach the required output.

These checks identify no mathematical failure in the reconstruction. They are analytic checks of the candidate-status argument, not a finite experiment or an independent-family audit.

## Central-step comparison and the nonvalidating boundary

The singleton correction, rank-four component classification, and uniqueness of the hyperplane containing a four-clique are the same mechanism in the two proofs. Candidate equation (3) becomes reconstruction equation (1) after using the upper bound \(C\) on the number of occurring singleton classes. The structural content of candidate equation (4) is also present.

The following replacements prevent this comparison from validating the exact candidate version:

1. **Clique-count mechanism.** Candidate Section 3 deletes vertices of current degree at most three, charges each lost four-clique at least two units of cycle rank, and proves \(2t\le16-C-\kappa(F)\). It then classifies terminal graphs of minimum degree four on five, six, or seven vertices, including all complement cases. Reconstruction Section 3 contains no such charging argument, terminal graph, or complement classification. It instead changes the original graph by moving neighbor edges until a universal vertex appears, proves a new injective clique-preservation assertion, and counts triangles and four-cliques in a residual graph with at most nine edges. This is a different extremal graph mechanism. The identity \(q=16-C\), which the reconstruction observes is the original cycle rank, does not reconstruct the candidate's cycle-rank decrease assertion or its terminal cases.

2. **Eight-vertex closure.** Candidate Sections 4–5 require \(I\le42\) and then use \(U\le46+N+(I+4K)/3\). The reconstruction does not establish that incidence bound or use that closure. Its direct bounds on \(f_z\) give \(U\le75\) without it.

3. **Nine-vertex closure.** Candidate Sections 4–5 require \(I\le37\), including the improvement in the degree-count case with three leaves and one degree-two vertex, and then use \(U\le106+N+I+2K\). The reconstruction proves only \(T\le38\) at that point, derives the integral bound \(a\le10\), and adds the separate fact that a rank-five hyperplane has an isolated vertex. These are sufficient for its stronger conclusion, but they do not reconstruct the candidate's sharper incidence lemma or its final substitution.

The accepted brief names singleton-vertex cuts, hyperplane ranks, isolated-vertex incidences, and cycle rank. The first three are implemented substantively by the reconstruction. Cycle rank appears through the residual edge count of its compression construction. At this broad vocabulary level the brief permits the new argument; it does not make monotone compression and the candidate's deletion-and-charge proof the same central mechanism. The required exact-version comparison cannot infer validation from the common clique bounds and final conclusion.

## Disposition

Retain the candidate, reconstruction, and this comparison without overwriting any frozen file. This exact comparison is **NONVALIDATING**. The root should treat the reconstruction as source material for a new immutable candidate package and its own complete cadence if it wishes to use that proof. A new proof-blind reconstruction of the current candidate would need to recover its cycle-rank charging mechanism and its incidence closure, rather than rely on the independent compression mechanism recorded here.

No promoted dependency is contradicted, no previously promoted version is retracted by this record, and no claim about the full fixed hat-problem statement is established. No mathematical computation, web access, child agent, or access to unallowlisted mathematical files occurred.
