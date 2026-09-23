# Independent reconstruction of `INC-SMALL-COMPRESSION-001`, version 1

Status: **candidate**. This argument is a proof-blind reconstruction, not a verdict on the unseen candidate. No promoted dependencies are used. All auxiliary claims below have the same **candidate** status as this reconstruction.

## Exact claim reconstructed

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be a finite connected simple graph with \(15\) edges and \(C\in\{7,8,9\}\) vertices, and let \(\ell:E\longrightarrow V\setminus\{0\}\) be a bijection. Independent uniform vertex bits define
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\}.
\]
For \(z\ne0\), let \(Q_z=\{a\in V:a\cdot z=1\}\), and let \(p(G,\ell)\) be the probability that no \(Q_z\) contains \(D_\varepsilon\). We prove
\[
C=7\implies p(G,\ell)\ge\frac12,\qquad
C=8\implies p(G,\ell)\ge\frac{53}{128},\qquad
C=9\implies p(G,\ell)\ge\frac{101}{256}.
\]
The argument in the last case actually gives \(p(G,\ell)\ge110/256\). No claim about token scores or the full hat-problem statement is made.

## 1. Counting cuts and their hyperplane witnesses

For \(S\subseteq B\), write \(\delta_G(S)\) for the edge cut consisting of edges with exactly one endpoint in \(S\). Since \(G\) is connected,
\[
\delta_G(S)=\delta_G(T)
\quad\Longleftrightarrow\quad
T=S\ \text{or}\ T=B\setminus S.
\]
Indeed, equality is equivalent to \(\delta_G(S\mathbin\triangle T)=\varnothing\), and connectedness makes \(S\mathbin\triangle T\) either empty or all of \(B\). There are therefore exactly \(2^{C-1}\) distinct cuts, each represented by exactly two of the \(2^C\) vertex-bit assignments. Since the labels are bijective, different edge cuts also have different label supports.

Call a cut good if its label support is contained in some \(Q_z\). Let \(U\) be the number of good cuts, including the empty cut. Then
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\]

For every nonzero \(z\), put
\[
H_z=\{a\in V:a\cdot z=0\},\qquad
G_z=(B,\{e\in E:\ell(e)\in H_z\}).
\]
The graph \(G_z\) includes all \(C\) vertices, including isolated ones. It has exactly seven edges, because \(H_z\) has seven nonzero vectors. Denote its component count by \(c_z\), its isolated-vertex count by \(i_z\), and its number of components of order two by \(j_z\).

The cuts whose labels lie in \(Q_z\) are exactly those \(\delta_G(S)\) for which \(S\) is a union of components of \(G_z\). Let \(\mathcal U_z\) be this set of cuts. Complementary unions represent the same cut, so
\[
|\mathcal U_z|=2^{c_z-1}.
\]
Every \(\mathcal U_z\) contains the empty cut, and the union of the fifteen \(\mathcal U_z\) is precisely the set counted by \(U\).

A singleton cut \(\delta_G(\{v\})\) lies in \(\mathcal U_z\) exactly when \(v\) is isolated in \(G_z\). A two-vertex cut \(\delta_G(\{v,w\})\) lies in \(\mathcal U_z\) exactly when either \(v,w\) are both isolated, or \(\{v,w\}\) is a component of order two. Thus the numbers of singleton and two-vertex cuts in \(\mathcal U_z\) are respectively
\[
i_z\quad\text{and}\quad \binom{i_z}{2}+j_z.
\]
All singleton and two-vertex cuts are distinct from each other and from the empty cut because \(C\ge7\) and equality of cuts identifies only complementary vertex subsets.

We will count the globally available small cuts once and then use the union bound only for the remaining cuts. Charging just singleton cuts gives
\[
U\le 1+C+\sum_{z\ne0}\bigl(2^{c_z-1}-1-i_z\bigr).
\tag{1}
\]
Charging both singleton and two-vertex cuts gives
\[
U\le 1+C+\binom C2+
\sum_{z\ne0}\left(2^{c_z-1}-1-i_z-\binom{i_z}{2}-j_z\right).
\tag{2}
\]
These are upper bounds even when some globally charged small cuts are not good: there are at most \(C\) singleton cuts and at most \(\binom C2\) two-vertex cuts. Cuts outside these globally charged families can be overcounted across different \(z\), which has the correct direction for both bounds.

## 2. Seven-edge component ranks

