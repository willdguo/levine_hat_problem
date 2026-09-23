# Candidate proof — `INC-SPARSE-SHORT-CYCLES-001` v1

Status: **candidate**.

This version claims precisely the theorem in `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`. It has no promoted dependencies. All ingredients used in the argument are proved below. Its source provenance and exact external input hashes are recorded in `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/INPUT_MANIFEST_v1.md`.

## Statement

Let \(G=(W,E)\) be a finite loopless multigraph with no isolated vertices, exactly fifteen edges, and at least fourteen distinct unordered endpoint pairs. Let \(\kappa\) be its number of connected components, assume \(q=|W|-\kappa\geq10\), and let \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\) be an arbitrary bijection. The bits \((e_w)_{w\in W}\) are independent and uniform in \(\mathbb F_2\). Define
\[
D(e)=\{\lambda(uv):uv\in E,\ e_u\ne e_v\},
\qquad
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}
\quad(z\ne0).
\]
We prove
\[
\Pr\!\left(\text{for every }z\ne0,\ D(e)\not\subseteq Q_z\right)
\geq\frac{13}{32}.
\]
All arithmetic within \(\mathbb F_2\) is modulo two.

## Cycle-space dimension

For any finite loopless multigraph \(K\), its binary cycle space \(\mathcal C(K)\subseteq\mathbb F_2^{E(K)}\) consists of the edge indicators that have even degree at every vertex. Addition is symmetric difference of edge sets. This definition permits isolated vertices in auxiliary graphs. If \(m_K,n_K,k_K\) denote its edge, vertex, and connected-component counts, with isolated vertices counted as components, then
\[
\dim\mathcal C(K)=m_K-n_K+k_K.
\]
To prove this identity, take a spanning tree in every nontrivial connected component and combine them into a spanning forest, having \(n_K-k_K\) edges. For each edge outside the forest, its union with the unique forest path between its endpoints is an even edge set. This also applies to an edge parallel to a forest edge. Each resulting vector contains its own nonforest edge and no other nonforest edge, so these vectors are linearly independent. Subtracting suitable such vectors from any even edge set removes all nonforest edges. The remaining even edge set is supported on a forest and must be empty, because a nonempty forest has a vertex of degree one in one of its nontrivial components. Thus the constructed vectors form a basis, proving the identity.

For the given graph \(G\), put
\[
c=\dim\mathcal C(G)=15-q.
\]
Dimension is nonnegative, and \(q\geq10\), so \(0\leq c\leq5\).

## Even edge sets with at most three edges

For a simple graph \(K\) with cycle-space dimension \(s\), let \(T(K)\) be its number of triangles. We first prove
\[
T(K)\leq\frac{s(s+1)}2.
\]
For any fixed edge \(uv\), the triangles containing that edge correspond to the distinct common neighbors \(w\) of its endpoints. Their edge indicators are linearly independent in \(\mathcal C(K)\): the edge \(uw\) in the triangle corresponding to \(w\) occurs in no other triangle in this collection. Consequently any one edge is contained in at most \(s\) triangles.

Induct on \(s\). If \(s=0\), no triangle can occur, since its indicator would be a nonzero cycle-space vector. If \(s\geq1\) and \(K\) has no triangle, the asserted bound holds. Otherwise remove an edge of a triangle and retain all vertices. The other two edges of the triangle still connect its endpoints, so removing the edge does not increase the number of components. The dimension formula shows that the remaining graph has cycle-space dimension \(s-1\). At most \(s\) triangles were removed. Therefore induction gives
\[
T(K)\leq\frac{(s-1)s}{2}+s=\frac{s(s+1)}2.
\]
The proof covers disconnected simple graphs and isolated vertices.

Let \(B(G)\) be the number of nonzero vectors of \(\mathcal C(G)\) supported on at most three edges. A loopless graph has no even one-edge set. An even two-edge set consists exactly of two parallel edges: if their endpoints were not the same unordered pair, some endpoint would have odd degree. An even three-edge set is a triangle on three distinct vertices, with one edge chosen from each endpoint pair. Indeed its total degree is six, each participating vertex has positive even degree, and no vertex can have degree greater than three because there are only three edges and no loops. Thus every participating vertex has degree two and exactly three vertices participate. If their edge multiplicities between pairs are \(x,y,z\), their degree equations are \(x+y=x+z=y+z=2\), whence \(x=y=z=1\).

