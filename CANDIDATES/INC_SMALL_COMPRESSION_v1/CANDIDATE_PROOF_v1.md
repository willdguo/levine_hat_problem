# Small-graph compression and singleton-incidence bounds — version 1

Status: **candidate**, applying to the theorem and every auxiliary assertion in this document. No verification status is asserted.

Exact claim contract: `INC-SMALL-COMPRESSION-001`, version 1, in `CANDIDATES/INC_SMALL_COMPRESSION_v1/CLAIM_CONTRACT_v1.md`.

Promoted dependencies: none. This proof is a new author-produced expansion of the candidate source recorded in `INPUT_MANIFEST_v1.md`; it does not depend on that source as a proved theorem.

## Theorem and definitions

Let \(V=\mathbb F_2^4\), with addition and dot products in \(\mathbb F_2\). Let \(G=(B,E)\) be a finite connected simple graph with \(15\) edges and \(C=|B|\in\{7,8,9\}\), and let \(\ell:E\to V\setminus\{0\}\) be a bijection. Assign independent uniform bits \(\varepsilon_v\in\mathbb F_2\) to its vertices and put
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\}.
\]
For \(z\in V\setminus\{0\}\), define \(Q_z=\{a\in V:a\cdot z=1\}\). Define \(p(G,\ell)\) to be the probability that there is no nonzero \(z\) for which \(D_\varepsilon\subseteq Q_z\). The conclusions to be proved are
\[
\begin{aligned}
C=7&\implies p(G,\ell)\ge\frac12,\\
C=8&\implies p(G,\ell)\ge\frac{53}{128},\\
C=9&\implies p(G,\ell)\ge\frac{101}{256}.
\end{aligned}
\tag{T}
\]
All bit assignments are included, and the empty set is contained in every \(Q_z\).

## 1. Component-constant assignments and singleton overlap

For each nonzero \(z\), let \(G_z\) be the spanning subgraph of \(G\) consisting of the edges whose labels satisfy \(\ell(e)\cdot z=0\). The kernel of the nonzero linear functional \(a\mapsto a\cdot z\) has dimension \(3\), so it has \(8\) elements, of which \(7\) are nonzero. Bijectivity of \(\ell\) therefore gives exactly \(7\) edges in \(G_z\).

Let \(c_z\) be the number of connected components of \(G_z\), including isolated vertices. Let \(i_z\) be the number of its isolated vertices and \(r_z=C-c_z\) its graphic rank. This rank is the sum of one less than the vertex count over its components; isolated vertices contribute zero.

Identify two vertex-bit assignments if they differ by the all-one vector. Every equivalence class contains exactly two original assignments, and there are \(2^{C-1}\) classes. Since the original assignments are uniform, the quotient classes are also uniform. Write \([\varepsilon]\) for the class of \(\varepsilon\). Let \(S_z\) be the set of quotient classes whose bits are constant on each component of \(G_z\). Constancy on each component allows one arbitrary bit per component, giving \(2^{c_z}\) original assignments and hence
\[
|S_z|=2^{c_z-1}.
\tag{1.1}
\]
An edge with label outside \(Q_z\) is exactly an edge of \(G_z\). Thus \(D_\varepsilon\subseteq Q_z\) means that no edge of \(G_z\) has distinct endpoint bits, which is equivalent to the stated component constancy. In particular,
\[
D_\varepsilon\subseteq Q_z\quad\Longleftrightarrow\quad[\varepsilon]\in S_z.
\tag{1.2}
\]
If
\[
U=\left|\bigcup_{z\ne0}S_z\right|,
\]
then uniformity on the quotient gives
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\tag{1.3}
\]
The zero class, consisting of the all-zero and all-one assignments, belongs to every \(S_z\). This includes both assignments with empty support. In fact connectivity implies these are the only assignments with empty support, but the bound uses only their stated inclusion.

For \(v\in B\), denote by \(e_v\) the quotient class of the assignment equal to one exactly at \(v\). These \(C\) classes are nonzero and pairwise distinct. Indeed, a singleton assignment is neither constant assignment, and two different singleton assignments differ at exactly two vertices; because \(C\ge7\), that difference is not the all-one vector. The assignment for \(e_v\) is constant on all components of \(G_z\) exactly when the component containing \(v\) is a singleton. Hence
\[
e_v\in S_z\quad\Longleftrightarrow\quad v\text{ is isolated in }G_z.
\tag{1.4}
\]
Set
\[
t_v=\left|\{z\in V\setminus\{0\}:e_v\in S_z\}\right|,
\qquad T=\sum_{z\ne0}i_z=\sum_{v\in B}t_v.
\tag{1.5}
\]
The equality follows by counting the pairs \((z,v)\) with \(v\) isolated in \(G_z\).

