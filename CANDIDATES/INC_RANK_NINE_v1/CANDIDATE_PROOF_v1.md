# A cut-support bound for ten-vertex graphs — `INC_RANK_NINE_v1`

Status: **candidate**. Promoted dependencies: none.

This is a self-contained candidate proof of `CLAIM_CONTRACT_v1.md`. Its source mechanism is Section 8 of `CANDIDATES/ALL_LOW_CONNECTED_v2/CANDIDATE_PROOF.md`; no statement in that source is admitted as a premise here.

## 1. The theorem and the two permitted multiplicity patterns

Let \(G=(X,E)\) be a connected loopless multigraph on ten vertices with fifteen edges, bijectively labelled by \(W\setminus\{0\}\), where \(W=\mathbb F_2^4\). Assume that the number of distinct unordered endpoint pairs is at least fourteen. Assign independent fair bits \(\varepsilon_x\) to the vertices. The cut word is
\[
\delta\varepsilon=(\varepsilon_u+\varepsilon_v)_{uv\in E}\in\mathbb F_2^E,
\]
and its label support is \(D_\varepsilon\). Put \(Q_z=\{a\in W:a\cdot z=1\}\) for \(z\ne0\). We prove
\[
\Pr[D_\varepsilon\text{ is contained in no }Q_z]\ge\frac{99}{256}.
\tag{1}
\]

There are only two possible multiplicity patterns. Either all fifteen unordered endpoint pairs are distinct, or exactly one pair occurs twice and every other pair occurs once. This follows because the sum over occurring pairs of multiplicity minus one is at most one. We call the latter two parallel edges the duplicate pair. Every edge-induced subgraph consequently has at most one duplicate pair and no triple edge. Vertices not incident with an edge of a subgraph are retained as isolated vertices when ranks are computed.

## 2. Graph rank, cycles, and bridges

For \(F\subseteq E\), let \(r(F)\) be the rank of its incidence columns over \(\mathbb F_2\), where the column for an edge \(uv\) has ones at \(u,v\). If the nontrivial connected components of the subgraph have respectively \(t_1,\ldots,t_k\) vertices, then
\[
r(F)=\sum_{i=1}^k(t_i-1).
\tag{2}
\]
To prove this, in each component all incidence columns have even coordinate sum, so their rank is at most \(t_i-1\). Choose a spanning tree in that component. Its columns are independent: in a nonempty subset of its edges, a leaf of a component of that subset has odd incidence. A spanning tree has \(t_i-1\) edges. Distinct components occupy disjoint coordinate sets, proving (2).

The binary cycle space \(Z(F)\) consists of edge subsets of \(F\) giving even degree at every vertex, identified with their characteristic words in \(\mathbb F_2^E\) and extended by zero outside \(F\). It is the kernel of the incidence map, and therefore
\[
\dim Z(F)=|F|-r(F),\qquad
Z(F_1)\cap Z(F_2)=Z(F_1\cap F_2).
\tag{3}
\]
The intersection identity follows directly from the support condition and the even-degree condition. Since \(G\) is connected,
\[
r(E)=9,\qquad \dim Z(E)=6.
\tag{4}
\]

An edge of a graph is a bridge if deleting it increases the number of connected components. An edge is a bridge exactly when it occurs in no vector of the binary cycle space. Indeed, if an edge is not a bridge, an alternate path between its endpoints together with that edge is a cycle, including a two-edge cycle for parallel edges. Conversely, for a bridge, the vertex set of one component after its deletion has exactly that one edge in its boundary. An even-degree edge subset has even boundary intersection with every vertex set, so it cannot contain that bridge.

In particular a global bridge remains a bridge in every subgraph containing it. Deleting \(s\) global bridges from any such subgraph decreases its incidence rank by exactly \(s\), by (2); this holds also when the deletion leaves isolated vertices. A global bridge cannot belong to a duplicate pair.