Consider any simple graph with seven edges, retaining its isolated vertices. If its nontrivial components have orders \(n_1,\ldots,n_k\), set
\[
r_i=n_i-1,\qquad r=\sum_{i=1}^k r_i.
\]
Thus \(r\) is the number of vertices minus the number of components. Simplicity gives
\[
7\le\sum_{i=1}^k\binom{r_i+1}{2}\le\binom{r+1}{2}.
\]
The second inequality follows by expanding the binomial coefficients: the difference between the rightmost expression and the preceding sum is \(\sum_{i<j}r_ir_j\), which is nonnegative. Consequently \(r\ge4\).

If \(r=4\), the possibilities for the positive integers \(r_i\) are the partitions of four. Apart from \((4)\) and \((3,1)\), these give at most six possible edges: \((2,2)\) allows six, \((2,1,1)\) allows five, and \((1,1,1,1)\) allows four. Therefore a seven-edge graph with \(r=4\) has precisely one of the following forms:

- Type A: one nontrivial connected component on five vertices, with seven edges, and all remaining vertices isolated.
- Type B: a component isomorphic to \(K_4\), a component isomorphic to \(K_2\), and all remaining vertices isolated.

For Type B, all six possible edges on the four-vertex component and the single edge on the two-vertex component must occur, because their total maximum is exactly seven.

Applied to \(G_z\), this proves \(c_z\le C-4\). Let \(b_z\) equal one for Type B and zero otherwise, and put
\[
b=\sum_{z\ne0}b_z.
\]

Each Type B graph determines its unique four-vertex complete component, a copy of \(K_4\) in \(G\). The six distinct nonzero labels on that copy all belong to \(H_z\). Their linear span has dimension at least three, because a binary vector space of dimension at most two contains at most three nonzero vectors. Their span has dimension at most three because it is contained in \(H_z\). It consequently equals \(H_z\), so the copy of \(K_4\) determines \(H_z\) uniquely. Distinct nonzero \(z\) determine distinct hyperplanes over \(\mathbb F_2\). Hence different Type B hyperplanes determine different copies of \(K_4\), and
\[
b\le k_4(G),
\tag{3}
\]
where \(k_4(G)\) is the number of copies of \(K_4\) in \(G\).

## 3. A bound on four-cliques by neighbor transfers

We prove
\[
C=7\implies k_4(G)\le9,\qquad
C=8\implies k_4(G)\le6,\qquad
C=9\implies k_4(G)\le5.
\tag{4}
\]
The graph operation below is used only to bound \(k_4(G)\). No monotonicity of the probability \(p(G,\ell)\), or of any labelled hyperplane quantity, is asserted under this operation.

Fix a vertex \(u\). For an adjacent vertex \(v\), let
\[
W=N_G(v)\setminus\bigl(N_G(u)\cup\{u\}\bigr).
\]
For every \(w\in W\), delete the edge \(vw\) and add the edge \(uw\). Leave all other edges, including \(uv\), in place. The resulting graph is simple and has the same number of vertices and edges. It is connected: every removed edge \(vw\) has the replacement path \(v,u,w\), so every old path can be replaced by a walk in the new graph.

The operation does not decrease the number of four-cliques. A four-clique destroyed by the operation contains \(v\) and some \(w\in W\), and cannot contain \(u\), since \(uw\) was absent. Replace \(v\) by \(u\) in that clique. Each of its other three vertices is either a common neighbor of \(u,v\) or belongs to \(W\); consequently the replacement is a four-clique in the new graph. It is a newly created clique, because it contains the formerly absent edge \(uw\). Different destroyed cliques give different replacement cliques. This is an injection from destroyed four-cliques into newly created four-cliques.

If \(u\) is not universal, connectedness supplies a path of length two \(u,v,w\) with \(uw\) absent: take the first two edges of a shortest path from \(u\) to a nonneighbor. Then \(w\in W\), so the transfer strictly increases the degree of \(u\). Repeating at this fixed vertex terminates at a connected simple graph \(G^*\) with \(u\) universal and
\[
k_4(G)\le k_4(G^*).
\]
After removing \(u\), the remaining graph \(R\) has
\[
15-(C-1)=16-C
\]
edges. Every four-clique of \(G^*\) either contains \(u\), in which case its other three vertices form a triangle of \(R\), or is a four-clique of \(R\). Therefore
\[
k_4(G^*)=t(R)+k_4(R),
\tag{5}
\]
where \(t(R)\) counts triangles.