In the sum \(\sum_{z\ne0}(|S_z|-1)\), every nonzero class in the union is counted at least once. Each singleton class \(e_v\) with \(t_v>0\) is counted exactly \(t_v\) times. Subtracting \(t_v-1\) for those classes leaves them counted once and leaves all other nonzero classes counted at least once. Therefore
\[
U\le1+\sum_{z\ne0}(2^{c_z-1}-1)-\sum_{v:t_v>0}(t_v-1).
\tag{1.6}
\]
Writing \(m=|\{v:t_v>0\}|\), the last subtraction is \(T-m\). Since \(m\le C\), equations (1.5) and (1.6) yield
\[
U\le1+C+\sum_{z\ne0}f_z,
\qquad f_z=2^{c_z-1}-1-i_z.
\tag{1.7}
\]
No claim is made that singleton classes are the only possible overlaps of different \(S_z\). Every other overlap merely leaves further overcounting in this upper bound.

## 2. The possible subgraphs of rank four

A simple graph of graphic rank \(r\) has at most \(\binom{r+1}{2}\) edges. To prove this, write \(r_1,\ldots,r_j\) for the positive ranks of its nontrivial components. Such a component has \(r_h+1\) vertices and therefore at most \(\binom{r_h+1}{2}\) edges. For nonnegative integers \(u,v\),
\[
\binom{u+v+1}{2}-\binom{u+1}{2}-\binom{v+1}{2}=uv\ge0.
\tag{2.1}
\]
Repeatedly combining component ranks using (2.1) proves the assertion. Since each \(G_z\) has \(7\) edges and \(\binom{4}{2}=6\), it follows that \(r_z\ge4\). The rank cannot exceed the edge count or \(C-1\), so
\[
4\le r_z\le\min(7,C-1).
\tag{2.2}
\]

If \(r_z=4\), the positive component ranks form a partition of \(4\). The five possibilities are \(4\), \(3+1\), \(2+2\), \(2+1+1\), and \(1+1+1+1\). Their respective maximum simple-graph edge counts are \(10\), \(7\), \(6\), \(5\), and \(4\). Since \(7\) edges are required, only the first two partitions can occur. They give the following exact descriptions:

- There is one nontrivial component on \(5\) vertices, containing all \(7\) edges, and \(C-5\) isolated vertices.
- There is a component on \(4\) vertices and a component on \(2\) vertices, together containing \(7\) edges. The first must use all \(6\) possible edges and thus be \(K_4\); the second is one edge. There are \(C-6\) isolated vertices.

Call a hyperplane of the second type exceptional, and let \(b\) be the number of exceptional hyperplanes. Let \(k_4(G)\) denote the number of four-element vertex subsets spanning copies of \(K_4\) in \(G\).

The six labels of a fixed copy of \(K_4\) are distinct nonzero vectors. If all lie in a linear hyperplane of \(V\), their span has dimension at most \(3\) and at least \(3\), because a binary space of dimension at most \(2\) has at most \(3\) nonzero vectors. Their span is therefore that unique three-dimensional hyperplane. Distinct nonzero \(z\) give distinct kernels \(\{a:a\cdot z=0\}\): two nonzero binary linear functionals with the same kernel are equal, since both have the unique nonzero value on the other coset. Consequently the same copy of \(K_4\) cannot appear as the nontrivial four-vertex component in two exceptional hyperplanes. Sending each exceptional hyperplane to its copy of \(K_4\) is injective, and hence
\[
b\le k_4(G).
\tag{2.3}
\]

## 3. Graph compression and the required clique counts

We now prove, using only connectedness, simplicity, and the vertex and edge counts, that
\[
k_4(G)\le
\begin{cases}
9,&C=7,\\
6,&C=8,\\
5,&C=9.
\end{cases}
\tag{3.1}
\]

First consider any finite connected simple graph and fix a vertex \(u\). Denote its open neighborhood by \(N(u)\). If \(u\) is not universal, there is a vertex at distance at least two from it. The first two edges of a shortest path to such a vertex give adjacent vertices \(u,v\) such that \(v\) has a neighbor outside \(N(u)\cup\{u\}\). Thus the set
\[
R=N(v)\setminus(N(u)\cup\{u\})
\tag{3.2}
\]
is nonempty. For each \(w\in R\), delete \(vw\) and add \(uw\). There was no edge \(uw\) before the operation, and distinct \(w\) produce distinct new edges. No loop is added. The resulting graph is simple with the same numbers of vertices and edges.

