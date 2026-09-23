# Candidate proof — `INC-CLIQUE-PROBABILITY-001`, version 1

Status: **candidate**. Every mathematical assertion and conclusion in this file has status **candidate**. Promoted dependencies: none. This proof requires a fresh full verification cadence and inherits no verification status from its author inputs.

## Theorem

Let \(V=\mathbb F_2^4\), and let \(G=(B,E)\) be a finite connected simple graph with \(15\) edges and \(C=|B|\in\{7,8,9\}\). Let \(\ell:E\longrightarrow V\setminus\{0\}\) be any bijection. Let \(K\) be the number of four-element subsets of \(B\) whose six pairs are all edges of \(G\). Assign independent uniform bits \(\varepsilon_v\in\mathbb F_2\) to all vertices, and define
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\},
\qquad
Q_z=\{a\in V:a\cdot z=1\}\quad(z\in V\setminus\{0\}).
\]
The dot product is the standard nondegenerate binary dot product. Set
\[
p(G,\ell)=\Pr\bigl(\text{there is no }z\in V\setminus\{0\}
                    \text{ such that }D_\varepsilon\subseteq Q_z\bigr).
\]
Then
\[
\begin{aligned}
C=7&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{41-K}{64},\\
C=8&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{59-K}{128},\\
C=9&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{120-2K}{256}.
\end{aligned}
\]
All original vertex-bit assignments occur in this probability, including both constant assignments. The empty support is contained in every \(Q_z\). No restriction on \(K\), beyond its definition, is an additional hypothesis; the assertions also apply when a displayed right-hand side is nonpositive.

## 1. Cut multiplicities under the original bits

For \(S\subseteq B\), write \(\delta_G(S)\) for the set of edges with exactly one endpoint in \(S\). The set of edges contributing to \(D_\varepsilon\) is \(\delta_G(S)\) when \(S=\{v\in B:\varepsilon_v=1\}\). For any two subsets \(S,T\), the indicator of an edge belonging to \(\delta_G(S\mathbin\triangle T)\) is the sum modulo two of its indicators for \(\delta_G(S)\) and \(\delta_G(T)\). Consequently
\[
\delta_G(S)=\delta_G(T)
\quad\Longleftrightarrow\quad
\delta_G(S\mathbin\triangle T)=\varnothing.
\]
In a connected graph a subset with empty boundary is either empty or all of \(B\): if both the subset and its complement were nonempty, a path between them would include a boundary edge. Thus
\[
\delta_G(S)=\delta_G(T)
\quad\Longleftrightarrow\quad
T=S\ \text{or}\ T=B\setminus S.
\]
There are exactly \(2^{C-1}\) distinct edge cuts, and each comes from exactly two of the \(2^C\) original bit assignments. Their label supports are also distinct because \(\ell\) is injective.

Call a cut good when its label support is contained in at least one \(Q_z\), and write \(U\) for the number of good cuts. In particular the empty cut is good. The multiplicity just proved gives
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\tag{1}
\]

## 2. Hyperplane components and overlap charging

For each nonzero \(z\in V\), let
\[
H_z=\{a\in V:a\cdot z=0\},
\qquad
G_z=(B,\{e\in E:\ell(e)\in H_z\}).
\]
The functional with coefficient vector \(z\) is nonzero, so its kernel \(H_z\) has dimension three and contains exactly seven nonzero vectors. Since \(\ell\) is bijective, \(G_z\) has exactly seven edges. It retains all of the original vertices, including any now isolated vertices. Denote its numbers of connected components, isolated vertices, and components of order two by \(c_z,i_z,j_z\), respectively.

Let \(\mathcal U_z\) be the family of edge cuts whose label supports are contained in \(Q_z\). An edge cut belongs to this family exactly when it contains no edge of \(G_z\). The corresponding vertex subset must therefore be constant on each connected component of \(G_z\), equivalently a union of those components. Conversely, every such union defines a member of \(\mathcal U_z\). There are \(2^{c_z}\) component unions; complementary unions give the same cut, and the connectedness argument for the original graph shows that there are no further repetitions. Hence
\[
|\mathcal U_z|=2^{c_z-1},
\qquad
U=\left|\bigcup_{z\ne0}\mathcal U_z\right|.
\tag{2}
\]
All these families consist of cuts of the same graph under the same original vertex bits. No assertion of independence between the families is used.