For completeness, the elementary small-edge bounds needed for \(R\) are
\[
\begin{array}{c|rrrrrrrrrr}
m&0&1&2&3&4&5&6&7&8&9\\ \hline
T_m&0&0&0&1&1&2&4&4&5&7
\end{array}
\]
with \(t(R)\le T_m\) for any simple graph with \(m\le9\) edges. Here is a proof. With at most two edges there is no triangle. After deleting isolated vertices, a graph with at most five edges has a vertex of degree at most two: otherwise it would have at least four vertices of degree at least three and therefore at least six edges. Likewise, a graph with at most nine edges has a vertex of degree at most three: minimum degree at least four would require at least five vertices and at least ten edges. Deleting a vertex of degree \(d\) removes at most \(\binom d2\) triangles. Induction on the number of edges now proves the displayed bounds. For \(3\le m\le5\), use \(d\in\{1,2\}\) and \(T_{m-d}+\binom d2\le T_m\). For \(6\le m\le9\), use \(d\in\{1,2,3\}\) and the same inequality, which holds for every listed value. Isolated vertices do not affect the argument.

Any two distinct four-cliques have at most three vertices in common and hence at most three common edges. Their union has at least nine edges. Thus a graph with seven or eight edges has at most one four-clique. A graph with nine edges has at most two: if it has two, they must share exactly three vertices, their union uses all nine edges, and the nonisolated graph is \(K_5\) with the edge between the two remaining vertices removed. This graph has exactly two four-cliques, because a four-clique cannot contain both endpoints of that missing edge.

Using these bounds in (5), with \(m=9,8,7\) respectively, gives
\[
k_4(G)\le7+2=9,\qquad
k_4(G)\le5+1=6,\qquad
k_4(G)\le4+1=5.
\]
This establishes (4).

## 4. The three class counts

### Seven vertices

Here \(c_z\le3\). If \(c_z\le2\), then
\[
2^{c_z-1}-1-i_z\le1.
\]
If \(c_z=3\), the component rank is four. Type A has \(i_z=2\), giving \(3-2=1\) remaining nonsingleton cuts; Type B has \(i_z=1\), giving \(3-1=2\). Hence for every \(z\),
\[
2^{c_z-1}-1-i_z\le1+b_z.
\]
Equations (1), (3), and (4) give
\[
U\le1+7+15+b\le1+7+15+9=32.
\]
Since there are \(64\) cuts, \(p(G,\ell)\ge1-32/64=1/2\).

### Eight vertices

Here \(c_z\le4\). If \(c_z\le3\), the number of remaining cuts after removing the empty and singleton cuts is at most three, and therefore at most four. If \(c_z=4\), Type A has three isolated vertices, giving \(7-3=4\) remaining cuts; Type B has two isolated vertices, giving \(7-2=5\). Thus
\[
2^{c_z-1}-1-i_z\le4+b_z.
\]
Equations (1), (3), and (4) now give
\[
U\le1+8+15\cdot4+b\le1+8+60+6=75.
\]
There are \(128\) cuts, so \(p(G,\ell)\ge1-75/128=53/128\).

### Nine vertices

For this case, use both singleton and two-vertex cuts in (2). Write
\[
R_z=2^{c_z-1}-1-i_z-\binom{i_z}{2}-j_z.
\]
We claim \(R_z\le6+2b_z\).

If \(c_z\le3\), then \(R_z\le3\le6\). If \(c_z=4\), the graph \(G_z\) must have an isolated vertex. Indeed, four components on nine vertices without an isolated vertex would have orders \(3,2,2,2\), allowing at most \(3+1+1+1=6\) edges, whereas \(G_z\) has seven. Therefore \(i_z\ge1\), and \(R_z\le7-i_z\le6\).

The only remaining possibility is \(c_z=5\), which has component rank four. Type A has \(i_z=4\) and \(j_z=0\), yielding
\[
R_z=15-4-\binom42=5.
\]
Type B has \(i_z=3\) and \(j_z=1\), yielding
\[
R_z=15-3-\binom32-1=8.
\]
This proves the claim in every case. Applying (2), (3), and (4), we obtain
\[
U\le1+9+\binom92+15\cdot6+2b
\le1+9+36+90+10=146.
\]
Consequently
\[
p(G,\ell)\ge1-\frac{146}{256}
=\frac{110}{256}\ge\frac{101}{256},
\]
as required.

## Dependencies and scope

This reconstruction uses no promoted result and no external theorem or citation. Its graph compression, small-edge clique estimates, component-rank classification, cut count, and binary-span argument have all been supplied above. The only mathematical inputs read were the fixed statement, the exact claim contract, and the accepted pre-audit brief listed in the accompanying input manifest. The argument does not require any label condition beyond bijectivity, and it allows all vertex-bit assignments, including the two constant assignments representing the empty cut.

The supplied brief's mechanism is implemented by the neighbor-transfer reduction to a universal vertex for the four-clique bound, followed by hyperplane component ranks and globally charged singleton cuts. The nine-vertex case also charges two-vertex cuts, an elementary extension of that same union-counting step. This is a same-model-family reconstruction and makes no claim of an outside-family audit.