We will use the following bound on distinct endpoint pairs in any loopless graph of incidence rank \(r\):
\[
m\le\binom{r+1}{2}.
\tag{5}
\]
To prove it, replace parallel edges by single edges. For each nontrivial component put \(r_i=t_i-1\). Its number of distinct edges is at most \(\binom{r_i+1}{2}\). Also
\[
\binom{r+1}{2}-\sum_i\binom{r_i+1}{2}
=\sum_{i<j}r_i r_j\ge0,
\]
where \(r=\sum_i r_i\). Equality in (5), for \(r>0\), requires a single nontrivial component and every possible edge in it. Thus equality means a complete graph on \(r+1\) vertices, together with any isolated vertices.

Every three-edge subgraph of our graph has rank at least two: it has at least two distinct unordered pairs, and two distinct nonzero binary incidence columns are independent. Its cycle-space dimension is therefore at most one. A three-edge subgraph has a nonzero cycle precisely when it contains the duplicate pair or consists of the three edges of a simple triangle. For completeness, in the simple case an even nonempty subset cannot have one or two edges; if all three edges are even at every vertex, their total degree is six and every used vertex has degree at least two. Simplicity and the absence of loops then force exactly three vertices of degree two, a triangle.

## 3. Frequency hyperplanes and the good-cut count

For each nonzero \(z\in W\), let \(H_z=\{a\in W:a\cdot z=0\}\) and let \(E_{H_z}\) be the seven edges whose labels are the nonzero elements of \(H_z\). These are fifteen distinct hyperplanes: every three-dimensional subspace is the kernel of its unique nonzero binary linear functional. Write \(r_H=r(E_H)\) and \(Z_H=Z(E_H)\).

Two distinct hyperplanes intersect in a two-dimensional subspace, because their defining functionals are independent. Their common nonzero labels therefore form a three-point frequency line \(L\setminus\{0\}\). If three distinct hyperplanes contain the same two-dimensional subspace \(L\), the four labels of each hyperplane outside \(L\) are pairwise disjoint, since each pairwise intersection is \(L\).

The image \(B=\operatorname{im}\delta\) is the binary cut space. Since the kernel of \(\delta\) consists exactly of the two constant vertex assignments, it has dimension nine and the independent-bit law is uniform on its \(512\) elements. For each hyperplane define
\[
U_H=\{b\in B:b_e=0\text{ for every }e\in E_H\}.
\]
The map \(\varepsilon\mapsto(\delta\varepsilon)|_{E_H}\) has rank \(r_H\), since its matrix is the transpose of the incidence matrix on \(E_H\), whose row and column ranks agree by elementary row reduction. Its kernel has dimension \(10-r_H\). Passing to cut words identifies the two constant assignments, so
\[
|U_H|=2^{9-r_H}.
\tag{6}
\]

A support \(D_\varepsilon\) is contained in \(Q_z\) exactly when its cut word vanishes on \(E_{H_z}\). Call such a cut good and every other cut bad. As the zero cut belongs to all fifteen \(U_H\), the number \(N_{\mathrm{good}}\) of good cut words satisfies
\[
N_{\mathrm{good}}
\le 1+\sum_H\bigl(2^{9-r_H}-1\bigr).
\tag{7}
\]
No independence among these fifteen subspaces is assumed. It will suffice to prove \(N_{\mathrm{good}}\le314\).

## 4. The low-rank local graphs

Every \(r_H\) is at least three. A graph of rank at most two has at most three distinct endpoint pairs by (5), and thus at most four edges under our multiplicity restriction, fewer than the seven edges of \(E_H\).

If \(r_H=3\), its seven edges have exactly six distinct pairs, so equality in (5) forces the underlying simple graph to be \(K_4\). The seventh edge is the unique duplicate. Thus \(E_H\) consists of \(K_4\) with one edge doubled, together with isolated vertices. Its cycle space has dimension four, and all its edges belong to cycles. It contains no global bridge.

At most one hyperplane has rank three. If two did, both underlying \(K_4\) vertex sets would contain the endpoints of the unique duplicate pair. If their number of shared vertices were \(t\in\{2,3,4\}\), their common labelled edges would number \(\binom t2+1\), respectively \(2,4,7\). But distinct frequency hyperplanes have exactly three common labelled edges. This is a contradiction. Let \(n_3\in\{0,1\}\) and \(n_4\) count the hyperplanes of ranks three and four.

Call a frequency line cyclic in a hyperplane if its three corresponding edges have nonzero cycle space. We next prove that every rank-four hyperplane has at most four cyclic frequency lines.