The edge \(uv\) remains. Every deleted edge \(vw\) can be replaced in a path by the two-edge walk \(v,u,w\). Thus any two formerly connected vertices remain connected, so connectedness is preserved. The degree of \(u\) increases by \(|R|>0\).

Every destroyed copy of \(K_4\) contains \(v\) and at least one \(w\in R\), since only edges incident with \(v\) were deleted. It cannot contain \(u\), since its vertex \(w\) was not adjacent to \(u\) before the operation. Replace \(v\) in its four-element vertex set by \(u\). Each of the remaining three vertices was adjacent to \(v\). Such a vertex, being different from \(u\), either already belonged to \(N(u)\) or belongs to \(R\); in both cases it is adjacent to \(u\) after the operation. Edges among the remaining three vertices were unchanged. The replacement set therefore spans a copy of \(K_4\) in the new graph.

This replacement map on destroyed cliques is injective because the remaining three vertices determine the old clique uniquely by adjoining \(v\). Every image contains an added edge \(uw\) with \(w\in R\), so the image was not a clique before the operation. It therefore cannot coincide with any original clique that survived unchanged. The number of copies of \(K_4\) has not decreased.

Repeat the operation with the same vertex \(u\) whenever it is not universal. Its integer degree strictly increases at each step and is at most one less than the vertex count, so the process terminates with a universal vertex. In particular, at most \(C-1\) steps are needed when the original graph has \(C\) vertices.

Apply this process to \(G\), and write \(G^*\) for the resulting graph with universal vertex \(u\). The process is used only to bound clique counts: it neither transports the labels nor asserts that the probability of interest is monotone under compression. Delete \(u\) from \(G^*\), obtaining a simple graph \(J\) with
\[
q=15-(C-1)=16-C\in\{7,8,9\}
\tag{3.3}
\]
edges. This also equals the original connected graph's cycle rank. If \(k_3(J)\) counts triangles, then a copy of \(K_4\) in \(G^*\) either avoids \(u\), giving a copy in \(J\), or includes \(u\), with its other vertices a triangle in \(J\). These possibilities are disjoint and exhaustive. The compression inequality gives
\[
k_4(G)\le k_4(G^*)=k_4(J)+k_3(J).
\tag{3.4}
\]

Suppose first that \(J\) contains no copy of \(K_4\). Every nonempty subgraph of \(J\) has a vertex of degree at most \(3\). Indeed, a simple graph with all degrees at least \(4\) has at least \(5\) vertices, and summing degrees gives at least \(10\) edges, whereas a subgraph of \(J\) has at most \(q\le9\) edges. Successively delete vertices of current degree at most \(3\), always counting triangles at the moment they are destroyed. Each triangle is destroyed exactly once, when its first vertex is removed; each edge is also removed exactly once.

At a degree-three deletion, at most \(2\) triangles are destroyed. Otherwise all three pairs among the neighbors would be edges, and these neighbors together with the deleted vertex would give a copy of \(K_4\) in \(J\). At a degree-two deletion at most one triangle is destroyed, and at degrees one or zero none is destroyed. The triangle count removed is therefore at most two-thirds of the edge count removed at each step. Summing over deletions yields
\[
k_3(J)\le\frac{2q}{3}.
\tag{3.5}
\]
Since this is an integer, the bounds for \(q=7,8,9\) are respectively \(4,5,6\). Here \(k_4(J)=0\), so these bounds already suffice for (3.1).

Suppose instead that \(J\) contains a copy of \(K_4\) on a four-element vertex set \(W\). Its internal edges are precisely the six edges within \(W\). Put
\[
s=q-6\in\{1,2,3\}.
\tag{3.6}
\]
There are exactly \(s\) other edges. A triangle not wholly within \(W\) has at most one edge internal to \(W\), so it contains at least two of the \(s\) other edges. Two distinct edges can lie together in at most one triangle: if they are disjoint they lie in none, and if they share an endpoint the vertices of a possible triangle are fixed. Fix any ordering of the edges and assign to each triangle not wholly within \(W\) its first two edges outside \(W\). The preceding observation proves that this map is injective. As there are exactly \(4\) triangles within \(W\),
\[
k_3(J)\le4+\binom{s}{2}.
\tag{3.7}
\]

