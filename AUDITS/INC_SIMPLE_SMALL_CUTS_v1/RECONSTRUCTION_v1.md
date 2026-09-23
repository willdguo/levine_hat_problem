# Independent proof-blind reconstruction — version 1

Status: **candidate**.

Exact claim contract reconstructed: `INC-SIMPLE-SMALL-CUTS-001`, `CLAIM_CONTRACT_v1.md`, SHA256 `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503`.

Accepted reconstruction brief: `PREAUDIT_BRIEF_v2.md`, SHA256 `5178efbf7e38d0a6092fa69a3a23c4b4298461f5b00645931e582d8f8dc38d65`.

Promoted dependencies: none. This is an original argument for the contract, not a verdict on an unseen candidate. Its complete input manifest is `RECON_INPUT_MANIFEST_v1.md` in this directory. No finite experiment is a premise of the argument.

## Statement

Let \(G=(B,E)\) be a finite connected simple graph with \(15\) edges and \(C\in\{7,8,9\}\) vertices. Let \(\ell:E\to\mathbb F_2^4\setminus\{0\}\) be a bijection. For independent uniform vertex bits \(\varepsilon_v\), let
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\}.
\]
For every nonzero \(z\in\mathbb F_2^4\), let \(Q_z=\{a:a\cdot z=1\}\). We prove
\[
\Pr\bigl(D_\varepsilon\text{ is contained in no }Q_z\bigr)
\ge
\begin{cases}
25/64,&C=7,\\
13/32,&C=8,\\
47/128,&C=9.
\end{cases}
\]
The proof in fact gives \(1/2\) in the first case.

## 1. Cuts and hyperplane ranks

For \(S\subseteq B\), write \(\delta(S)\) for the set of edges with exactly one endpoint in \(S\). We count distinct edge cuts, identifying \(S\) with its complement. Because \(G\) is connected,
\[
\delta(S)=\delta(T)\quad\Longleftrightarrow\quad S=T\text{ or }S=B\setminus T.
\]
Indeed, equality implies \(\delta(S\mathbin\triangle T)=\varnothing\), and a connected graph has no nontrivial subset with empty boundary. Consequently the independent vertex bits induce the uniform distribution on the \(2^{C-1}\) distinct cuts.

Call a cut good if its label set is contained in at least one \(Q_z\), and let \(U\) be the number of distinct good cuts, including the empty cut. Then the probability in the statement is exactly
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\]

Let \(G_z\) be the spanning subgraph whose edges have labels in the linear hyperplane
\[
H_z=\{a:a\cdot z=0\}.
\]
Each \(G_z\) has exactly \(7\) edges. Let \(r_z=C-c_z\), where \(c_z\) is its number of connected components, including isolated vertices. This is its graphic rank. A cut is supported in \(Q_z\) precisely when its vertex bits are constant on every component of \(G_z\). There are thus exactly \(2^{c_z-1}\) such cuts, of which
\[
2^{C-r_z-1}-1
\]
are nonempty.

Every simple graph of graphic rank at most \(3\) has at most \(6\) edges: if its nontrivial component ranks are \(s_1,\ldots,s_t\), its number of edges is at most
\[
\sum_{j=1}^t\binom{s_j+1}{2}\le\binom{1+\sum_{j=1}^t s_j}{2}.
\]
The displayed inequality follows by repeatedly using
\(\binom{x+1}{2}+\binom{y+1}{2}\le\binom{x+y+1}{2}\) for nonnegative integers \(x,y\). Hence \(r_z\ge4\).

Put
\[
S_0=\sum_{z\ne0}\bigl(2^{C-r_z-1}-1\bigr),
\qquad
 a=\#\{z\ne0:r_z=4\}.
\]
For ranks at least \(5\), use the value at rank \(5\) as an upper bound. This gives
\[
S_0\le
\begin{cases}
15+2a,&C=7,\\
45+4a,&C=8,\\
105+8a,&C=9.
\end{cases}
\tag{1}
\]
These are upper bounds on incidences of nonempty good cuts with hyperplanes, before removing repeated cuts.

