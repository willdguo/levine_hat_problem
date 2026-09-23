# Independent reconstruction — `INC_RANK_NINE_TREE_v1`

Status: **candidate**.

Claim contract: `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`.

Accepted brief: `CANDIDATES/INC_RANK_NINE_TREE_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `2297352d19951e4db385aca08548351c8a9614eb563bfaeb6abff2b408fc7420`.

Input manifest: `AUDITS/INC_RANK_NINE_TREE_v1/RECON_INPUT_MANIFEST_v1.md`.

This is an original proof-blind argument for the exact contract. The candidate proof has not been read, and this document makes no verdict about it. There are no promoted dependencies. All mathematical facts needed below are proved within this document. An exploratory finite calculation informed the search but is not used as a premise or certificate of any step.

## The universally quantified conclusion

Let \(W=\mathbb F_2^4\), and let \(G=(X,E)\) be any connected loopless multigraph with \(|X|=10\), \(|E|=15\), at least fourteen distinct unordered endpoint pairs, and a bijection \(\lambda:E\to W\setminus\{0\}\). For independent uniform bits \(\varepsilon\in\mathbb F_2^X\), let
\[
D_\varepsilon=\{\lambda(uv):uv\in E,\ \varepsilon_u+\varepsilon_v=1\}.
\]
For each nonzero \(z\in W\), let
\[
Q_z=\{a\in W:a\cdot z=1\}.
\]
We prove
\[
\Pr[D_\varepsilon\text{ is contained in no }Q_z]\ge \frac{201}{512}.
\]

Call a subset \(B\subseteq W\setminus\{0\}\) compatible when it is contained in at least one \(Q_z\). This definition includes the empty subset as compatible.

## Elementary facts about the frequency space

For nonzero \(z\), the functional \(a\mapsto a\cdot z\) is nonzero: a coordinate where \(z\) equals one supplies a vector where this functional equals one. Pairing every vector with its translate by such a vector shows that precisely half of \(W\) maps to one. Thus \(|Q_z|=8\), and \(0\notin Q_z\).

Two distinct nonzero vectors over \(\mathbb F_2\) are linearly independent. The dot product is nondegenerate by the preceding coordinate observation, so two independent vectors define two independent functionals. A pair of independent linear equations on the four-dimensional space has a two-dimensional kernel and every prescribed pair of right-hand sides has exactly four solutions. To justify the latter standard linear-algebra statement directly, extend the independent functionals to a basis of the dual space; the associated four-coordinate linear map is invertible, and fixing the first two coordinates leaves two free bits. Consequently, for distinct nonzero \(z,w\),
\[
|Q_z\cap Q_w|=4.
\]
The same argument shows that three independent linear equations have exactly two solutions for every prescribed triple of right-hand sides. We will also use the two-equation fact with the roles of frequencies and functionals interchanged.

## A bound for compatible subsets of nine frequencies

Let \(S\subseteq W\setminus\{0\}\) have exactly nine elements. Assume that \(S\) contains none of the fifteen sets \(Q_z\). We prove that at most \(311\) of its \(512\) subsets are compatible.

For every nonzero \(z\), put \(k_z=|S\cap Q_z|\), and let \(n_j\) be the number of such \(z\) for which \(k_z=j\). Inclusion-exclusion for cardinalities inside the fifteen-element set \(W\setminus\{0\}\) gives
\[
k_z\ge |S|+|Q_z|-15=2.
\]
Our assumption that \(Q_z\nsubseteq S\) gives \(k_z\le 7\). Hence
\[
\sum_{j=2}^7 n_j=15.
\]

There are precisely
\[
\sum_{j=0}^4\binom9j=1+9+36+84+126=256
\]
subsets of \(S\) of size at most four. We may count all of these as compatible for an upper bound. Any subset of size at least five can lie in at most one \(Q_z\), because distinct such sets intersect in only four vectors. A set \(S\cap Q_z\) of cardinality five contributes one subset of size at least five, a set of cardinality six contributes \(\binom65+\binom66=7\), and one of cardinality seven contributes \(\binom75+\binom76+\binom77=29\). No compatible subset has size eight or nine under the present assumption. Therefore, writing \(N(S)\) for the number of compatible subsets, we have
\[
N(S)\le 256+n_5+7n_6+29n_7. \tag{1}
\]

First suppose \(n_7=0\). For each fixed nonzero \(a\), there are eight nonzero \(z\) with \(a\cdot z=1\). For every ordered pair of distinct nonzero frequencies \(a,b\), there are four nonzero \(z\) with \(a\cdot z=b\cdot z=1\); none of the solutions is zero because the right-hand sides are one. Double-counting single frequencies and ordered distinct pairs within \(S\cap Q_z\) yields
\[
\sum_{z\ne0}k_z=9\cdot8=72,
\qquad
\sum_{z\ne0}k_z(k_z-1)=9\cdot8\cdot4=288.
\]
It follows that
\[
\sum_{z\ne0}(k_z-4)(k_z-5)
=288-8\cdot72+20\cdot15=12. \tag{2}
\]
For every integer \(k_z\) between two and six the summand is nonnegative; it equals two when \(k_z=6\). Thus \(n_6\le6\). Also \(n_5\le15-n_6\), so
\[
n_5+7n_6\le15+6n_6\le51.
\]
Equation (1) gives \(N(S)\le307\le311\) in this case.

Now suppose there is a nonzero \(z_0\) for which \(k_{z_0}=7\). There is a unique vector \(q\in Q_{z_0}\setminus S\) and there are exactly two distinct vectors \(r,s\in S\setminus Q_{z_0}\), so
\[
S=(Q_{z_0}\setminus\{q\})\cup\{r,s\}.
\]
The vectors \(r,s\) are distinct nonzero vectors in the kernel of \(a\mapsto a\cdot z_0\), and hence are independent. Their span lies in this kernel, whereas \(q\cdot z_0=1\). Therefore \(q,r,s\) are linearly independent.

For every nonzero \(z\ne z_0\), using \(|Q_z\cap Q_{z_0}|=4\) gives the exact identity
\[
k_z=4-\mathbf1_{q\cdot z=1}
+\mathbf1_{r\cdot z=1}+\mathbf1_{s\cdot z=1}. \tag{3}
\]
In particular \(k_z\le6\), so \(n_7=1\). Moreover, equality \(k_z=6\) in (3) is equivalent to the three equations
\[
q\cdot z=0,\qquad r\cdot z=1,\qquad s\cdot z=1.
\]
By the independence of \(q,r,s\), these equations have exactly two solutions in \(W\). Neither solution is zero because \(r\cdot z=1\); neither is \(z_0\) because \(r\cdot z_0=0\). Both are consequently counted among the indices of (3), proving \(n_6=2\). There are then at most \(15-1-2=12\) indices with \(k_z=5\). Substitution in (1) gives
\[
N(S)\le256+12+7\cdot2+29\cdot1=311.
\]
The two cases exhaust all possibilities, establishing the nine-frequency bound.

## Choosing a spanning tree to which that bound applies

Every finite connected graph admits a spanning tree: starting at any vertex, repeatedly add an edge from the reached vertex set to an unreached vertex, which exists by connectedness, until all vertices are reached. Each step adds one vertex and cannot create a cycle. Thus the resulting spanning tree \(T\) has nine edges. Its edges have nine distinct frequency labels because \(\lambda\) is injective.

If \(\lambda(T)\) contains no \(Q_z\), keep this tree. Otherwise, since each \(Q_z\) has eight elements, we have
\[
\lambda(T)=Q_{z_0}\cup\{p\}
\]
for some nonzero \(z_0\) and some \(p\notin Q_{z_0}\). Let \(e_p\) denote the tree edge with label \(p\).

There exists an edge \(f\in E\setminus T\) whose unordered endpoint pair differs from that of \(e_p\). Indeed, a tree has nine distinct unordered endpoint pairs: two parallel tree edges would form a cycle, equivalently would contradict the unique path property of a tree. If every edge outside \(T\) had the endpoint pair of \(e_p\), the entire graph would have only these nine pairs, contrary to the assumed fourteen or more.

Consider the unique path in \(T\) between the endpoints of \(f\). It cannot consist only of \(e_p\), because that would give the same unordered endpoint pair. The path is nonempty because the graph is loopless. Hence it contains a tree edge \(e_q\ne e_p\), whose label \(q\) lies in \(Q_{z_0}\). Deleting \(e_q\) separates \(T\) into two connected components; the endpoints of \(f\) lie in different components because their tree path contained \(e_q\). Consequently
\[
T'=(T\setminus\{e_q\})\cup\{f\}
\]
is again a spanning tree: \(f\) reconnects the two components and cannot create a cycle.

Write \(a=\lambda(f)\). Since every label of \(Q_{z_0}\) and the label \(p\) already occur on \(T\), injectivity of \(\lambda\) implies \(a\notin Q_{z_0}\cup\{p\}\). Thus
\[
\lambda(T')=(Q_{z_0}\setminus\{q\})\cup\{p,a\}.
\]
This label set contains only seven elements of \(Q_{z_0}\). For every other nonzero \(z\ne z_0\), it contains at most
\[
|Q_z\cap Q_{z_0}|+2=6
\]
elements of \(Q_z\). Since each \(Q_z\) has eight elements, \(\lambda(T')\) contains none of them. We have therefore exhibited a spanning tree whose nine labels form a set \(S\) meeting the hypothesis of the nine-frequency bound in every allowed graph, including graphs with parallel edges.

## Transferring the tree count to the required probability

Fix the spanning tree just obtained and fix any root vertex. For each of its nine edges \(uv\), define the crossing bit \(b_{uv}=\varepsilon_u+\varepsilon_v\). Every assignment of these nine crossing bits has exactly two preimages in \(\mathbb F_2^X\). To see this, choose the root bit arbitrarily in two ways; then move away from the root along the tree, setting each child's bit equal to its parent's bit plus the prescribed crossing bit of their connecting edge. The unique path property gives one and only one assignment for each root choice. This also proves that all assignments of crossing bits occur.

Uniform vertex bits therefore induce uniform independent crossing bits on the nine tree edges: each of their \(2^9=512\) patterns has probability \(2/2^{10}=1/512\). Since the tree labels are distinct, the random tree subset
\[
D^T_\varepsilon=\{\lambda(uv):uv\in T,\ b_{uv}=1\}
\]
is uniform over all subsets of its nine-element label set \(S\). At most \(311\) such subsets are compatible. Hence
\[
\Pr[D^T_\varepsilon\text{ is contained in no }Q_z]
\ge\frac{512-311}{512}=\frac{201}{512}.
\]
For every vertex-bit assignment, \(D^T_\varepsilon\subseteq D_\varepsilon\). If \(D_\varepsilon\) were contained in some \(Q_z\), its subset \(D^T_\varepsilon\) would also be contained in that same \(Q_z\). Taking the contrapositive proves the inclusion of events
\[
\{D^T_\varepsilon\text{ is contained in no }Q_z\}
\subseteq
\{D_\varepsilon\text{ is contained in no }Q_z\}.
\]
The desired probability inequality follows. In particular, the empty tree subset and the empty full cut are treated as compatible throughout and contribute nothing to these events.

## Dependency and mechanism declaration

The argument uses only the exact graph, bijective-label, and fair-bit hypotheses in the claim contract. It imposes no orientations, local score restrictions, restrictions on vertex degrees, or further assumptions about parallel edges. Its mechanism is the accepted brief's spanning-tree method: exchange an edge when necessary to obtain a nine-frequency set with no full \(Q_z\), count compatible subsets on that tree analytically, and transfer the resulting incompatibility probability to the full cut. Every frequency count is over all nonzero \(z\in\mathbb F_2^4\), and every probability count covers all \(2^{10}\) vertex-bit assignments. No computational output is required by this proof.