A further copy of \(K_4\) has at most three vertices in \(W\). If it has exactly three, it requires three edges not internal to \(W\). If it has at most two, it requires at least five such edges, since at most one of its six edges is internal to \(W\). Therefore no further copy exists if \(s<3\). When \(s=3\), a further copy must have exactly one vertex outside \(W\), joined to three vertices of \(W\) by all three of the additional edges. The three additional edges fix their outside endpoint and their three endpoints in \(W\), so there is at most one such further copy. Consequently
\[
k_4(J)\le1+\mathbf1_{\{s=3\}}.
\tag{3.8}
\]
The sums of the bounds (3.7) and (3.8) for \(s=1,2,3\) are respectively \(5,6,9\). Combining the two possible cases for \(J\) with (3.3) and (3.4) proves (3.1), because \(C=7,8,9\) correspond respectively to \(q=9,8,7\).

## 4. The seven-vertex bound

Suppose \(C=7\). By (2.2), the possible ranks of \(G_z\) are \(4,5,6\).

At rank \(4\), one has \(c_z=3\). The nonexceptional case in Section 2 has \(i_z=2\), giving \(f_z=2^2-1-2=1\). The exceptional case has \(i_z=1\), giving \(f_z=2\). At rank \(5\), one has \(c_z=2\), and nonnegativity of \(i_z\) gives \(f_z=1-i_z\le1\). At rank \(6\), the spanning graph has just one component, so it is connected, has no isolated vertex, and satisfies \(f_z=0\).

There are fifteen nonzero \(z\), and only the exceptional ones require the upper bound \(2\) rather than \(1\). Equations (2.3) and (3.1) imply
\[
\sum_{z\ne0}f_z\le15+b\le15+9=24.
\tag{4.1}
\]
Using (1.7) and then (1.3),
\[
U\le1+7+24=32,
\qquad p(G,\ell)\ge1-\frac{32}{64}=\frac12.
\tag{4.2}
\]

## 5. The eight-vertex bound

Suppose \(C=8\). The possible ranks are \(4,5,6,7\).

At rank \(4\), one has \(c_z=4\). Section 2 gives \(i_z=3\) in the nonexceptional case, so \(f_z=2^3-1-3=4\), and \(i_z=2\) in the exceptional case, so \(f_z=5\). At rank \(5\), one has \(c_z=3\), giving \(f_z=3-i_z\le3\). At rank \(6\), one has \(c_z=2\), giving \(f_z=1-i_z\le1\). At rank \(7\), the graph is connected and \(f_z=0\).

Thus each nonexceptional hyperplane contributes at most \(4\), and an exceptional hyperplane contributes \(5\). Equations (2.3) and (3.1) now give
\[
\sum_{z\ne0}f_z\le60+b\le60+6=66.
\tag{5.1}
\]
Equations (1.7) and (1.3) yield
\[
U\le1+8+66=75,
\qquad p(G,\ell)\ge1-\frac{75}{128}=\frac{53}{128}.
\tag{5.2}
\]

## 6. Isolated-vertex incidences for nine vertices

Suppose \(C=9\). We first prove
\[
T\le38.
\tag{6.1}
\]
Let \(v\) have degree \(d\) in \(G\). By (1.4), \(t_v\) counts nonzero \(z\) for which every edge incident with \(v\) is absent from \(G_z\). Equivalently, these are the solutions of the binary linear system
\[
\ell(e)\cdot z=1\qquad(e\text{ incident with }v).
\tag{6.2}
\]
Since \(G\) is connected and has more than one vertex, \(d\ge1\), and zero never satisfies the system. Counting all solutions in \(V\) therefore gives exactly \(t_v\), with no need to subtract a zero solution.

If \(d=1\), the single nonzero linear functional has a fiber of size \(8\), so \(t_v=8\). If \(d=2\), the two incident labels are distinct nonzero binary vectors and therefore linearly independent. The system has rank \(2\), is surjective onto its two coordinates, and has \(4\) solutions, so \(t_v=4\).

If \(d\ge3\) and the incident labels span a space of dimension \(h\ge3\), the solution set is either empty or an affine translate of a kernel of dimension \(4-h\). Hence it has at most \(2^{4-h}\le2\) elements. If instead the span has dimension at most \(2\), the distinctness of all incident labels and \(d\ge3\) force exactly three labels, equal to all nonzero vectors of a two-dimensional binary space. Those three labels sum to zero. Summing the corresponding three equations in (6.2) would give a zero left-hand side and right-hand side one, so the system is inconsistent. Thus \(t_v\le2\) for all \(d\ge3\).