First consider a rank-four local graph in which all seven edges are distinct unordered pairs. Ignoring isolated vertices, either it is connected on five vertices, or it is \(K_4\) together with \(K_2\). To verify the disconnected alternatives, partition the total rank four among positive component ranks. A split \(3+1\) allows at most \(6+1=7\) simple edges and equality forces \(K_4\) and \(K_2\). A split \(2+2\) allows at most six edges, and all other disconnected splits allow at most five. The graph \(K_4\) together with \(K_2\) has four triangles. In the connected five-vertex case the minimum degree is one or two, since the average degree is \(14/5<3\). Removing a degree-one vertex leaves at most the four triangles of a graph on four vertices. Removing a degree-two vertex leaves five edges on four vertices; such a graph is \(K_4\) missing one edge and has exactly two triangles, and the removed vertex belonged to at most one triangle. Hence the original graph has at most four triangles. By the three-edge cycle characterization, every cyclic frequency line here is a simple triangle, so there are at most four.

Now suppose both duplicate edges occur in a rank-four hyperplane. Its underlying simple graph has six edges and rank four. We claim that this underlying graph has at most two triangles. If it is disconnected, the split \(3+1\) leaves at most five edges in its four-vertex component and hence at most two triangles; the split \(2+2\) gives two three-vertex components and hence at most two triangles; every other disconnected split permits at most five edges and cannot occur. If it is connected, it has five vertices and minimum degree one or two. Removing a degree-one vertex leaves five edges on four vertices and hence at most two triangles. Removing a degree-two vertex leaves four edges on four vertices and hence at most one triangle, with at most one additional triangle through the removed vertex. The four-edge triangle bound follows because two distinct triangles on four vertices have a union of five edges. This proves the claim in all cases.

Each underlying triangle produces at most one frequency line: if it uses the doubled unordered pair, its two possible choices of label on that pair have different total label sums, so at most one choice can have sum zero; if it does not, there is only one choice. There is at most one frequency line containing both duplicate labels, namely the line whose third label is their sum. By the three-edge cycle characterization these exhaust the cyclic frequency lines. Their number is at most three and therefore at most four, as required.

## 5. Intersections of the rank-four cycle spaces

For a rank-four hyperplane \(H\), (3) gives \(\dim Z_H=3\). For distinct such hyperplanes, (3) and the three-edge rank bound show
\[
\dim(Z_H\cap Z_J)\le1.
\tag{8}
\]
If this intersection is zero, their sum has dimension six and equals \(Z(E)\). Their union has eleven labels. Every cycle vector then vanishes on the four edges outside that union, so all four of those edges are global bridges. Consequently, when there are at most three global bridges, every pair of rank-four hyperplanes intersects in a cyclic frequency line.

Three rank-four hyperplanes cannot share a frequency line. Suppose \(H_1,H_2,H_3\) did, with common subspace \(L\), and write \(Z_i=Z_{H_i}\). A vector in \(Z_1\cap(Z_2+Z_3)\) is supported in both \(E_{H_1}\) and \(E_{H_2}\cup E_{H_3}\). The pairwise-disjoint four-label parts outside \(L\) show that such a vector is supported on \(L\setminus\{0\}\). Conversely every even-edge vector supported on that line lies in this intersection, since it belongs to each \(Z_i\). Therefore this intersection is exactly the line's cycle space and has dimension at most one. The same argument holds with any index singled out. Thus
\[
\dim(Z_1+Z_2)\ge5,\qquad
\dim(Z_1+Z_2+Z_3)\ge5+3-1=7,
\]
contradicting (4).

It follows that if there are at most three global bridges, then \(n_4\le5\). Indeed, if any rank-four hyperplane \(H\) is fixed, every other one intersects it in a cyclic frequency line, no two can give the same line, and Section 4 gives at most four available lines. If there is no rank-four hyperplane the bound holds as well.

## 6. Restrictions imposed by global bridges

Let \(b\) be the number of global bridges. Then \(b\le5\). Otherwise delete six of them. The remaining graph has rank three, and it retains at least eight distinct unordered edges because the original graph had at least fourteen and no removed bridge was duplicated. This violates (5), which permits only six distinct edges at rank three.