A singleton cut \(\delta_G(\{v\})\) belongs to \(\mathcal U_z\) exactly when \(v\) is isolated in \(G_z\). A two-vertex cut \(\delta_G(\{v,w\})\) belongs to \(\mathcal U_z\) exactly when \(\{v,w\}\) is a union of components of \(G_z\). This happens precisely when both vertices are isolated or when the two vertices form one component of order two. Thus \(\mathcal U_z\) contains exactly \(i_z\) singleton cuts and exactly
\[
\binom{i_z}{2}+j_z
\]
two-vertex cuts. Distinct nonempty subsets of size at most two are neither equal nor complementary because \(C\ge7\). Their cuts are therefore pairwise distinct and are distinct from the empty cut.

Let \(\mathcal L_1\) be the family consisting of the empty cut and all singleton cuts of \(G\). Its cardinality is \(1+C\), and its intersection with \(\mathcal U_z\) has cardinality \(1+i_z\). Counting \(\mathcal L_1\) once and then taking a union bound on the remaining cuts gives
\[
U\le 1+C+\sum_{z\ne0}\left(2^{c_z-1}-1-i_z\right).
\tag{3}
\]
For completeness this inequality follows from the set containment
\[
\bigcup_{z\ne0}\mathcal U_z
\ \subseteq\ \mathcal L_1\ \cup
\bigcup_{z\ne0}(\mathcal U_z\setminus\mathcal L_1).
\]
It remains an upper bound when some members of \(\mathcal L_1\) are not good or when a remaining cut occurs in several families.

Similarly, let \(\mathcal L_2\) consist of the empty cut and all singleton and two-vertex cuts of \(G\). Its cardinality is \(1+C+\binom C2\), and its intersection with \(\mathcal U_z\) has cardinality \(1+i_z+\binom{i_z}{2}+j_z\). The same set containment and union bound give
\[
U\le1+C+\binom C2+
\sum_{z\ne0}\left(2^{c_z-1}-1-i_z-\binom{i_z}{2}-j_z\right).
\tag{4}
\]
These subtractions remove exactly the cuts already charged globally, with no assumption about how different hyperplane component partitions interact.

## 3. Seven-edge component types and four-clique injection

Consider any simple graph with exactly seven edges, with isolated vertices retained. List the orders of its nontrivial connected components as \(n_1,\ldots,n_k\), and set
\[
r_i=n_i-1,
\qquad
r=\sum_{i=1}^k r_i.
\]
Each \(r_i\) is a positive integer. The number of vertices minus the number of components is \(r\), since a component of order \(n_i\) contributes \(n_i-1\) and isolated vertices contribute zero. Simplicity gives
\[
7\le\sum_{i=1}^k\binom{r_i+1}{2}\le\binom{r+1}{2}.
\]
For the last inequality the right-hand side minus the middle expression equals \(\sum_{i<j}r_ir_j\), which is nonnegative. If \(r\le3\), the right-hand side is at most six. Therefore \(r\ge4\).

When \(r=4\), the possible partitions into positive component ranks are
\[
(4),\quad(3,1),\quad(2,2),\quad(2,1,1),\quad(1,1,1,1).
\]
Their total edge capacities are respectively ten, seven, six, five, and four. The last three cannot accommodate seven edges. The first possibility yields one connected component on five vertices containing all seven edges. The second yields components of orders four and two; their capacities sum to seven, so all possible edges in each must occur. Thus precisely the following two descriptions can occur at \(r=4\):

- Type A: one connected component on five vertices with seven edges, and all other vertices isolated.
- Type B: one component \(K_4\), one component \(K_2\), and all other vertices isolated.

Applied to \(G_z\), the rank inequality says \(C-c_z\ge4\), hence
\[
c_z\le C-4.
\tag{5}
\]
Let \(b_z\) be one when \(G_z\) has Type B and zero otherwise, and put \(b=\sum_{z\ne0}b_z\).

A Type B graph \(G_z\) specifies its unique complete component on four vertices, which is a four-clique of the original graph \(G\). Its six edges have distinct nonzero labels in \(H_z\). A binary vector space of dimension at most two contains at most three nonzero vectors, so those six labels span a space of dimension at least three. Their span lies in the three-dimensional space \(H_z\), and therefore equals \(H_z\).

