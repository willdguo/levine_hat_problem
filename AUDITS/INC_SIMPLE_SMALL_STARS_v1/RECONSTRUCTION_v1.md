# Independent reconstruction — version 1

Status: **candidate**.

Exact reconstructed contract: `INC-SIMPLE-SMALL-STARS-001`, `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CLAIM_CONTRACT_v1.md`, version 1, SHA256 `a1220f614d7e11146e983256f13ce53e42d00f388a3e3501e3c9ffb0a6ce4f04`.

Accepted reconstruction brief: `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/PREAUDIT_BRIEF_v1.md`, version 1, SHA256 `99987e2775c7caf7b690f9766feb51fc1984b27fafecd6fb91f4f319ebfd1f1d`.

This is a complete argument from the contract and brief. The candidate proof and other verification records were not seen. This document does not give a verdict on an unseen candidate. It uses no promoted dependency, external theorem, computational premise, or claim about the target hat-problem conjecture.

## 1. Cut spaces and the singleton correction

Write \(V=\mathbb F_2^4\). Let \(G=(B,E)\) and \(\ell\) satisfy the contract, with \(C=|B|\in\{7,8,9\}\). For each \(z\in V\setminus\{0\}\), let \(G_z\) be the spanning subgraph whose edge labels satisfy \(a\cdot z=0\). This graph has exactly \(7\) edges. Write \(c_z\) for its number of connected components, including isolated vertices, \(i_z\) for its number of isolated vertices, and \(r_z=C-c_z\) for its graphic rank.

Consider vertex-bit assignments modulo addition of the all-one vector. There are \(N=2^{C-1}\) equivalence classes. Each has exactly two original assignments, so they remain uniform. For each \(z\), let \(S_z\) be the set of these equivalence classes whose bits are constant on every component of \(G_z\). Then
\[
|S_z|=2^{c_z-1},
\qquad
D_\varepsilon\subseteq Q_z\quad\Longleftrightarrow\quad [\varepsilon]\in S_z.
\]
Let \(U=\bigl|\bigcup_{z\ne0}S_z\bigr|\). The desired probability is
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\]
The zero equivalence class belongs to all \(S_z\), as required for the empty support convention.

For \(v\in B\), let \(e_v\) denote the class of the assignment equal to one just at \(v\). These \(C\) classes are nonzero and pairwise distinct because \(C\ge7\). The class \(e_v\) belongs to \(S_z\) precisely when \(v\) is isolated in \(G_z\). Put
\[
t_v=\bigl|\{z\ne0:e_v\in S_z\}\bigr|,
\qquad
T=\sum_{z\ne0}i_z=\sum_{v\in B}t_v.
\]
In the union bound for the nonzero classes, remove the redundant \(t_v-1\) copies of every singleton class that occurs. Every other nonzero class is still counted at least once. Consequently
\[
\begin{aligned}
U
&\le 1+\sum_{z\ne0}\bigl(2^{c_z-1}-1\bigr)
-\sum_{v:t_v>0}(t_v-1)\\
&\le 1+C+\sum_{z\ne0}f_z,
\qquad
f_z=2^{c_z-1}-1-i_z.
\end{aligned}
\tag{1}
\]
This argument does not assume that the singleton classes exhaust the intersections of the spaces.

## 2. Rank-four hyperplanes and exceptional subgraphs

A simple graph of graphic rank \(r\) has at most \(\binom{r+1}{2}\) edges. Indeed, if its nontrivial component ranks are \(r_1,\ldots,r_j\), its edge count is at most \(\sum_h\binom{r_h+1}{2}\), which is at most \(\binom{1+\sum_h r_h}{2}\). The last inequality follows by repeatedly using
\[
\binom{u+v+1}{2}-\binom{u+1}{2}-\binom{v+1}{2}=uv\ge0.
\]
Thus every \(G_z\), which has \(7\) edges, satisfies \(4\le r_z\le7\).

If \(r_z=4\), the partitions of its nontrivial component ranks that can support \(7\) edges are only \(4\) and \(3+1\). Every other partition of \(4\) has total edge capacity at most \(6\). There are therefore exactly two possibilities:

1. One nontrivial component on \(5\) vertices, with \(7\) edges, and \(C-5\) isolated vertices.
2. A copy of \(K_4\), one additional isolated edge, and \(C-6\) isolated vertices.

Call a hyperplane of the second type exceptional. Let \(b\) be the total number of exceptional hyperplanes, and let \(k_4(G)\) be the number of copies of \(K_4\) in \(G\).

The \(6\) labels of any fixed \(K_4\) are distinct nonzero vectors. If they lie in a linear hyperplane of \(V\), their span has dimension exactly \(3\): it has dimension at least \(3\) because a two-dimensional binary space has only \(3\) nonzero vectors, and at most \(3\) by containment. They therefore determine that hyperplane uniquely. Distinct exceptional hyperplanes give distinct copies of \(K_4\), so
\[
b\le k_4(G).
\tag{2}
\]