A rank-four hyperplane contains at most one global bridge. If it contained two, deleting them would leave five edges of rank two. There can be at most three distinct edges and at most one duplicate at rank two, so there could be at most four edges, a contradiction.

We count the hyperplanes containing at most one of a prescribed set of four or five global bridges. Denote their distinct nonzero labels by \(a_1,\ldots,a_b\). For a normal \(z\), the hyperplane contains at most one bridge exactly when the pattern
\[
(a_1\cdot z,\ldots,a_b\cdot z)
\]
has weight at least \(b-1\). If these labels have linear rank \(s\), the pattern map has image dimension \(s\) and each image pattern has \(2^{4-s}\) normal preimages. Its image consists exactly of patterns satisfying every linear relation among the labels: containment in those equations is immediate, and equality follows because both spaces have dimension \(s\). Patterns of weight at least \(b-1\) here are nonzero, so none of their preimages is the zero normal.

If \(b=4\), the label rank is three or four; rank at most two cannot hold four distinct nonzero labels. At rank four, all patterns occur and exactly five have weight at least three. At rank three there is one relation, of length three or four, since distinct nonzero labels exclude shorter relations. If the relation has length three, a qualifying pattern must have weight three and its unique zero must be in that relation, giving three patterns and six normal preimages. The weight-four pattern fails the odd relation. If the relation has length four, only the weight-four pattern qualifies, giving two normal preimages. Thus at most six hyperplanes contain at most one of these four bridges. Moreover, six such hyperplanes can occur only when the bridge-label rank is three.

If \(b=5\), the label rank is again three or four. At rank four, there is one relation of length \(L\in\{3,4,5\}\). A pattern of weight at least four is either the all-one pattern or has one zero. If \(L\) is odd, the all-one pattern fails, while a pattern with one zero works exactly when that zero is in the relation, giving \(L\) patterns. If \(L=4\), the all-one pattern works and precisely one other pattern works, with its zero outside the relation. Thus there are at most five normals at rank four.

At rank three, regard the bridge labels as five of the seven nonzero points of their three-dimensional span \(T\). A nonzero functional on \(T\) is one at exactly four points, so weight at least four on the five labels means its entire four-point one-set lies among them. Its kernel must contain the two omitted nonzero points. These points are distinct and hence independent, and their span is the unique two-dimensional subspace that a functional's kernel could be. Exactly one nonzero functional on \(T\) has that kernel. It has two extensions to \(W\), so there are at most two qualifying normals. In either rank case, at most five hyperplanes contain at most one of the five bridges.

## 7. The case with no rank-three hyperplane

Assume \(n_3=0\). Every hyperplane not counted in \(n_4\) then has rank at least five. By (7),
\[
N_{\mathrm{good}}
\le1+31n_4+15(15-n_4)=226+16n_4.
\tag{9}
\]

If \(b\le3\), Section 5 gives \(n_4\le5\), so \(N_{\mathrm{good}}\le306\). If \(b=5\), Sections 6 and the fact that a rank-four hyperplane contains at most one bridge likewise give \(n_4\le5\) and the same bound.

It remains to handle \(b=4\). Section 6 gives \(n_4\le6\). If \(n_4\le5\), (9) again gives at most \(306\) good cuts. If \(n_4=6\), the four bridge labels have rank three. Let \(z_0\ne0\) annihilate their span. The hyperplane \(H_{z_0}\) contains all four bridges and three other labelled edges. Those three edges have rank at least two by Section 2. Deleting the four global bridges lowers the local rank by four, so
\[
r_{H_{z_0}}\ge6.
\]
In particular this hyperplane is not among the six rank-four hyperplanes. Its contribution to the nonzero-good-cut bound in (7) is at most \(2^{9-6}-1=7\), instead of the bound \(15\) used in (9). This saves eight and yields
\[
N_{\mathrm{good}}
\le1+6\cdot31+9\cdot15-8=314.
\tag{10}
\]
The cases \(b\le3\), \(b=4\), and \(b=5\) exhaust Section 6's bridge bound. Thus (10) holds whenever \(n_3=0\).