Let \(n_1\) and \(n_2\) count vertices of degrees one and two, respectively. Summing the bounds just proved gives
\[
T\le8n_1+4n_2+2(9-n_1-n_2)=18+6n_1+2n_2.
\tag{6.3}
\]
To bound these degree counts, observe that deleting a vertex set \(S\) removes at most \(\sum_{v\in S}\deg_G(v)\) edges: edges internal to \(S\) may be counted twice in that sum, and other removed edges once. The remaining graph is simple and hence has at most \(\binom{9-|S|}{2}\) edges. Applying this observation gives each of the following constraints.

- If there were at least four degree-one vertices, deleting four of them would leave at least \(15-4=11\) edges on \(5\) vertices, exceeding \(\binom52=10\). Hence \(n_1\le3\).
- If \(n_1=3\) and \(n_2\ge2\), deleting three degree-one and two degree-two vertices would leave at least \(15-(3+4)=8\) edges on \(4\) vertices, exceeding \(\binom42=6\). Hence \(n_2\le1\) when \(n_1=3\).
- If \(n_1=2\) and \(n_2\ge3\), deleting two degree-one and three degree-two vertices would leave at least \(15-(2+6)=7\) edges on \(4\) vertices. Hence \(n_2\le2\) when \(n_1=2\).
- If \(n_1=1\) and \(n_2\ge5\), deleting one degree-one and five degree-two vertices would leave at least \(15-(1+10)=4\) edges on \(3\) vertices, exceeding \(\binom32=3\). Hence \(n_2\le4\) when \(n_1=1\).
- If \(n_1=0\), the bound \(n_2\le9\) follows from the total vertex count and suffices here.

Substitution into (6.3) gives upper bounds \(36,32,34,38\) for \(T\) when \(n_1=0,1,2,3\), respectively. These cases exhaust the possible \(n_1\), and prove (6.1).

## 7. Hyperplane ranks for nine vertices and conclusion

Let \(a\) be the number of hyperplanes with \(r_z=4\), of which \(b\) are exceptional. Section 2 gives \(4\) isolated vertices in each nonexceptional rank-four subgraph and \(3\) in each exceptional one. All other contributions to \(T\) are nonnegative. Consequently
\[
4(a-b)+3b=4a-b\le T\le38.
\tag{7.1}
\]
Equations (2.3) and (3.1) give \(b\le5\), so \(4a\le43\). Since \(a\) is an integer,
\[
a\le10.
\tag{7.2}
\]

At rank \(4\), one has \(c_z=5\), and therefore
\[
f_z=2^4-1-i_z=
\begin{cases}
11,&\text{in the nonexceptional case},\\
12,&\text{in the exceptional case}.
\end{cases}
\tag{7.3}
\]
At rank \(5\), one has \(c_z=4\) and at least one isolated vertex. To establish the latter statement, suppose that all four components had size at least two. Their sizes sum to \(9\), so the only possible size multiset is \(3,2,2,2\). The simple-graph edge capacity would then be at most \(\binom32+3\binom22=6\), contradicting the \(7\) edges of \(G_z\). Thus \(i_z\ge1\) and \(f_z=2^3-1-i_z\le6\).

At rank \(6\), one has \(c_z=3\), giving \(f_z=3-i_z\le3\). At rank \(7\), one has \(c_z=2\), giving \(f_z=1-i_z\le1\). By (2.2) these exhaust all remaining ranks. In particular, every hyperplane of rank greater than \(4\) has \(f_z\le6\).

Summing (7.3) and this final bound over the fifteen hyperplanes, and then using (7.2) and \(b\le5\), gives
\[
\begin{aligned}
\sum_{z\ne0}f_z
&\le11(a-b)+12b+6(15-a)\\
&=90+5a+b\\
&\le90+50+5=145.
\end{aligned}
\tag{7.4}
\]
Finally, (1.7) and (1.3) imply
\[
U\le1+9+145=155,
\qquad p(G,\ell)\ge1-\frac{155}{256}=\frac{101}{256}.
\tag{7.5}
\]
Together with (4.2) and (5.2), this proves exactly all three assertions in (T).

## Scope and dependencies

All auxiliary mathematical assertions used here have been proved in this document. The argument covers every connected simple graph and every bijective labelling in the contract. It permits disconnected hyperplane subgraphs, includes their isolated vertices in all component counts, and counts every original bit assignment by the explicit two-to-one quotient. It places no compatibility condition on the labels beyond bijectivity and makes no independence assumption about different hyperplanes. No external theorem, computation, promoted premise, token-score assertion, or conclusion about the full fixed hat-problem target is used.