## 3. A self-contained bound on the number of copies of \(K_4\)

We prove
\[
k_4(G)\le
\begin{cases}
9,&C=7,\\
6,&C=8,\\
5,&C=9.
\end{cases}
\tag{3}
\]

First we show that any connected simple graph can be changed into a graph with a universal vertex, preserving its vertex and edge counts and not decreasing its number of copies of \(K_4\).

Fix a vertex \(u\). If \(u\) is not universal, connectivity supplies a neighbor \(v\) of \(u\) having a neighbor outside the closed neighborhood of \(u\): take the first two edges of a shortest path from \(u\) to a vertex at distance at least two. Put
\[
R=N(v)\setminus\bigl(N(u)\cup\{u\}\bigr).
\]
For every \(w\in R\), replace the edge \(vw\) by \(uw\). Each new edge was absent, so simplicity and the edge count are preserved. Connectivity is preserved because the edge \(uv\) remains, and every removed connection through \(v\) has a replacement through \(u\). The degree of \(u\) strictly increases.

Every copy of \(K_4\) that is destroyed contains \(v\) and some \(w\in R\). It does not contain \(u\), since \(uw\) was absent. Replacing \(v\) by \(u\) in its vertex set gives a new copy of \(K_4\): every other vertex of the original clique was either a common neighbor of \(u,v\), or belongs to \(R\). These replacements are injective. Each image contains a newly added edge \(uw\), so it was not a clique before the operation and cannot coincide with an unchanged original clique. Thus no net decrease in the number of copies of \(K_4\) occurs. Repeating at most \(C-1\) times gives a universal \(u\).

Delete that universal vertex, obtaining a simple graph \(J\) with
\[
q=15-(C-1)=16-C
\]
edges. This quantity is also the cycle rank of the original connected graph. Let \(k_3(J)\) count its triangles. In the compressed graph, every copy of \(K_4\) either avoids \(u\) or consists of \(u\) and a triangle of \(J\). Therefore
\[
k_4(G)\le k_4(J)+k_3(J),
\qquad q\in\{7,8,9\}.
\tag{4}
\]

If \(J\) has no copy of \(K_4\), every nonempty subgraph of \(J\) has a vertex of degree at most \(3\). Otherwise that subgraph would have at least \(5\) vertices and at least \(10\) edges. Delete vertices successively with current degree at most \(3\). At a degree-three deletion, at most \(2\) triangles are destroyed, because three mutually adjacent neighbors would give a copy of \(K_4\). A degree-two deletion destroys at most one triangle; lower degrees destroy none. The number of triangles destroyed is thus at most two-thirds of the number of edges removed at each deletion. Summing yields
\[
k_3(J)\le \frac{2q}{3}.
\]
This gives \(k_3(J)\le4,5,6\) when \(q=7,8,9\), respectively, and is sufficient for (3).

Otherwise fix a copy of \(K_4\) on a vertex set \(W\) of \(J\), and put \(s=q-6\in\{1,2,3\}\). Exactly \(s\) edges are not internal to \(W\). Every triangle not wholly inside \(W\) contains at least two of these edges. Any two edges can belong together to at most one triangle. Choose a fixed ordering of the edges and assign to each such triangle its first two edges not internal to \(W\). This is an injection into the pairs of the \(s\) additional edges. Hence
\[
k_3(J)\le4+\binom{s}{2}.
\]
Any further copy of \(K_4\) uses at least three edges not internal to \(W\). If \(s<3\), no further copy exists. If \(s=3\), any further copy must have exactly one vertex outside \(W\), joined by precisely those three additional edges to three vertices of \(W\); there is at most one such copy. Thus
\[
k_4(J)\le1+\mathbf1_{\{s=3\}}.
\]
The sum of these two bounds is \(5,6,9\) for \(s=1,2,3\), respectively. Combining with (4) proves (3).

## 4. The cases with \(7\) and \(8\) vertices

Suppose first that \(C=7\). When \(r_z=4\), the two cases in Section 2 give \(c_z=3\) and respectively \(i_z=2\) or \(i_z=1\). Thus \(f_z=1\) or \(f_z=2\), respectively. When \(r_z=5\), one has \(c_z=2\), so \(f_z\le1\). When \(r_z=6\), one has \(f_z=0\). Therefore
\[
\sum_{z\ne0}f_z\le15+b\le24.
\]
By (1), \(U\le1+7+24=32\). Consequently
\[
p(G,\ell)\ge1-\frac{32}{64}=\frac12.
\]