If two Type B indices specified the same four-clique of \(G\), its fixed six labels would span both of their hyperplanes. The two hyperplanes would thus coincide. Nonzero binary linear functionals with the same kernel are equal: both are zero on the kernel and one outside it. Since the standard dot product is nondegenerate, equality of the functionals implies equality of their coefficient vectors. The two indices must therefore be identical. The assignment from Type B indices to four-cliques of \(G\) is injective, proving
\[
b\le K.
\tag{6}
\]
This uses the actual number of four-cliques in the original graph, without changing the graph or bounding that number by an extremal theorem.

## 4. All three allowed vertex counts

### Seven vertices

Suppose \(C=7\). By (5), \(c_z\le3\). If \(c_z\le2\), then
\[
2^{c_z-1}-1-i_z\le1.
\]
If \(c_z=3\), its component rank is four, so it has Type A or Type B. Type A has two isolated vertices, yielding \(4-1-2=1\). Type B has one isolated vertex, yielding \(4-1-1=2\). Consequently every nonzero \(z\) satisfies
\[
2^{c_z-1}-1-i_z\le1+b_z.
\]
There are fifteen nonzero vectors \(z\). Substituting in (3) and then using (6), we obtain
\[
U\le1+7+15+b=23+b\le23+K.
\]
Equation (1), whose denominator is \(2^{7-1}=64\), now gives
\[
p(G,\ell)\ge1-\frac{23+K}{64}=\frac{41-K}{64}.
\]

### Eight vertices

Suppose \(C=8\). Now \(c_z\le4\). If \(c_z\le3\), then
\[
2^{c_z-1}-1-i_z\le3\le4.
\]
If \(c_z=4\), the component rank is four. Type A has three isolated vertices and contributes \(8-1-3=4\); Type B has two isolated vertices and contributes \(8-1-2=5\). Thus every nonzero \(z\) satisfies
\[
2^{c_z-1}-1-i_z\le4+b_z.
\]
Equations (3) and (6) yield
\[
U\le1+8+15\cdot4+b=69+b\le69+K.
\]
Using the denominator \(2^{8-1}=128\) in (1) gives
\[
p(G,\ell)\ge1-\frac{69+K}{128}=\frac{59-K}{128}.
\]

### Nine vertices

Suppose \(C=9\), and write
\[
R_z=2^{c_z-1}-1-i_z-\binom{i_z}{2}-j_z.
\]
We establish \(R_z\le6+2b_z\) in every possible case. If \(c_z\le3\), discarding the subtracted nonnegative terms gives \(R_z\le3\le6\).

If \(c_z=4\) and there were no isolated vertex, its four component orders would all be at least two and sum to nine. They would necessarily be three, two, two, and two. By simplicity these components have at most \(3+1+1+1=6\) edges in total, contradicting the seven edges of \(G_z\). Hence \(i_z\ge1\), and
\[
R_z\le8-1-i_z\le6.
\]

By (5), the only remaining possibility is \(c_z=5\). Its component rank is four, so the classification applies. Type A has \(i_z=4\) and \(j_z=0\), and therefore
\[
R_z=16-1-4-\binom42=16-1-4-6=5\le6.
\]
Type B has \(i_z=3\) and \(j_z=1\), giving
\[
R_z=16-1-3-\binom32-1=16-1-3-3-1=8=6+2.
\]
This proves the claimed bound on \(R_z\) for every nonzero \(z\). Equations (4) and (6) imply
\[
U\le1+9+\binom92+15\cdot6+2b
   =1+9+36+90+2b
   =136+2b
   \le136+2K.
\]
Finally, (1) has denominator \(2^{9-1}=256\), so
\[
p(G,\ell)\ge1-\frac{136+2K}{256}=\frac{120-2K}{256}.
\]
All possible values of \(C\) under the theorem's hypotheses have now been covered.

## Scope and dependencies

The proof establishes its cut multiplicities, overlap charging, seven-edge component classification, and injection into four-cliques directly. It uses no promoted dependencies, external theorem, numerical experiment, clique extremal bound, compression argument, or assertion of compatibility between different hyperplanes. It applies to the original graph and original independent vertex bits throughout. Connectedness and simplicity are hypotheses; the theorem asserts no conclusion for disconnected graphs or multigraphs. Isolated vertices of each hyperplane graph are retained. It does not assert any sharpness condition or resolve the full fixed target statement. Author inputs, including prior exposure to a proof containing a separate clique extremal argument, are recorded in `INPUT_MANIFEST_v1.md`.
