# Exact comparison — `INC_RANK_NINE_v1`, comparison `v1`

**Verdict: NONVALIDATING — a different decisive mechanism requires a new candidate and its own cadence.**

Mathematical-output status: **candidate**. The reconstruction's proof of the contracted theorem is mathematically complete on the authorized proof-only inputs, but this comparison does not validate the original candidate. No defect in the original candidate is asserted by this mechanism verdict, and no previous verification outcome is inferred.

## Exact version binding

This comparison binds only to:

- Candidate: `CANDIDATES/INC_RANK_NINE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `a5832f054d7fa2c03acda0153f3ab19568296c3b6e9ebd55ec2b5a9345c5dd39`.
- Reconstruction: `AUDITS/INC_RANK_NINE_v1/RECONSTRUCTION_v1.md`, SHA256 `44c5efd570d25c79e98d19ca52c0467a113f30d735842507645896d6129f79c5`.
- Contract: `CANDIDATES/INC_RANK_NINE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `ded9b44f64a8f4d5f7a4febd9ceffbd0ac584f81a0624aab5c0b1d256df461b9`.
- Accepted reconstruction brief as supplied in the assignment: `CANDIDATES/INC_RANK_NINE_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `4c9990f4ccb34926377f85dbeb0e0f33a3d6bee2ac023cdeb647791970c81ad1`.

All seven actual input hashes and the complete input accounting are in `COMPARISON_INPUT_MANIFEST_v1.md`. Promoted dependencies are empty for both arguments. References to other proofs or exploratory evidence were not followed.

## Contract and object mapping

| Requirement | Candidate implementation | Reconstruction implementation | Finding |
| --- | --- | --- | --- |
| Arbitrary connected loopless multigraph | Sections 1–2 retain the given graph and its incidence spaces. | The exact-theorem paragraph and tree lemma retain the given graph. | Same quantified object; the tree is only an auxiliary subgraph. |
| Exactly ten vertices and fifteen edges | Global incidence rank is \(9\), with cycle-space dimension \(6\). | Spanning trees have nine edges; deleting eight bridges leaves nine components and seven edges. | Same hypotheses, used in different ways. |
| At least fourteen distinct unordered endpoint pairs | Section 1 derives at most one duplicate pair; later local-rank arguments use this restriction. | The tree lemma derives at most nine distinct pairs under its contrary assumption, contradicting the hypothesis. | No additional simplicity assumption or forbidden parallel-edge assumption. |
| Every label bijection onto \(W\setminus\{0\}\), with \(W=\mathbb F_2^4\) | Hyperplane subgraphs are determined by the given labels. | The labels of the chosen spanning tree form a nine-element set; arbitrary label geometry is handled by the counting lemma. | Same universal range. |
| Distinct parallel edges remain distinct | The possible duplicate pair is explicitly retained. | Tree exchanges explicitly allow a cycle of length two, and label injectivity is retained. | Matched. |
| One independent fair vertex bit at each original vertex | Uniform distribution on the \(512\) full cut words follows from the two constant assignments in the kernel. | Every tree-edge bit assignment has exactly two original vertex-bit preimages. | Same original probability law; no replacement by independently sampled local restrictions. |
| The same support \(D_\varepsilon\) | Full cut support in the label space. | Full cut support; \(R_\varepsilon=D_\varepsilon\cap\lambda(T)\) is a relaxation used only for an upper bound. | The random object is not silently changed. |
| All nonzero normals \(z\) and their sets \(Q_z\) | Union over all fifteen hyperplanes. | Compatibility means containment in at least one of all fifteen \(Q_z\). | Same existential complement of the target event. |
| Empty support convention | The zero cut belongs to every \(U_H\) and is counted once in the union bound. | The empty subset is explicitly compatible and included in the counting lemma. | Matched. |
| No local hat-score or orientation conditions | Neither is used. | Neither is used. | Matched; the contract remains a modular graph theorem. |
| No promoted dependencies | Basic graph and frequency facts are proved internally. | Counting and tree lemmas are proved internally; optional computation is expressly unused. | No dependency substitution. |
| Required universal conclusion | The good-cut count is at most \(314\), giving bad probability at least \(198/512=99/256\). | Compatible tree subsets number at most \(311\), giving bad probability at least \(201/512\), and hence \(99/256\). | The requested conclusion follows with unchanged hypotheses. The stronger intermediate constant alone is not a reason for nonvalidation. |

The claim contract is narrower than the full campaign target in `STATEMENT.md`: both arguments concern this graph theorem. Neither proof purports to establish the full hat-problem conjecture in this package, and this comparison does not introduce that additional output requirement.

## Complete mathematical check of the reconstruction

### Its frequency counting lemma

For distinct nonzero \(z,w\), the two defining linear functionals are independent, so \(Q_z\cap Q_w\) has exactly four elements. These elements are all nonzero because each satisfies an equation with right-hand side one.

For a nine-element set \(S\), the reconstruction correctly classifies compatible subsets through size four. Distinct nonzero one- and two-element sets impose independent equations. A triple is dependent exactly when its sum is zero, and that odd dependency is exactly the inconsistency. Four distinct nonzero vectors have rank at least three; if no dependent triple is present, their only possible dependence has size four and is consistent with the all-one prescribed values. Two distinct zero-sum triples cannot lie in a four-element set, since two shared elements would force equality of the triples. Each zero-sum triple has six extensions within \(S\). Thus the compatible count through size four is exactly
\[
1+9+36+(84-l)+(126-6l)=256-7l.
\]

Any compatible subset of size at least five spans \(W\): in a subspace of dimension at most three a nonzero restricted functional is one on at most four elements, and a zero restricted functional is one nowhere. A spanning subset determines its compatible normal uniquely. With no complete \(Q_z\) inside \(S\), this gives the exact count
\[
N(S)=256-7l+n_5+7n_6+29n_7.
\]
There are no omitted compatible subsets of size eight or nine under the lemma's hypothesis.

There cannot be two seven-point intersections, since they would have at least five common points within \(S\), contrary to the four-point intersection formula. If there is one, write \(S=(Q\setminus\{p\})\cup\{a,b\}\) as in the reconstruction. The two vectors \(a,b\) are distinct nonzero vectors in the kernel defining \(Q\), and \(p\) is outside it, so these three vectors are independent. Any other halfspace with six points in \(S\) must contain \(a,b\) and all four of its intersection points with \(Q\), and must exclude \(p\). Its normal consequently satisfies three independent prescribed equations. There are exactly two possible solutions, yielding \(n_6\le2\). Together with \(n_5\le14-n_6\) and \(l\ge0\), the claimed estimate \(N(S)\le311\) follows.

If there is no seven-point intersection, each pair of distinct nonzero elements of \(S\) belongs to four halfspaces. Hence
\[
\sum_j n_j\binom j2=144,
\]
which implies \(n_6\le9\). For each \(a\in S\), the other fourteen allowable nonzero vectors partition into seven pairs \(\{b,b+a\}\). Among the other eight points of \(S\), one such pair is fully present. Each point therefore belongs to a zero-sum triple. Counting incidences gives \(3l\ge9\). The remaining estimates \(n_5\le15-n_6\) and \(l\ge3\) give
\[
N(S)\le250+6n_6\le304\le311.
\]
Both cases are exhaustive and all directions of the estimates are correct. No experiment or external finite classification is needed.

### Its spanning-tree lemma

Two distinct full halfspaces have union of size twelve, so at most one can lie inside a nine-label spanning tree. The reconstruction proves exchange connectivity: adding an edge from the target tree creates one cycle, with an edge outside that target tree available for deletion. Each exchange increases the overlap. This proof is valid for loopless multigraphs, including parallel edges.

Under the contrary assumption that every tree contains a halfspace, two adjacent trees have a ten-edge union and therefore cannot contain different full halfspaces. Exchange connectivity makes the assigned halfspace constant over every spanning tree. Its eight edges then belong to every spanning tree, so each is a bridge: deleting any nonbridge would leave a connected graph and hence a tree avoiding that edge.

Deleting all eight selected bridges increases the number of components from one to nine. Each selected bridge remains a bridge after the preceding deletions, because deletions cannot create an alternate path. On ten vertices with nine components, precisely one component has two vertices and the rest are singletons. The seven remaining edges, with loops forbidden, must all lie on the sole pair in that two-vertex component. The original graph therefore had at most eight distinct deleted pairs plus that one remaining pair, contradicting at least fourteen distinct pairs. This establishes the tree lemma for every graph and bijection in the contract.

### Its probability step

The tree lemma supplies \(S\) satisfying every hypothesis of the counting lemma. The root-bit reconstruction establishes exactly two equally likely vertex assignments for each assignment of the nine tree-edge bits. Therefore the tree support is uniform on the \(512\) subsets of \(S\), including the empty subset. The inclusion of events
\[
\{D_\varepsilon\text{ is compatible}\}
\subseteq
\{D_\varepsilon\cap S\text{ is compatible}\}
\]
has the correct direction and does not assert a converse. The probability bound and complementation consequently give the stated \(201/512\) estimate and then the exact contract. The proof does not assume independence between any pair of hyperplane restrictions.

On this complete inspection, the reconstruction is a complete self-contained argument for the contract. This mathematical correctness finding is not promotion, and it does not remove the mechanism requirement below.

## Decisive mechanism comparison

The candidate's central argument is a count of the actual full cut-space subspaces \(U_H\). Its equation (7) uses
\[
N_{\mathrm{good}}\le1+\sum_H(2^{9-r_H}-1).
\]
Its decisive work is to constrain the ranks \(r_H\) using local cycle spaces: classify rank-three hyperplanes, bound cyclic lines in rank-four hyperplanes, control intersections of their cycle spaces, and split by the global bridge count. In particular, Sections 5–8 handle the rank-four intersection obstruction, the exceptional four-bridge case that yields \(314\), and coexistence with a rank-three hyperplane.

The reconstruction does not derive any of those local-rank constraints. It neither reconstructs the cycle-space intersection argument nor reproduces the candidate's estimate on the union using \(r_H\). Instead, its decisive mechanism is:

1. Prove that some spanning tree's labels avoid a complete halfspace, by exchange connectivity and the impossibility of eight prescribed bridges.
2. Count compatible subsets of that nine-element label set by their sizes and zero-sum triples.
3. Enlarge the good event by forgetting all cut bits outside the tree.

Thus the reconstruction bypasses the candidate's central local-rank compatibility step rather than supplying an independent derivation of it. These are different proof mechanisms, even though they share the graph-cut event, elementary cycles, and bridges.

The accepted brief's first hint is reflected only in part: the reconstruction uses cut coordinates and individual exchange cycles, rather than the candidate's binary cycle-space dimension calculations. The second hint is stated correctly in the application section, but hyperplane-induced graph ranks do no work in the reconstruction's decisive count. The third hint has a broad thematic match through the bridge contradiction and a remaining rank-one graph, but it does not implement the candidate's low-rank hyperplane method for bounding the union. General vocabulary or the correct identical theorem cannot bridge this mechanism difference under the assigned comparison rule.

## Disposition

The exact pair receives **NONVALIDATING** because of the mechanism change, not because the reconstruction changes the probability law, misses a hypothesis, uses an inadmissible premise, or has an identified mathematical gap.

Preserve both exact versions. The reconstruction can be frozen as a new candidate, optionally contracting its stronger \(201/512\) conclusion, with its own pre-audit brief, leakage check, hostile audit, proof-blind reconstruction, comparison, and any required supplements. That new cadence is necessary before its proof can acquire verifier-backed or promoted status. This record supplies no advance of either current claim beyond **candidate**.
