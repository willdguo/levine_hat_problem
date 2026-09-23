# Exact comparison — `INC_SIMPLE_SMALL_v1`, record version 2

**Verdict: NONVALIDATING for the exact original candidate.** The reconstruction proves the same contract and its complete argument passes this comparator's mathematical check, but it bypasses central bridge-incidence and leaf-core completion steps of the candidate. It must enter a new candidate cadence to receive verification credit.

Status of mathematical assertions in this comparison: **candidate**. No claim is promoted. No unseen audit or leakage verdict is assumed.

This record supersedes the malformed serialization in `COMPARISON_v1.md`, which remains unchanged. The correction changes no mathematical finding or verdict.

## Exact input binding

- Candidate: `CANDIDATES/INC_SIMPLE_SMALL_v1/CANDIDATE_PROOF_v1.md`, SHA256 `54e3a2f7ca1310ffc489ddc9fc128844596479e1a859a5cbd36e8d85ecff3daa`.
- Contract: `CANDIDATES/INC_SIMPLE_SMALL_v1/CLAIM_CONTRACT_v1.md`, SHA256 `100b42bb813602d83bfc36205a7afbedd96c8cc24fbdb904e3ee518b6b6bbfc2`.
- Accepted brief supplied to this role: `CANDIDATES/INC_SIMPLE_SMALL_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `9a9e20b1ae7998eb03cb17bcd17f46b68e30ebb0240b95c8186b1cc0623ec607`.
- Reconstruction: `AUDITS/INC_SIMPLE_SMALL_v1/RECONSTRUCTION_v1.md`, SHA256 `bc3d4a8791f574c76feed1bf2102ab94b185d15597e01a83034805b02fe83bf0`.
- Comparator input manifest: `AUDITS/INC_SIMPLE_SMALL_v1/COMPARISON_INPUT_MANIFEST_v2.md`, SHA256 `cb56aa520c2eb29420a148c34923973323d1c84a0c16491e7602db03b29e8739`.

The input manifest records all seven actual input hashes and complete access details. All supplied hashes match. The producer manifests were read as inventories only; none of their references was followed. Promoted dependencies: none.

## Contract mapping

| Required element | Candidate | Reconstruction | Finding |
| --- | --- | --- | --- |
| Arbitrary finite connected simple graph with fifteen edges | \(G\), \(C\in\{7,8,9\}\) | \(G\), \(n\in\{7,8,9\}\) | Exact match with \(n=C\). |
| Every frequency bijection | Edge labels comprise \(\mathbb F_2^4\setminus\{0\}\) | Same labels; edge sets identified through the bijection | No extra label hypothesis or averaging. |
| Independent fair original vertex bits | Cut image of size \(2^{C-1}\), with two preimages per cut | Cut image \(K\) of size \(2^{n-1}\), with two preimages per cut | Same law. |
| Support event | Good if contained in some \(Q_z\), \(z\ne0\) | Covered under precisely the same test | Same event and complementary probability. |
| Empty support | Included in every good subspace | Included in every covered subspace | Counted once in the union. |
| Local subgraph identity | \(H_z\) includes zero; its seven nonzero labels select edges; all vertices retained | \(H_z\) denotes the seven nonzero labels; all vertices retained | Same edge set and rank; no mathematical mismatch. |
| Required outputs | \(p\ge3/8,25/64,93/256\), respectively | \(p\ge25/64,13/32,47/128\), respectively, explicitly implying the contract | All three required implications proved, with stronger estimates. |
| Promoted dependencies | None | None | No changed dependency. |
| Scope | Standalone cut-support theorem | Same standalone theorem | Neither claims to resolve the fixed hat-problem target. |

All graph and label quantifiers are universal in both arguments. No none-sharp assumption, score assumption, external enumeration, or local probabilistic independence is inserted.

The candidate's \(n_4,J,g\) correspond to the reconstruction's \(m,t,N\). The candidate's \(K\) denotes a clique count, while the reconstruction's \(K\) denotes the cut space; below the clique count is written \(k_4(G)\).

## Mathematical correctness check of the complete reconstruction

No mathematical computation was used.

1. **Original law and local cut spaces.** Connectedness gives exactly two assignments per global cut. A cut belongs to \(K_z\) precisely when its assignments are constant on each component of the spanning graph \(G_z\). Therefore
   \[
   |K_z|=2^{c_z-1}=2^{n-r_z-1}.
   \]
   Isolated vertices and disconnected local subgraphs are included in \(c_z\). No change of the original probability law occurs.

2. **Clique induction.** The displayed function \(F\) is nondecreasing and superadditive on sums at most nine. The listed pairs with both terms at least three exhaust the contributing pairs. Smaller arguments contribute zero, and repeated pairwise superadditivity covers all summands. At a cut vertex, the smaller connected induced pieces partition the edges, have additive cycle ranks, and contain every clique in exactly one piece. Without a cut vertex, a graph on at least three vertices has minimum degree at least two and remains connected after deleting any vertex. Minimum degree at least five forces at least six vertices and cycle rank at least ten. For the remaining possible minimum degrees \(d\in\{2,3,4\}\), deletion lowers cycle rank by \(d-1\) and loses at most \(\binom d3\) cliques. The table checks for degrees three and four hold at all their stated arguments; minimum degree three forces cycle rank at least three, and minimum degree four forces at least six. Degree two uses monotonicity. The induction covers the base cases and never uses a negative cycle rank. Thus the internal bounds \(k_4(G)\le9,6,5\) for \(n=7,8,9\) are justified.

3. **Rank and incidence.** For component ranks \(r_i\), the bound
   \[
   |E|\le\sum_i\binom{r_i+1}{2}\le\binom{1+\sum_i r_i}{2}
   \]
   proves that a simple seven-edge graph has rank at least four. The listed partitions of rank four are exhaustive. Only a connected five-vertex component, or a disjoint \(K_4\) and edge, can support seven edges. They have \(n-5\) and \(n-6\) isolated vertices. Six clique labels in a frequency hyperplane span that unique hyperplane, so \(t\le k_4(G)\). Counting the isolation incidences gives
   \[
   (n-5)m-t\le I
   \]
   with the correct direction.

4. **Degree isolation estimates.** One incident label gives eight normals with dot product one; two distinct nonzero labels are independent and give four. A consistent system prescribing one on at least three distinct labels has rank at least three: in rank two the three labels would be the three nonzero vectors, whose prescribed values contradict their sum relation. Thus degree at least three contributes at most two isolating hyperplanes. Connectedness excludes degree zero. Therefore
   \[
   I\le8u+4v+2(n-u-v)=2n+6u+2v.
   \]

5. **Union multiplicities.** One-edge supports are contained in eight affine halves and two-edge supports in four, for every label bijection. Subtracting the seven and three extra occurrences from the nonzero-element union bound leaves one occurrence of each such cut; other nonzero covered cuts retain at least one occurrence. Hence
   \[
   N\le15\cdot2^{n-6}-14+2^{n-6}m-7a_1-3a_2
   \]
   is valid, including the zero cut separately and without independence between local events.

6. **Distinct small cuts.** Leaf edges are distinct, since an edge joining two leaves would form a separate component. Each degree-two vertex gives its two incident edges as a cut. Two distinct vertices in a simple graph share at most their mutual incident edge, so these two-element supports cannot coincide. Different leaf pairs give different pairs of leaf edges. A collision between a degree-two cut and a leaf-pair cut would force a degree-two vertex joined exactly to those two leaves, giving a separate three-vertex component. Connectedness and \(n\ge7\) exclude it. Therefore the simultaneous lower bounds
   \[
   a_1\ge u,\qquad a_2\ge v+\binom u2
   \]
   are justified.

7. **Arithmetic and case exhaustion.** Combining the preceding estimates gives
   \[
   n=7:\quad N\le39-u-v-3\binom u2\le39.
   \]
   For eight vertices it gives
   \[
   N\le\frac{226}{3}+u-\frac v3-3\binom u2.
   \]
   The expression \(u-3\binom u2\) is at most one on nonnegative integers, so integrality gives \(N\le76\). For nine vertices containing a clique, its four vertices cannot have degree one or two; hence \(u+v\le5\) and
   \[
   N\le157+4u-3\binom u2\le162.
   \]
   The last variable expression is at most five, attained at \(u=2\). If there is no clique, \(t=0\) and \(u+v\le9\) instead give \(N\le151+4u-3\binom u2\le156\). The clique/no-clique division is exhaustive. The original cut-space sizes \(64,128,256\) give the displayed stronger probabilities and all contract inequalities.

This check found no mathematical defect, missing quantifier, unproved external premise, or unsupported calculation in the exact reconstruction. This finding does not give that new argument verifier-backed status.

## Mechanism comparison

Both arguments implement the accepted brief's broad hints: use the original cuts and frequency hyperplanes, elementary graph counting, and binary linear algebra. Both begin with hyperplane cut subspaces, the rank-four local-graph classification, and incidence counting through isolated vertices and cliques.

Their decisive final mechanisms differ:

| Candidate component | Reconstruction component | Comparison |
| --- | --- | --- |
| Section 3 supplies clique estimates indexed by vertex and edge counts. | An induction on cycle rank supplies a general clique bound, including a stronger nine-vertex estimate. | A new self-contained intermediate argument. |
| Sections 5, 6, and 9 sharpen isolation bounds by detailed degree cases and obtain particular bounds on the number of rank-four planes. | Uses a coarser isolation bound compensated by small-cut multiplicity corrections. | Does not reproduce those degree cases or their rank-four conclusions. |
| Sections 4, 7, and 8 constrain bridge incidence in rank-four hyperplanes and separate bridge-count cases. | Does not prove or use these bridge restrictions. | Bypasses a central part of the candidate. |
| Section 10 deletes the unique leaf bridge, adds a missing edge to the eight-vertex core with the deleted label, proves rank-four persistence, imports the eight-vertex bound, and corrects one bridge-cut multiplicity. | Makes no completion or rank transfer; corrects every leaf cut, degree-two cut, and leaf-pair cut in the original graph. | The decisive nine-vertex leaf-case step is replaced. |

In particular, the original candidate's final leaf case requires proving that its graph has at most eight rank-four frequency hyperplanes by the core-completion argument. The reconstruction neither proves that assertion nor uses it; it controls the good-cut union by the new two-edge-cut correction.

Thus matching the contract and satisfying the generic hints do not establish an independent reconstruction of the original candidate's central mechanism. The stronger final probabilities also do not validate the bypassed completion step. This conclusion does not depend on any unseen hostile-audit objection.

## Disposition

Keep this exact comparison verdict **NONVALIDATING**. It does not refute the theorem or show the original candidate false, but it must not advance the original candidate's status. Preserve the reconstruction as a new candidate argument and give it its own contract, brief, leakage check, hostile audit, reconstruction, and comparison if pursued. No promotion is made here.
