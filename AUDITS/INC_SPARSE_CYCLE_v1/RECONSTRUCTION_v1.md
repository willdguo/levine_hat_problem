# Independent reconstruction — `INC-SPARSE-CYCLE-001` v1

Status: **candidate**.

This is an original argument for the exact claim contract in `CANDIDATES/INC_SPARSE_CYCLE_v1/CLAIM_CONTRACT_v1.md`, using the mechanism permitted by `CANDIDATES/INC_SPARSE_CYCLE_v1/PREAUDIT_BRIEF_v1.md`. It is not an assessment of the unseen candidate proof. Its exact external input manifest is `AUDITS/INC_SPARSE_CYCLE_v1/RECON_INPUT_MANIFEST_v1.md`. It has no promoted dependencies and uses no computation or external source.

## Claim reconstructed

Let \(G=(W,E)\) be a finite loopless multigraph without isolated vertices and with \(|E|=15\). Suppose at least fourteen different unordered endpoint pairs occur. Let \(\kappa\) be its number of connected components, suppose \(q=|W|-\kappa\geq10\), and let \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\) be any bijection. For independent uniform bits \((e_w)_{w\in W}\), put
\[
D(e)=\{\lambda(uv):uv\in E,\ e_u\ne e_v\},
\qquad
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}\quad(z\ne0).
\]
Then
\[
\Pr\bigl(D(e)\not\subseteq Q_z\text{ for every }z\ne0\bigr)
\geq\frac{13}{32}\geq\frac{25}{64}.
\]
The stronger intermediate numerical bound does not add a hypothesis or restrict the labeling.

## Binary cycle space conventions and dimension

For any finite loopless multigraph \(K\), write \(\mathcal C(K)\subseteq\mathbb F_2^{E(K)}\) for the set of edge indicators having even degree at every vertex. Addition is symmetric difference of edge sets. Isolated vertices are permitted for this auxiliary definition. If \(n_K,m_K,k_K\) are its vertex, edge, and component counts, including isolated components, then
\[
\dim\mathcal C(K)=m_K-n_K+k_K.
\]
Here is an elementary justification applicable also to parallel edges. Choose a spanning tree in every nontrivial component, forming a spanning forest with \(n_K-k_K\) edges. Each edge outside this forest together with the unique forest path between its endpoints gives an even edge set. Each such set contains its own nonforest edge and no other nonforest edge, so these sets are linearly independent. Given any even edge set, subtract the corresponding sets to remove all its nonforest edges. The remaining even edge set is supported on a forest and must be empty: a nonempty subforest has a leaf of degree one. This proves that those sets are a basis and proves the formula.

Apply this to \(G\) and write
\[
c=\dim\mathcal C(G)=15-q.
\]
Consequently \(0\leq c\leq5\).

## A bound for even edge sets of size at most three

First let \(K\) be a simple graph of cycle-space dimension \(s\). Let \(T(K)\) count its triangles. We prove
\[
T(K)\leq\frac{s(s+1)}2.
\]
For a fixed edge \(uv\), every triangle containing it has the form \(uvw\) with a different common neighbor \(w\). These triangles are linearly independent in \(\mathcal C(K)\): the edge \(uw\) for one such neighbor occurs in no other triangle of this collection. Therefore the number of triangles containing any fixed edge is at most \(s\).

We now induct on \(s\). When \(s=0\), no triangle exists because a triangle would be a nonzero cycle-space element. For \(s\geq1\), if no triangle exists the bound holds. Otherwise choose an edge in a triangle and delete that edge while retaining all vertices. Because that edge lies in a cycle, its deletion preserves the number of components. The dimension formula gives cycle-space dimension \(s-1\) for the new graph. At most \(s\) triangles were deleted, by the preceding independence argument. The induction hypothesis yields
\[
T(K)\leq\frac{(s-1)s}{2}+s=\frac{s(s+1)}2.
\]
This proof allows disconnected simple graphs and isolated vertices.

Let \(B(G)\) be the number of nonzero vectors in \(\mathcal C(G)\) with support size at most three. In a loopless multigraph no single edge is even. An even two-edge set is precisely a pair of parallel edges. An even three-edge set is precisely a triangle on three distinct vertices, with one chosen edge on each of its three endpoint pairs. To justify the last assertion, such a set has total degree six, all positive degrees are even, and the absence of loops implies no vertex has degree larger than three. Thus every participating vertex has degree two, there are exactly three participating vertices, and the edges form a triangle.