Since \(G\) has fifteen edges and at least fourteen endpoint pairs, it is either simple or has exactly one pair represented twice and all other pairs represented once. If it is simple, its nonzero even sets of size at most three are precisely its triangles. The preceding bound gives
\[
B(G)\leq\frac{c(c+1)}2.
\]
If one pair is doubled, delete one of its two edges to obtain a simple graph \(K\). Neither the vertex count nor the number of components changes, so \(K\) has cycle-space dimension \(s=c-1\), and \(c\geq1\). Let \(t\) be the number of triangles in \(K\) containing the edge on that pair. The independence argument for triangles through an edge gives \(t\leq s\). There is exactly one even two-edge set in \(G\). Every triangle of \(K\) avoiding the specified edge gives one even three-edge set in \(G\); every triangle of \(K\) using it gives two, one for each choice of the parallel edge. Thus
\[
B(G)=1+T(K)+t
\leq1+\frac{s(s+1)}2+s
=\frac{c(c+1)}2.
\]
The same bound therefore holds in both allowed graph cases.

## Incidence with hyperplanes

For \(z\in\mathbb F_2^4\setminus\{0\}\), define
\[
H_z=\{a\in\mathbb F_2^4:a\cdot z=0\},
\qquad
E_z=\{f\in E:\lambda(f)\in H_z\},
\qquad
G_z=(W,E_z).
\]
All original vertices are retained in \(G_z\), including those that become isolated. The linear functional \(a\mapsto a\cdot z\) is nonzero, so its kernel has dimension three and contains seven nonzero vectors. Bijectivity of \(\lambda\) therefore gives \(|E_z|=7\). Write \(k_z\) for the number of connected components of \(G_z\), including isolated vertices, and \(c_z=\dim\mathcal C(G_z)\).

The event \(D(e)\subseteq Q_z\) occurs exactly when every edge of \(E_z\) has equal endpoint bits. These equalities hold exactly when the bits are constant on each connected component of \(G_z\). There are \(2^{k_z}\) such assignments among the \(2^{|W|}\) equally likely assignments of the original vertex bits. Applying the dimension formula to \(G_z\) gives
\[
c_z=7-|W|+k_z,
\qquad
\Pr\bigl(D(e)\subseteq Q_z\bigr)=2^{k_z-|W|}=2^{-7+c_z}.
\]

For \(y\in\mathcal C(G)\), let \(r(y)\) be the dimension of the span of the labels of the edges in its support, and set \(r(0)=0\). The number of nonzero \(z\) such that every support label lies in \(H_z\) is
\[
2^{4-r(y)}-1.
\]
In fact those \(z\) are the nonzero elements of the orthogonal complement of that label span. The usual dot product on \(\mathbb F_2^4\) is nondegenerate, so the orthogonal complement has dimension \(4-r(y)\).

Extending indicators by zero identifies \(\mathcal C(G_z)\) with the vectors in \(\mathcal C(G)\) whose support labels all belong to \(H_z\). Counting the pairs \((z,y)\) with this property in two orders therefore yields
\[
\sum_{z\ne0}2^{c_z}
=\sum_{y\in\mathcal C(G)}\bigl(2^{4-r(y)}-1\bigr).
\]
The zero vector contributes fifteen to the right side. Every nonzero even edge set has at least two edges. Their labels are distinct nonzero vectors, and any two distinct nonzero vectors over \(\mathbb F_2\) are linearly independent. Hence \(r(y)\geq2\) whenever \(y\ne0\). If \(r(y)=2\), the support has at most three edges, because a two-dimensional binary subspace contains only three nonzero vectors and labels do not repeat. If \(r(y)\geq3\), then \(2^{4-r(y)}-1\leq1\). It follows that every nonzero \(y\) satisfies
\[
2^{4-r(y)}-1
\leq1+2\,\mathbf 1_{\{|\operatorname{supp}(y)|\leq3\}}.
\]
There are exactly \(2^c-1\) nonzero vectors in \(\mathcal C(G)\). Using the established bound on \(B(G)\) gives
\[
\sum_{z\ne0}2^{c_z}
\leq15+(2^c-1)+2B(G)
\leq14+2^c+c(c+1)
\leq14+32+30=76,
\]
where the last inequality follows from \(0\leq c\leq5\).

## Conclusion and domain checks

The union bound, requiring no independence between different hyperplane events, gives
\[
\Pr\!\left(\text{there exists }z\ne0\text{ such that }D(e)\subseteq Q_z\right)
\leq\sum_{z\ne0}2^{-7+c_z}
\leq\frac{76}{128}.
\]
Taking complements proves
\[
\Pr\!\left(\text{for every }z\ne0,\ D(e)\not\subseteq Q_z\right)
\geq1-\frac{76}{128}=\frac{13}{32}.
\]

All graph components use the original independent vertex bits; no independent resampling is performed for hyperplane restrictions. Retaining every original vertex accounts for absent local edges and local isolated vertices. Both the simple case and the unique doubled-pair case have been included. Vertex degrees, connected-component counts, and the labeling were arbitrary throughout. Empty cut supports are counted in each applicable subset event; overlaps between events are permitted by the union bound. The proof uses neither an orientation nor a score or sharpness condition, and makes no claim that equality is attained.