## 8. The exceptional rank-three hyperplane

Assume \(n_3=1\), and denote this hyperplane by \(H_*\). Its cycle space has dimension four and it contains no global bridge, by Section 4. If \(H\) is any rank-four hyperplane, its cycle space has dimension three. Both spaces are contained in the six-dimensional global cycle space, so their intersection has dimension at least one. It is supported on their three common labels and has dimension at most one by Section 2. Hence the intersection has dimension exactly one, and
\[
Z_{H_*}+Z_H=Z(E).
\tag{11}
\]
As in Section 5, all four edges outside \(E_{H_*}\cup E_H\) are global bridges. In particular, the existence of any rank-four hyperplane requires \(b\ge4\).

If \(b=4\), these four outside edges are exactly all the bridges. Every rank-four hyperplane therefore avoids all four bridges, as does \(H_*\). Four distinct nonzero labels have rank at least three. The all-one dot-product equations on those labels are consistent, because the normal of \(H_*\) satisfies them, and consequently have at most two solutions in \(W\). These solutions are nonzero. One is the normal of \(H_*\), leaving at most one rank-four hyperplane. Thus \(n_4\le1\) in this case.

Suppose \(b=5\), and write \(z_*\) for the normal of \(H_*\). All five bridge labels lie in the affine eight-set \(Q_{z_*}\), because \(H_*\) contains no bridge. Their linear span has dimension four: if it had dimension at most three, the nonzero functional \(a\mapsto a\cdot z_*\) on that span could take the value one on at most four of its elements, whereas it takes that value on five distinct labels. Thus \(H_*\) is the unique hyperplane avoiding all five bridges, since their full-rank all-one equations have only one solution.

The set \(Q_{z_*}\) is a three-dimensional affine space. Exactly three of its eight label points are not bridges. Any hyperplane \(H\ne H_*\) meets \(Q_{z_*}\) in an affine plane of four points: the two different nonzero defining functionals are independent, so their prescribed values impose two independent equations on \(W\). If \(H\) has rank four, it contains at most one bridge by Section 6. Its four-point intersection with \(Q_{z_*}\) must therefore contain all three nonbridge points.

Three distinct points in an affine space over \(\mathbb F_2\) determine a unique affine plane. Indeed, after translating one of them to zero, the other two are distinct nonzero vectors and hence linearly independent; their span has dimension two. Hence there is at most one possible intersection \(H\cap Q_{z_*}\) for a rank-four hyperplane.

There is at most one ambient linear hyperplane giving that intersection. If normals \(z,z'\) give the same zero set on \(Q_{z_*}\), their binary-valued functions agree everywhere on \(Q_{z_*}\), both being zero on that set and one on its complement. Their difference consequently vanishes on \(Q_{z_*}\). This affine set spans \(W\): its differences span \(H_*\), and any one of its points is outside \(H_*\). Thus the two linear functionals agree on \(W\), and \(z=z'\). We have proved \(n_4\le1\) also when \(b=5\).

When \(b<4\), (11) gives \(n_4=0\). There are no other bridge counts by Section 6. Altogether, if \(n_3=1\), there is one rank-three hyperplane, at most one rank-four hyperplane, and every remaining hyperplane has rank at least five. Equation (7) then gives
\[
N_{\mathrm{good}}
\le1+63+31+13\cdot15=290.
\tag{12}
\]
If there is no rank-four hyperplane, replacing its displayed bound \(31\) by \(15\) only strengthens this inequality.

## 9. Conclusion and scope

Sections 7 and 8 cover both possible values of \(n_3\), all possible bridge counts, both permitted multiplicity patterns, all original vertices, and all frequency label bijections. Equations (10) and (12) imply that at most \(314\) of the \(512\) uniformly distributed cut words are good. Therefore
\[
\Pr[D_\varepsilon\text{ is contained in no }Q_z]
\ge\frac{512-314}{512}
=\frac{198}{512}
=\frac{99}{256},
\]
which proves the theorem stated in the claim contract.

No local-score condition, endpoint orientation, independence between local restrictions, graph classification by enumeration, or external mathematical result is used. This package claims only the stated combinatorial theorem; its status remains **candidate** until the required version-bound verification cadence is completed.
