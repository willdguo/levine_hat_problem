# Candidate proof — `INC-SMALL-PAIRCUTS-001`, version 1

Status: **candidate**. Every theorem, auxiliary assertion, and conclusion in this file has status **candidate**. Promoted dependencies: none. This is a new proof-authoring version; it carries no verification status from its source reconstruction.

## Exact claim

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be any finite connected simple graph with \(15\) edges and \(C\in\{7,8,9\}\) vertices. Let \(\ell:E\to V\setminus\{0\}\) be any bijection. For independent uniform vertex bits \(\varepsilon_v\in\mathbb F_2\), set
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\},
\qquad Q_z=\{a\in V:a\cdot z=1\}\quad(z\ne0),
\]
and let \(p(G,\ell)\) be the probability that there is no \(z\ne0\) with \(D_\varepsilon\subseteq Q_z\). Then
\[
\begin{aligned}
C=7&\implies p(G,\ell)\ge\frac12,\\
C=8&\implies p(G,\ell)\ge\frac{53}{128},\\
C=9&\implies p(G,\ell)\ge\frac{110}{256}.
\end{aligned}
\]
All original vertex-bit assignments are included, including the two constant assignments. The empty support is contained in every \(Q_z\).

## 1. Original vertex bits, cuts, and hyperplane witnesses

For \(S\subseteq B\), let \(\delta_G(S)\) be the set of edges with exactly one endpoint in \(S\). An original bit assignment has the cut \(\delta_G(S)\) for \(S=\{v:\varepsilon_v=1\}\). Equality of two cuts satisfies
\[
\delta_G(S)=\delta_G(T)
\quad\Longleftrightarrow\quad
\delta_G(S\mathbin\triangle T)=\varnothing.
\]
Indeed, for each edge, its indicator of membership in the right-hand cut is the sum modulo two of its indicators in the two left-hand cuts. Connectedness of \(G\) implies that a subset has empty edge boundary exactly when it is \(\varnothing\) or \(B\). Thus
\[
\delta_G(S)=\delta_G(T)
\quad\Longleftrightarrow\quad
T=S\ \text{or}\ T=B\setminus S.
\]
There are exactly \(2^{C-1}\) distinct cuts, each produced by exactly two of the \(2^C\) uniformly distributed original bit assignments. Bijectivity of \(\ell\) means that distinct edge cuts also have distinct label supports.

Call a cut good if its label support is contained in at least one \(Q_z\), and denote the number of good cuts by \(U\). The empty cut is good. The preceding multiplicity count gives
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\tag{1}
\]

For each \(z\ne0\), define
\[
H_z=\{a\in V:a\cdot z=0\},\qquad
G_z=(B,\{e\in E:\ell(e)\in H_z\}).
\]
The nonzero linear functional \(a\mapsto a\cdot z\) has a three-dimensional kernel, so \(H_z\) has seven nonzero vectors. Consequently \(G_z\) has exactly seven edges. Retain every vertex of \(B\), including vertices that are isolated in \(G_z\). Write \(c_z\) for its number of connected components, \(i_z\) for its number of isolated vertices, and \(j_z\) for its number of components having two vertices.

Let \(\mathcal U_z\) be the family of cuts with label support contained in \(Q_z\). Such a cut has no edge in \(G_z\), so its defining set \(S\) has to be a union of connected components of \(G_z\). Conversely every such union has this property. There are \(2^{c_z}\) unions, and complementary unions give the same cut. Connectedness of the original graph shows that these are the only repetitions. Hence
\[
|\mathcal U_z|=2^{c_z-1},\qquad
U=\left|\bigcup_{z\ne0}\mathcal U_z\right|.
\]
This counts a union of events under the common original vertex bits; no independence between different hyperplanes is assumed.