The endpoint-pair hypothesis implies exactly two possibilities: \(G\) is simple, or one endpoint pair occurs twice and every other pair occurs once. In the simple case all the sets counted by \(B(G)\) are triangles, so the bound already proved gives
\[
B(G)\leq\frac{c(c+1)}2.
\]
In the second case delete one of the two parallel edges, and call the resulting simple graph \(K\). Its vertex and component counts are the same as those of \(G\), so its cycle-space dimension is \(s=c-1\), and \(c\geq1\). Let \(t\) count triangles of \(K\) containing the formerly doubled endpoint pair. The edgewise independence argument above gives \(t\leq s\). The original graph has one even two-edge set. Its even three-edge sets are counted by \(T(K)+t\), because each triangle using that pair has two choices for its edge there and all other triangles have one. Hence
\[
B(G)=1+T(K)+t
\leq1+\frac{s(s+1)}2+s
=\frac{c(c+1)}2.
\]
We have therefore proved this same short-support bound in every allowed graph case.

## Incidence with frequency hyperplanes

For \(z\in\mathbb F_2^4\setminus\{0\}\), let
\[
H_z=\{a\in\mathbb F_2^4:a\cdot z=0\},
\qquad
E_z=\{f\in E:\lambda(f)\in H_z\},
\]
and let \(G_z=(W,E_z)\), retaining all vertices including any that become isolated. Because \(\lambda\) is a bijection and a three-dimensional subspace has seven nonzero vectors, \(|E_z|=7\). Put \(c_z=\dim\mathcal C(G_z)\).

The event \(D(e)\subseteq Q_z\) says exactly that every edge of \(G_z\) has equal bits at its endpoints. Equivalently, the bits are constant on each connected component of \(G_z\). If \(k_z\) denotes that graph's component count, including isolated vertices, this event has probability \(2^{k_z-|W|}\), using the original independent vertex bits. The cycle-space dimension formula gives
\[
c_z=7-|W|+k_z,
\qquad
\Pr(D(e)\subseteq Q_z)=2^{-7+c_z}.
\]
No independence between events for different \(z\) is asserted or needed.

For \(y\in\mathcal C(G)\), let \(r(y)\) be the dimension of the span in \(\mathbb F_2^4\) of the labels of the edges in its support; set \(r(0)=0\). The number of nonzero vectors \(z\) whose \(H_z\) contains all these labels is
\[
2^{4-r(y)}-1.
\]
Indeed these vectors are exactly the nonzero members of the orthogonal complement of their span. The dot product is nondegenerate, so that complement has dimension \(4-r(y)\).

Extending an edge indicator by zero identifies \(\mathcal C(G_z)\) with the vectors of \(\mathcal C(G)\) whose support labels lie in \(H_z\). Counting the same pairs \((z,y)\) in two orders therefore gives the exact identity
\[
\sum_{z\ne0}2^{c_z}
=\sum_{y\in\mathcal C(G)}\bigl(2^{4-r(y)}-1\bigr).
\]
The zero vector contributes fifteen. Every nonzero \(y\) has at least two support edges because the graph is loopless. Their labels are distinct nonzero vectors, so any two are linearly independent over \(\mathbb F_2\); hence \(r(y)\geq2\). If \(r(y)=2\), its support has at most three edges because a two-dimensional binary subspace has only three nonzero vectors. If \(r(y)\geq3\), its contribution to the displayed incidence sum is at most one. Thus, for every nonzero \(y\),
\[
2^{4-r(y)}-1
\leq 1+2\,\mathbf1_{\{|\operatorname{supp}(y)|\leq3\}}.
\]
There are \(2^c-1\) nonzero vectors in the cycle space. The short-support bound proves
\[
\sum_{z\ne0}2^{c_z}
\leq15+(2^c-1)+2B(G)
\leq14+2^c+c(c+1)
\leq14+32+30=76,
\]
where the last inequality uses \(0\leq c\leq5\).

## Probability conclusion

The union bound and the incidence estimate give
\[
\Pr\bigl(D(e)\subseteq Q_z\text{ for at least one }z\ne0\bigr)
\leq\sum_{z\ne0}2^{-7+c_z}
\leq\frac{76}{128}.
\]
Taking the complement gives
\[
\Pr\bigl(D(e)\not\subseteq Q_z\text{ for every }z\ne0\bigr)
\geq1-\frac{76}{128}
=\frac{13}{32}
=\frac{26}{64}
\geq\frac{25}{64},
\]
which is the required universal conclusion.

## Scope and dependency accounting

All graph components use the original independent vertex bits. Restriction graphs retain all vertices, so absent local edges and newly isolated vertices are accounted for in the probability formula. The simple case, the possible unique doubled pair, arbitrary degrees, disconnected graphs, and every allowed labeling appear explicitly in the proof. Empty cut supports are included in every event to which they belong; using a union bound remains valid despite these overlaps. No assumption about orientation, score, sharpness, or equality is used. There are no external or promoted dependencies: the cycle-space dimension, triangle estimate, incidence identity, and probability bound were all proved here from the stated definitions.