## 2. Isolated vertices, small cuts, and complete four-vertex subgraphs

Let \(i_z\) be the number of isolated vertices of \(G_z\), and set
\[
I=\sum_{z\ne0}i_z.
\]
For a vertex \(v\), let \(m_v\) be the number of hyperplanes \(G_z\) in which it is isolated. Thus \(I=\sum_v m_v\). Let \(N=\#\{v:m_v>0\}\), so \(N\le C\).

The singleton cut \(\delta(\{v\})\) occurs in exactly \(m_v\) terms counted by \(S_0\). These singleton cuts are nonempty and pairwise distinct. Nonemptiness follows from connectedness. If two distinct vertices had the same singleton cut, then \(\delta(\{u,v\})\) would be empty, contrary to connectedness and \(C\ge7\). Removing the excess multiplicities of just these cuts is therefore valid and gives
\[
U\le 1+S_0-\sum_{v:m_v>0}(m_v-1)
  =1+S_0-I+N.
\tag{2}
\]
Other repeated cuts can only decrease the union size further.

Let \(K\) denote the number of complete four-vertex subgraphs of \(G\). We claim
\[
(C-5)a\le I+K.
\tag{3}
\]
To prove it, classify a simple seven-edge graph of graphic rank \(4\). If one component has rank \(4\), it is the sole nontrivial component, has five vertices, and all other vertices are isolated. If the largest component rank is \(3\), the only way to reach seven edges is to have a complete four-vertex component with six edges and a separate single edge. If every component rank is at most \(2\), there can be at most six edges at total rank \(4\), which is impossible. Thus a rank-four \(G_z\) has either \(C-5\) isolated vertices, or \(C-6\) isolated vertices and a complete four-vertex component.

Each fixed complete four-vertex subgraph of \(G\) can occur in at most one \(G_z\). Its six distinct nonzero edge labels span a space of dimension at least \(3\), because a two-dimensional binary vector space has only three nonzero elements. There is at most one nonzero vector orthogonal to a subspace of dimension at least \(3\) in \(\mathbb F_2^4\). Therefore the number of rank-four hyperplanes of the second type is at most \(K\). Summing their isolation counts proves (3).

Combining (1), (2), and (3) yields
\[
U\le
\begin{cases}
16+N+K,&C=7,\\[2pt]
46+N+(I+4K)/3,&C=8,\\[2pt]
106+N+I+2K,&C=9.
\end{cases}
\tag{4}
\]
It remains to bound \(K\), and in the last two cases \(I\).

## 3. Clique bounds from deletion and cycle rank

We prove
\[
K\le
\begin{cases}
9,&C=7,\\
6,&C=8,\\
5,&C=9.
\end{cases}
\tag{5}
\]
For any finite graph \(F\), define its cycle rank by
\[
\kappa(F)=|E(F)|-|V(F)|+c(F),
\]
where the empty graph has zero components. Repeatedly delete any vertex of current degree at most \(3\), stopping when the graph is empty or has minimum degree at least \(4\). Denote the terminal graph by \(F\), and let \(t\) be the number of complete four-vertex subgraphs lost during deletion.

A deletion of degree at most \(2\) loses no such subgraph. A deletion of degree \(3\) loses exactly one if and only if its three neighbors form a triangle; otherwise it loses none. In a deletion that loses a clique, the neighbors remain connected to one another after deletion, so the current connected component does not split. That deletion reduces cycle rank by exactly \(2\).

Every other deletion has nonnegative cycle-rank decrease. For completeness, if the deleted vertex has positive degree \(d\) and its component splits into \(q\) components afterward, then the decrease is \(d-q\ge0\), because every resulting component contains a former neighbor. Deleting an isolated vertex changes neither cycle rank nor the number of cliques. Since the original graph is connected,
\[
K=K(F)+t,
\qquad
2t\le 16-C-\kappa(F).
\tag{6}
\]

If \(F\) is empty, (6) gives \(K\le\lfloor(16-C)/2\rfloor\), which is sufficient for (5). If it is nonempty, minimum degree at least \(4\) forces every component to have at least five vertices. Since there are at most nine vertices altogether, \(F\) has only one component. It has at least five and at most seven vertices: eight vertices of minimum degree four would already require at least sixteen edges.

Write \(n_0=|V(F)|\) and \(m_0=|E(F)|\). Connectedness of the original graph implies
\[
m_0\le15-(C-n_0).
\tag{7}
\]
Indeed, contract the connected graph \(F\) to one vertex in \(G\). The resulting connected multigraph has \(C-n_0+1\) vertices, so its \(15-m_0\) edges number at least \(C-n_0\).

If \(n_0=5\), then \(F\) is complete, with \(m_0=10\), \(K(F)=5\), and \(\kappa(F)=6\). Equation (6) gives \(K\le6,6,5\) for the three values of \(C\), respectively.

If \(n_0=6\), the complement of \(F\) has maximum degree at most one, so its missing edges form a matching. By (7), \(m_0\le21-C\le14\); minimum degree four gives \(m_0\ge12\). The complete list is

| \(m_0\) | Missing matching size | \(K(F)\) | \(\kappa(F)\) |
|---|---|---|---|
| \(12\) | \(3\) | \(0\) | \(7\) |
| \(13\) | \(2\) | \(4\) | \(8\) |
| \(14\) | \(1\) | \(9\) | \(9\) |

For the first row, a clique can take at most one endpoint from each of three missing pairs, so cannot have four vertices. For the second row, it must take the two vertices outside the missing pairs and one endpoint from each pair, giving four choices. For the last row, the count is \(\binom64-\binom42=9\).

When \(C=7\), all three rows are possible and (6) bounds \(K\) by \(1,4,9\), respectively. When \(C=8\), (7) permits only the first two rows and (6) bounds \(K\) by \(0,4\). When \(C=9\), only the first row is possible and \(K=0\). All satisfy (5).

Finally, let \(n_0=7\). Minimum degree four and (7) give
\[
14\le m_0\le22-C.
\]
Thus this case is impossible for \(C=9\); only \(m_0=14\) is possible for \(C=8\); and \(m_0\in\{14,15\}\) is possible for \(C=7\). The complement has maximum degree at most two. We count its independent sets of size four, which are precisely the cliques counted by \(K(F)\).

If \(m_0=14\), the complement has seven edges on seven vertices and maximum degree two, hence is a disjoint union of cycles. Its possibilities are a cycle of length seven or disjoint cycles of lengths three and four. Neither has an independent set of size four, so \(K(F)=0\).

If \(m_0=15\), the complement has six edges on seven vertices and maximum degree two. Its components are paths and cycles, with isolated vertices counted as paths. The number of path components equals vertices minus edges, hence equals one. Up to component order, the complete list is
\[
P_7,\quad P_4\sqcup C_3,\quad P_3\sqcup C_4,
\quad P_2\sqcup C_5,\quad P_1\sqcup C_6,
\quad P_1\sqcup C_3\sqcup C_3.
\]
Here \(P_j\) denotes a path on \(j\) vertices, and \(C_j\) a cycle on \(j\) vertices. Their numbers of independent four-vertex sets are, in the same order,
\[
1,\quad0,\quad2,\quad0,\quad2,\quad0.
\]
These counts follow directly: \(P_7\) has the single alternating four-set; in \(P_3\sqcup C_4\), both path endpoints and either alternating pair of the cycle are necessary; in \(P_1\sqcup C_6\), the isolated vertex and either alternating triple of the cycle are necessary. The other three graphs have independence number at most three. Thus \(K(F)\le2\).

In these seven-vertex cases, \(\kappa(F)=m_0-6\) is \(8\) or \(9\), so (6) gives \(t=0\) whenever the case is permitted. This completes the exhaustive proof of (5).

## 4. Bounds on isolated-vertex incidences

Let \(d_v\) be the degree of \(v\) in the original graph. Its \(d_v\) incident edges have distinct nonzero labels. The condition counted by \(m_v\) is the linear system
\[
\ell(e)\cdot z=1\qquad\text{for every edge }e\text{ incident to }v.
\]
If this system is inconsistent, \(m_v=0\). If it is consistent and the incident labels span a space of dimension \(r\), its number of solutions is \(2^{4-r}\), and zero is not among them. A nonzero linear functional on an \(r\)-dimensional binary space takes the value one on exactly \(2^{r-1}\) elements. Therefore consistency also forces
\[
d_v\le2^{r-1}.
\]
It follows that
\[
m_v\le
\begin{cases}
8,&d_v=1,\\
4,&d_v=2,\\
2,&d_v\in\{3,4\},\\
1,&d_v\in\{5,6,7,8\}.
\end{cases}
\tag{8}
\]
All vertices have positive degree, by connectedness, and their degrees sum to \(30\).

For \(C=8\), degrees are at most seven. Each bound in (8) is at most \(9-d_v\). Consequently
\[
I=\sum_v m_v\le\sum_v(9-d_v)=72-30=42.
\tag{9}
\]

For \(C=9\), we prove
\[
I\le37.
\tag{10}
\]
Let \(a_1\) and \(a_2\) be the numbers of vertices of degree one and two, and put \(L=a_1+a_2\). At most three vertices can have degree one. If there were at least four, choose four of them; the remaining five vertices span at most ten edges, while at most four edges have an endpoint among the chosen degree-one vertices. This would give at most fourteen edges, a contradiction.

Also \(L\le7\). If at least eight vertices had degree at most two, their degree sum would be at most sixteen, and the remaining vertex would have degree at most eight, contradicting the total degree sum thirty.

All edges either have both endpoints among the \(9-L\) vertices of degree at least three, or have an endpoint among the \(L\) low-degree vertices. Hence
\[
15\le\binom{9-L}{2}+a_1+2a_2
   =\binom{9-L}{2}+2L-a_1.
\tag{11}
\]
This remains an upper bound even when edges between low-degree vertices are counted twice in the degree sum. For \(L=5,6,7\), the right-hand side of (11) is respectively \(16-a_1,15-a_1,15-a_1\). Thus:

- If \(a_1=3\), then \(L\le4\), so \(a_2\le1\).
- If \(a_1=2\), then \(L\le4\), so \(a_2\le2\).
- If \(a_1=1\), then \(L\le5\), so \(a_2\le4\).
- If \(a_1=0\), then \(a_2\le7\).

Using (8),
\[
I\le8a_1+4a_2+2(9-a_1-a_2)=18+6a_1+2a_2.
\tag{12}
\]
The last three cases give bounds \(34,32,32\), respectively. The first case with \(a_2=0\) gives \(36\). In its only remaining subcase, \(a_1=3\) and \(a_2=1\), the other five vertices have degree sum \(25\), so at least one has degree at least five. Its contribution in (8) is at most one rather than two, improving (12) from \(38\) to \(37\). This proves (10).

## 5. The three required probabilities

For \(C=7\), use (4), \(N\le7\), and (5):
\[
U\le16+7+9=32.
\]
Therefore
\[
p(G,\ell)\ge1-\frac{32}{64}=\frac12\ge\frac{25}{64}.
\]

For \(C=8\), use (4), \(N\le8\), (5), and (9):
\[
U\le46+8+\frac{42+4\cdot6}{3}=76.
\]
Therefore
\[
p(G,\ell)\ge1-\frac{76}{128}=\frac{52}{128}=\frac{13}{32}.
\]

For \(C=9\), use (4), \(N\le9\), (5), and (10):
\[
U\le106+9+37+2\cdot5=162.
\]
Therefore
\[
p(G,\ell)\ge1-\frac{162}{256}=\frac{94}{256}=\frac{47}{128}.
\]

Every argument above applies to every edge-label bijection. It treats the empty cut as good, uses all original vertex-bit assignments through the exact two-to-one cut correspondence, permits bridges and low-degree vertices in the connected simple graph, and uses no assumption about hat scores or sharpness. This completes the reconstruction of all required outputs of the exact contract.