A singleton cut \(\delta_G(\{v\})\) belongs to \(\mathcal U_z\) exactly when \(v\) is isolated in \(G_z\). A two-vertex cut \(\delta_G(\{v,w\})\) belongs to \(\mathcal U_z\) exactly when \(\{v,w\}\) is a union of components of \(G_z\). That occurs exactly when both vertices are isolated or when they together form a component of order two. Thus the respective numbers of singleton and two-vertex cuts in \(\mathcal U_z\) are
\[
i_z\quad\text{and}\quad\binom{i_z}{2}+j_z.
\]
Since \(C\ge7\), distinct subsets of size at most two are neither equal nor complementary. All the singleton and two-vertex cuts are therefore distinct from each other and from the empty cut.

We first charge the empty cut and all globally possible singleton cuts once, and then apply a union bound to the remaining cuts in each \(\mathcal U_z\). The result is
\[
U\le1+C+\sum_{z\ne0}\bigl(2^{c_z-1}-1-i_z\bigr).
\tag{2}
\]
Alternatively charge the empty cut, all singleton cuts, and all two-vertex cuts globally, obtaining
\[
U\le1+C+\binom C2+
\sum_{z\ne0}\left(2^{c_z-1}-1-i_z-\binom{i_z}{2}-j_z\right).
\tag{3}
\]
These are upper bounds even if some globally charged cuts are not good. Their sums count the cuts outside the specified global families; any repetition between different \(z\) only increases the upper bound.

## 2. Components of a simple seven-edge graph

Consider a simple graph with seven edges, retaining any isolated vertices. If its nontrivial components have orders \(n_1,\ldots,n_k\), set
\[
r_i=n_i-1,\qquad r=\sum_{i=1}^k r_i.
\]
Each \(r_i\) is a positive integer, and \(r\) equals the total number of vertices minus the total number of components. Simplicity implies
\[
7\le\sum_{i=1}^k\binom{r_i+1}{2}\le\binom{r+1}{2}.
\]
For the second inequality the difference of the last two expressions is \(\sum_{i<j}r_ir_j\), which is nonnegative. If \(r\le3\), the last expression is at most six, a contradiction. Hence \(r\ge4\).

When \(r=4\), the partitions of four into positive component ranks are \((4)\), \((3,1)\), \((2,2)\), \((2,1,1)\), and \((1,1,1,1)\). The last three permit at most six, five, and four edges, respectively, so they cannot occur. The remaining possibilities are exactly:

- Type A: one connected nontrivial component on five vertices containing seven edges, with all other vertices isolated.
- Type B: a component \(K_4\) and a component \(K_2\), with all other vertices isolated.

For Type B the component edge capacities sum to seven, so both components must be complete.

In particular, for every \(G_z\) we have \(c_z\le C-4\). Set \(b_z=1\) if \(G_z\) is Type B and \(b_z=0\) otherwise, and put \(b=\sum_{z\ne0}b_z\).

Each Type B hyperplane specifies its unique four-vertex complete component, a copy of \(K_4\) in \(G\). Its six labels belong to \(H_z\). These are six distinct nonzero vectors, so their span cannot have dimension at most two, since such a space has at most three nonzero vectors. Their span is contained in the three-dimensional space \(H_z\), so it equals \(H_z\). This shows that a given copy of \(K_4\) can be specified by at most one Type B hyperplane. To justify uniqueness of its index, two nonzero binary linear functionals with the same kernel are equal: each is zero on that kernel and one outside it. Nondegeneracy of the dot product then identifies their vectors \(z\). Therefore, writing \(k_4(G)\) for the number of copies of \(K_4\) in \(G\),
\[
b\le k_4(G).
\tag{4}
\]

## 3. Four-clique bounds from neighbor transfers

We establish
\[
C=7\implies k_4(G)\le9,\qquad
C=8\implies k_4(G)\le6,\qquad
C=9\implies k_4(G)\le5.
\tag{5}
\]
The graph operations in this section are used only to bound the number of four-cliques. They make no assertion about preservation or monotonicity of \(p(G,\ell)\) or of any labelled hyperplane statistic.

Fix a vertex \(u\). For an adjacent vertex \(v\), define
\[
W=N_G(v)\setminus\bigl(N_G(u)\cup\{u\}\bigr).
\]
Delete \(vw\) and add \(uw\) for every \(w\in W\), leaving all other edges, including \(uv\), unchanged. No added edge was previously present; the vertices involved are distinct, so the resulting graph is simple with the same vertex and edge counts. It remains connected, because each removed edge \(vw\) has the replacement path \(v,u,w\). Replacing every removed edge in an original path by this two-edge path supplies a walk connecting the same endpoints.