Suppose next that \(C=8\). At rank \(4\), the two possibilities give \(c_z=4\), with respectively \(i_z=3\) or \(i_z=2\), and hence \(f_z=4\) or \(f_z=5\). At ranks \(5,6,7\), respectively, one has \(f_z\le3,1,0\). It follows that
\[
\sum_{z\ne0}f_z\le60+b\le66.
\]
Equation (1) gives \(U\le1+8+66=75\), so
\[
p(G,\ell)\ge\frac{53}{128}\ge\frac{13}{32}.
\]

## 5. The case with \(9\) vertices

We first bound the isolated-vertex incidence count by
\[
T\le38.
\tag{5}
\]
At a vertex of degree \(d\), the count \(t_v\) is the number of solutions \(z\) to the system
\[
\ell(e)\cdot z=1\qquad(e\text{ incident with }v).
\]
The zero vector is not a solution because the original graph is connected and has more than one vertex, so \(d\ge1\). When \(d=1\), exactly \(8\) solutions occur. When \(d=2\), the two distinct nonzero edge labels are linearly independent, so exactly \(4\) solutions occur. When \(d\ge3\), at most \(2\) solutions occur. To see the last assertion, if the incident labels span a space of dimension at least \(3\), a consistent system has at most \(2^{4-3}=2\) solutions. If their span has dimension at most \(2\), then there are exactly three incident labels, comprising all three nonzero vectors of a two-dimensional space. Their sum is zero, making the three equations with right-hand side one inconsistent.

Let \(n_1,n_2\) count vertices of degrees \(1,2\). Thus
\[
T\le8n_1+4n_2+2(9-n_1-n_2)=18+6n_1+2n_2.
\tag{6}
\]
The following constraints use only simplicity and the \(15\)-edge count. Removing a selected set of vertices removes at most the sum of their degrees; the remaining graph has at most the complete-graph edge count on its remaining vertices.

- Four degree-one vertices would leave at least \(11\) edges on \(5\) vertices, which is impossible. Thus \(n_1\le3\).
- If \(n_1=3\) and \(n_2\ge2\), remove those three degree-one vertices and two degree-two vertices. At least \(8\) edges would remain on \(4\) vertices, which is impossible. Thus \(n_2\le1\) when \(n_1=3\).
- If \(n_1=2\) and \(n_2\ge3\), the corresponding five deletions would leave at least \(7\) edges on \(4\) vertices. Thus \(n_2\le2\) when \(n_1=2\).
- If \(n_1=1\) and \(n_2\ge5\), those six deletions would leave at least \(4\) edges on \(3\) vertices. Thus \(n_2\le4\) when \(n_1=1\).
- If \(n_1=0\), the trivial bound \(n_2\le9\) suffices.

Substituting these constraints in (6), the upper bounds for \(T\) when \(n_1=0,1,2,3\) are respectively \(36,32,34,38\). This proves (5).

Let \(a\) be the number of hyperplanes of rank \(4\), of which \(b\) are exceptional. By Section 2, a nonexceptional rank-four hyperplane has \(4\) isolated vertices, and an exceptional one has \(3\). Consequently
\[
4a-b\le T\le38.
\]
By (2) and (3), \(b\le5\). It follows that \(4a\le43\), and since \(a\) is an integer,
\[
a\le10.
\tag{7}
\]
At rank \(4\), one has \(c_z=5\), so \(f_z=11\) in the nonexceptional case and \(f_z=12\) in the exceptional case.

At rank \(5\), one has \(c_z=4\) and necessarily \(i_z\ge1\). Indeed, without an isolated vertex, the four component sizes would be \(3,2,2,2\), whose combined simple-graph edge capacity is only \(3+1+1+1=6\), whereas \(G_z\) has \(7\) edges. Thus \(f_z=7-i_z\le6\). At ranks \(6,7\), respectively, \(f_z\le3,1\), so the bound \(f_z\le6\) also holds.

Using (7),
\[
\sum_{z\ne0}f_z
\le11(a-b)+12b+6(15-a)
=90+5a+b
\le145.
\]
Finally, (1) implies \(U\le1+9+145=155\), and therefore
\[
p(G,\ell)\ge\frac{101}{256}\ge\frac{94}{256}=\frac{47}{128}.
\]
This proves every conclusion of the exact contract, for every allowed graph and every bijective labelling.

## Dependencies and scope

All auxiliary assertions used above are proved in this document. The only mathematical input assumptions are the exact contract and its object definitions. The accepted brief supplied only the named mechanism. The fixed statement supplied campaign scope and was not used as a theorem. No external references or computations were used.

The argument covers all original bit assignments by the two-to-one quotient explained in Section 1, treats the empty cut explicitly, permits arbitrary bijective labels, and requires only the graph hypotheses in the contract. It asserts no token-score inequality and no resolution of the full hat-problem target.