The operation does not decrease the number of four-cliques. Every destroyed four-clique contains \(v\) and a vertex \(w\in W\). It cannot contain \(u\), since the original graph did not contain \(uw\). Replace \(v\) by \(u\). The other three vertices are neighbors of \(v\); each is either already adjacent to \(u\) or belongs to \(W\) and becomes adjacent to \(u\). Edges between these three vertices are unchanged. The replaced set is consequently a four-clique after the operation. It is newly created, because it contains an edge \(uw\) that was absent before the operation. The replacement is injective: replacing \(u\) by the fixed vertex \(v\) recovers the destroyed clique. Thus the newly created four-cliques are at least as numerous as the destroyed ones.

If \(u\) is not universal, take a shortest path from \(u\) to a nonneighbor. Its first three vertices \(u,v,w\) satisfy \(uv,vw\in E\) and \(uw\notin E\); otherwise the path would not be shortest. Thus \(W\ne\varnothing\) for this adjacent \(v\). The operation strictly increases the degree of \(u\), never removes an edge incident to \(u\), and preserves connectedness. Repeating it at the same fixed \(u\) must terminate, since its degree is at most \(C-1\). At termination \(u\) is universal, giving a connected simple graph \(G^*\) with
\[
k_4(G)\le k_4(G^*).
\]
Remove \(u\) from \(G^*\), leaving a graph \(R\) with
\[
|E(R)|=15-(C-1)=16-C.
\]
The four-cliques of \(G^*\) containing \(u\) correspond exactly to triangles of \(R\); those avoiding \(u\) are the four-cliques of \(R\). Hence, with \(t(R)\) denoting the number of triangles,
\[
k_4(G^*)=t(R)+k_4(R).
\tag{6}
\]

Here are complete small-edge estimates sufficient for \(R\). Define
\[
\begin{array}{c|rrrrrrrrrr}
m&0&1&2&3&4&5&6&7&8&9\\ \hline
T_m&0&0&0&1&1&2&4&4&5&7
\end{array}
\]
We prove that a simple graph with \(m\le9\) edges has at most \(T_m\) triangles. The assertion holds for \(m\le2\) because a triangle requires three edges. Delete isolated vertices whenever necessary. For \(m\le5\), there is a vertex of degree at most two: minimum degree at least three would require at least four vertices and at least six edges. For \(m\le9\), there is a vertex of degree at most three: minimum degree at least four would require at least five vertices and at least ten edges. In a nonempty graph the selected degree is at least one.

Deleting a vertex of degree \(d\) removes at most \(\binom d2\) triangles and leaves \(m-d\) edges. Induction on \(m\) thus reduces the assertion to the following explicit upper bounds, in which the listed entries correspond in order to the permitted degrees \(d\):
\[
\begin{array}{c|c|c|c}
m&\text{permitted }d&\bigl(T_{m-d}+\binom d2\bigr)_d&T_m\\ \hline
3&(1,2)&(0,1)&1\\
4&(1,2)&(1,1)&1\\
5&(1,2)&(1,2)&2\\
6&(1,2,3)&(2,2,4)&4\\
7&(1,2,3)&(4,3,4)&4\\
8&(1,2,3)&(4,5,5)&5\\
9&(1,2,3)&(5,5,7)&7
\end{array}
\]
Every entry is at most \(T_m\), which completes the induction. This is a finite list of arithmetic inequalities within the analytic proof, not a computational premise.

Two distinct four-cliques intersect in at most three vertices and thus share at most three edges. Their union contains at least nine edges. A graph with seven or eight edges therefore has at most one four-clique. A graph with nine edges has at most two: if it contains two, they must intersect in exactly three vertices and use all nine edges of the graph. Its nonisolated part is then \(K_5\) with the edge between the two nonshared vertices omitted. Among the four-vertex subsets of those five vertices, exactly the two avoiding one or the other endpoint of this missing edge are cliques. There are no other edges outside this union, so there are no other four-cliques.

In (6), the edge count \(m=16-C\) is respectively nine, eight, or seven. The estimates just proved give
\[
\begin{aligned}
C=7&:\quad k_4(G)\le T_9+2=7+2=9,\\
C=8&:\quad k_4(G)\le T_8+1=5+1=6,\\
C=9&:\quad k_4(G)\le T_7+1=4+1=5.
\end{aligned}
\]
This proves (5).

## 4. The three vertex counts

### Seven vertices

We have \(c_z\le3\). If \(c_z\le2\), then
\[
2^{c_z-1}-1-i_z\le1.
\]
If \(c_z=3\), the component rank is four. Type A has \(i_z=2\), and its expression is \(4-1-2=1\). Type B has \(i_z=1\), and its expression is \(4-1-1=2\). Therefore for every \(z\ne0\),
\[
2^{c_z-1}-1-i_z\le1+b_z.
\]
There are fifteen nonzero \(z\). Equations (2), (4), and (5) imply
\[
U\le1+7+15+b\le1+7+15+9=32.
\]
Using all \(2^{7-1}=64\) cuts in (1),
\[
p(G,\ell)\ge1-\frac{32}{64}=\frac12.
\]

### Eight vertices

We have \(c_z\le4\). For \(c_z\le3\),
\[
2^{c_z-1}-1-i_z\le3\le4.
\]
If \(c_z=4\), the component rank is four. Type A has \(i_z=3\), giving \(8-1-3=4\). Type B has \(i_z=2\), giving \(8-1-2=5\). Thus
\[
2^{c_z-1}-1-i_z\le4+b_z.
\]
Equations (2), (4), and (5) yield
\[
U\le1+8+15\cdot4+b\le1+8+60+6=75.
\]
Using all \(2^{8-1}=128\) cuts in (1),
\[
p(G,\ell)\ge1-\frac{75}{128}=\frac{53}{128}.
\]

### Nine vertices

Use the bound (3) that globally charges both singleton and two-vertex cuts. Write
\[
R_z=2^{c_z-1}-1-i_z-\binom{i_z}{2}-j_z.
\]
We prove \(R_z\le6+2b_z\). For \(c_z\le3\), discarding the nonpositive terms gives \(R_z\le3\le6\). If \(c_z=4\) and there were no isolated vertex, the component orders would be four integers at least two summing to nine, necessarily \(3,2,2,2\). Such a simple graph has at most \(3+1+1+1=6\) edges, contradicting the seven edges of \(G_z\). Consequently \(i_z\ge1\), and
\[
R_z\le8-1-i_z\le6.
\]
The remaining possibility is \(c_z=5\), since \(c_z\le C-4=5\). The component rank is four, so Type A or Type B applies. Type A has \(i_z=4\) and \(j_z=0\), giving
\[
R_z=16-1-4-\binom42=5\le6.
\]
Type B has \(i_z=3\) and \(j_z=1\), giving
\[
R_z=16-1-3-\binom32-1=8=6+2.
\]
This proves the desired bound for every hyperplane. Equations (3), (4), and (5) now give
\[
U\le1+9+\binom92+15\cdot6+2b
\le1+9+36+90+10=146.
\]
Using all \(2^{9-1}=256\) cuts in (1),
\[
p(G,\ell)\ge1-\frac{146}{256}=\frac{110}{256}.
\]
This establishes all three contract outputs.

## Dependencies and exact scope

No promoted result, unproved intermediate premise, external theorem, numerical experiment, or citation is used. The argument proves its cut multiplicities, overlap charging, component classification, hyperplane uniqueness, neighbor-transfer inequality, and small-edge clique bounds explicitly. Graph connectedness and simplicity are hypotheses of this auxiliary claim; the statement makes no assertion for disconnected graphs or multigraphs. Isolated vertices of the retained hyperplane graphs are included throughout. Label orientations, token scores, sharpness, and the full fixed target statement are not conclusions of this contract. The author inputs and prompt exposure are recorded separately in `INPUT_MANIFEST_v1.md`.
