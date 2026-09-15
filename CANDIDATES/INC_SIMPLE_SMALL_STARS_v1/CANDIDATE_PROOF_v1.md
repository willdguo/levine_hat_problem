# Vertex-star overlap bound for small connected simple graphs — version 1

Status: **candidate**. This label applies to the theorem and every auxiliary assertion below. Promoted dependencies: none.

Exact claim contract: `INC-SIMPLE-SMALL-STARS-001`, `CLAIM_CONTRACT_v1.md`, version 1.

## Theorem and conventions

Let \(G=(B,E)\) be a finite connected simple graph with \(|E|=15\) and \(C=|B|\in\{7,8,9\}\), and let \(\ell:E\to\mathbb F_2^4\setminus\{0\}\) be any bijection. Assign independent uniform bits \(\varepsilon_v\in\mathbb F_2\) to the vertices and set
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\},\qquad
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}\quad(z\ne0).
\]
Then
\[
p(G,\ell):=\Pr\bigl(D_\varepsilon\text{ is contained in no }Q_z\bigr)
\ge
\begin{cases}
1/2,&C=7,\\
13/32,&C=8,\\
47/128,&C=9.
\end{cases}
\]
The empty support is contained in every \(Q_z\), and the probability is taken over all \(2^C\) vertex-bit assignments. Only connectedness, simplicity, the stated vertex and edge counts, and the label bijection are assumed.

## 1. Cuts, hyperplane ranks, and initial incidences

For \(S\subseteq B\), let \(\delta(S)\) be the set of edges with exactly one endpoint in \(S\). Identify complementary vertex sets when counting edge cuts. For any \(S,T\subseteq B\), the edge-set symmetric difference satisfies
\[
\delta(S)\mathbin\triangle\delta(T)=\delta(S\mathbin\triangle T).
\]
Connectedness therefore gives
\[
\delta(S)=\delta(T)\quad\Longleftrightarrow\quad S=T\text{ or }S=B\setminus T.
\]
Indeed, a vertex set with empty edge boundary is either empty or all of \(B\). Hence the vertex bits induce the uniform distribution on the \(2^{C-1}\) distinct cuts, each having exactly two preimages.

Call a cut good when its label set is contained in at least one \(Q_z\), and let \(U\) count all distinct good cuts, including the empty cut. Thus
\[
p(G,\ell)=1-\frac{U}{2^{C-1}}.
\tag{1}
\]
For every nonzero \(z\in\mathbb F_2^4\), define the linear hyperplane and spanning subgraph
\[
H_z=\{a\in\mathbb F_2^4:a\cdot z=0\},\qquad
G_z=(B,\{e\in E:\ell(e)\in H_z\}).
\]
There are fifteen such hyperplanes. Each \(H_z\) contains seven nonzero vectors, so every \(G_z\) has exactly seven edges. Let \(c_z\) be its component count, including isolated vertices, and let \(r_z=C-c_z\) be its graphic rank.

A cut is supported in \(Q_z\) exactly when its vertex bits are constant on every component of \(G_z\). These component assignments give \(2^{c_z}\) vertex assignments and therefore \(2^{c_z-1}\) distinct cuts. Exactly one is empty. Thus \(G_z\) contributes
\[
2^{C-r_z-1}-1
\]
incidences with nonempty good cuts.

A simple graph of graphic rank at most three has at most six edges. To see this, if its nontrivial components have ranks \(s_1,\ldots,s_t\), they have \(s_j+1\) vertices, and their combined edge count is at most
\[
\sum_{j=1}^t\binom{s_j+1}{2}
\le\binom{1+\sum_{j=1}^t s_j}{2}.
\]
The inequality follows by repeated application of
\[
\binom{x+y+1}{2}-\binom{x+1}{2}-\binom{y+1}{2}=xy\ge0
\]
for nonnegative integers \(x,y\). Consequently \(r_z\ge4\).

Define
\[
S_0=\sum_{z\ne0}\bigl(2^{C-r_z-1}-1\bigr),\qquad
a=\#\{z\ne0:r_z=4\}.
\]
The contribution is decreasing in \(r_z\). At ranks four and five its values are respectively \((3,1)\), \((7,3)\), and \((15,7)\) when \(C=7,8,9\). Bounding all ranks at least five by their rank-five value gives
\[
S_0\le
\begin{cases}
15+2a,&C=7,\\
45+4a,&C=8,\\
105+8a,&C=9.
\end{cases}
\tag{2}
\]

## 2. Subtracting repeated vertex stars

Let \(i_z\) count isolated vertices of \(G_z\), let \(m_v\) count those \(G_z\) in which vertex \(v\) is isolated, and set
\[
I=\sum_{z\ne0}i_z=\sum_{v\in B}m_v,\qquad
N=\#\{v\in B:m_v>0\}\le C.
\]
The singleton cut \(\delta(\{v\})\) is contained in \(Q_z\) exactly when \(v\) is isolated in \(G_z\), so it is counted in exactly \(m_v\) terms of \(S_0\). All singleton cuts are nonempty, since \(G\) is connected. They are pairwise distinct: equality for distinct \(u,v\) would imply \(\delta(\{u,v\})=\varnothing\), impossible in a connected graph with \(C\ge7\).

For a nonempty good cut \(D\), denote its incidence multiplicity in \(S_0\) by \(h(D)\ge1\). Then
\[
S_0-(U-1)=\sum_{D\text{ nonempty good}}(h(D)-1)
\ge\sum_{v:m_v>0}(m_v-1)=I-N.
\]
The singleton cuts are a subset of the distinct nonempty good cuts, so this subtraction counts no excess multiplicity twice. Hence
\[
U\le1+S_0-I+N.
\tag{3}
\]

Let \(K\) be the number of complete four-vertex subgraphs of \(G\). We next prove
\[
(C-5)a\le I+K.
\tag{4}
\]
Consider a simple graph with seven edges and graphic rank four, such as a rank-four \(G_z\). If it has a component of rank four, this is its sole nontrivial component, uses five vertices, and leaves exactly \(C-5\) isolated vertices. If its largest component rank is three, the remaining nontrivial component ranks have sum one. Seven edges can then occur only as a complete four-vertex component with six edges and a separate single edge, leaving \(C-6\) isolated vertices. If all component ranks are at most two, the possible partitions of total rank four are \(2+2\), \(2+1+1\), or \(1+1+1+1\), allowing at most six, five, or four edges respectively; thus this last possibility is excluded.

Each fixed complete four-vertex subgraph can occur in at most one \(G_z\). Its six distinct nonzero labels span a subspace of dimension at least three, since a binary subspace of dimension at most two has at most three nonzero elements. The orthogonal complement of a subspace of dimension at least three in \(\mathbb F_2^4\) has dimension at most one and hence contains at most one nonzero vector. Any \(z\) whose \(G_z\) contains this clique must lie in that orthogonal complement.

Let \(b\) count the rank-four \(G_z\) of the second type. Each supplies its complete four-vertex component, and no such clique is supplied twice; hence \(b\le K\). The rank-four terms in \(I\) alone contribute
\[
(C-5)(a-b)+(C-6)b=(C-5)a-b.
\]
All other terms in \(I\) are nonnegative, giving (4).

Combining (2), (3), and (4) gives
\[
U\le
\begin{cases}
16+N+K,&C=7,\\[2pt]
46+N+(I+4K)/3,&C=8,\\[2pt]
106+N+I+2K,&C=9.
\end{cases}
\tag{5}
\]
Indeed, the intermediate expressions are \(16+2a-I+N\), \(46+4a-I+N\), and \(106+8a-I+N\); substitute \(2a\le I+K\), \(3a\le I+K\), and \(4a\le I+K\), respectively.

## 3. Bounding complete four-vertex subgraphs by cycle rank

We prove
\[
K\le
\begin{cases}
9,&C=7,\\
6,&C=8,\\
5,&C=9.
\end{cases}
\tag{6}
\]
For any finite graph \(J\), define its cycle rank by
\[
\kappa(J)=|E(J)|-|V(J)|+c(J),
\]
where \(c(J)\) includes isolated vertices and the empty graph has zero components. Repeatedly delete a vertex of current degree at most three until the graph is empty or has minimum degree at least four. Let \(F\) be the terminal graph and let \(t\) count the complete four-vertex subgraphs lost during these deletions.

A deletion of degree at most two loses no such clique. A deletion of degree three loses exactly one clique if its three neighbors form a triangle, and otherwise loses none. In a deletion losing a clique, the remaining neighbors stay connected by their triangle, so the current component does not split; with three edges and one vertex deleted, cycle rank decreases by exactly two.

Every other deletion has nonnegative cycle-rank decrease. If a positive-degree vertex of degree \(d\) is deleted and its component becomes \(q\) components, each resulting component contains a former neighbor: a path from any remaining vertex to the deleted vertex supplies such a neighbor. Thus \(q\le d\). The edge count decreases by \(d\), the vertex count by one, and the total component count changes by \(q-1\), so the cycle-rank decrease is \(d-q\ge0\). Deleting an isolated vertex decreases both the vertex and component counts by one, changing neither cycle rank nor clique count. Since \(G\) is connected and has fifteen edges,
\[
K=K(F)+t,\qquad
2t\le16-C-\kappa(F).
\tag{7}
\]

If \(F\) is empty, this gives \(K\le\lfloor(16-C)/2\rfloor\), namely \(4,4,3\) for \(C=7,8,9\); these satisfy (6). Suppose henceforth that \(F\) is nonempty. Each component of minimum degree at least four has at least five vertices. As there are at most nine vertices in total, \(F\) is connected. Write \(n_0=|V(F)|\) and \(m_0=|E(F)|\). Minimum degree four gives \(n_0\ge5\) and \(m_0\ge2n_0\). As \(m_0\le15\), it follows that \(n_0\le7\).

Since \(F\) is the induced graph on the surviving vertices and is connected, contracting it to one vertex in the connected original graph produces a connected multigraph with \(C-n_0+1\) vertices and \(15-m_0\) edges. A connected multigraph has at least its vertex count minus one edges: grow a connected set from one vertex, adding a new vertex along an edge until all vertices are included. Therefore
\[
m_0\le15-(C-n_0).
\tag{8}
\]

If \(n_0=5\), minimum degree four makes \(F\) the complete graph. Then \(m_0=10\), \(K(F)=\binom54=5\), and \(\kappa(F)=10-5+1=6\). Equation (7) bounds \(t\) by \(1,1,0\) for \(C=7,8,9\), and thus bounds \(K\) by \(6,6,5\).

If \(n_0=6\), the complement of \(F\) has maximum degree at most one, so its missing edges are a matching. Here \(m_0\ge12\) and (8) gives \(m_0\le21-C\le14\). The possibilities and clique counts are

| \(m_0\) | Missing matching size | \(K(F)\) | \(\kappa(F)=m_0-5\) |
|---|---|---|---|
| \(12\) | \(3\) | \(0\) | \(7\) |
| \(13\) | \(2\) | \(4\) | \(8\) |
| \(14\) | \(1\) | \(9\) | \(9\) |

For three missing pairs, a clique can take at most one endpoint from each pair, so no four-vertex clique exists. For two missing pairs, it must use both vertices outside the pairs and one endpoint from each pair, giving \(2\cdot2=4\) choices. For one missing pair, remove the \(\binom42=6\) four-sets containing that pair from all \(\binom64=15\) four-sets, leaving nine.

For \(C=7\), (7) gives \(t\le1,0,0\) in these three rows, and therefore \(K\le1,4,9\). For \(C=8\), (8) permits only the first two rows, and (7) gives \(t=0\), so \(K\le0,4\). For \(C=9\), (8) permits only the first row and (7) gives \(t=0\), so \(K=0\).

If \(n_0=7\), minimum degree and (8) give
\[
14\le m_0\le22-C.
\]
For \(C=9\) this is impossible. For \(C=8\), only \(m_0=14\) is possible; for \(C=7\), only \(m_0=14\) or \(15\) is possible. Let \(\overline F\) be the complement on these seven vertices. Its maximum degree is at most two. The four-vertex cliques in \(F\) are precisely the independent four-sets in \(\overline F\).

When \(m_0=14\), the complement has seven edges, and its degree sum fourteen together with maximum degree two forces every degree to be two. It is a disjoint union of simple cycles on seven vertices. The only component-size decompositions into integers at least three are \(7\) and \(3+4\). Thus \(\overline F\) is either a seven-cycle or a disjoint triangle and four-cycle. A cycle of length \(j\) has at most \(\lfloor j/2\rfloor\) independent vertices, because each chosen vertex must be followed cyclically by an unchosen one. Both possibilities therefore have independence number three, and \(K(F)=0\).

When \(m_0=15\), the complement has six edges and seven vertices, with every component a path or a cycle; isolated vertices count as one-vertex paths. Each path contributes one more vertex than edge, and each cycle contributes equally many, so there is exactly one path component. The possible components are exhaustively
\[
P_7,\quad P_4\sqcup C_3,\quad P_3\sqcup C_4,\quad
P_2\sqcup C_5,\quad P_1\sqcup C_6,\quad P_1\sqcup C_3\sqcup C_3.
\]
Here \(P_j\) is a path on \(j\) vertices and \(C_j\) is a cycle on \(j\) vertices. To see the list is exhaustive, the sole path has between one and seven vertices. The remaining vertices, if any, split into cycle sizes at least three: path sizes seven, four, three, two, and one give exactly the listed options; path sizes five and six leave too few vertices for a cycle.

Their independent four-set counts are respectively
\[
1,\quad0,\quad2,\quad0,\quad2,\quad0.
\]
On \(P_7\), four independent vertices require all three gaps between successive selected vertices and leave no room for any extra vertex, giving only positions \(1,3,5,7\). In \(P_3\sqcup C_4\), the two path endpoints and either of the two alternating cycle pairs are required. In \(P_1\sqcup C_6\), the isolated vertex and either of the two alternating triples of the six-cycle are required. In \(P_4\sqcup C_3\), \(P_2\sqcup C_5\), and \(P_1\sqcup C_3\sqcup C_3\), the maximum independent-set sizes are respectively \(2+1\), \(1+2\), and \(1+1+1\), all three. Consequently \(K(F)\le2\) when \(m_0=15\).

For \(n_0=7\), cycle rank is \(\kappa(F)=m_0-6\). If \(C=7,m_0=14\), (7) gives \(2t\le1\); if \(C=7,m_0=15\) or \(C=8,m_0=14\), it gives \(2t\le0\). In every permitted case \(t=0\). This completes all terminal-graph cases and proves (6).

## 4. Bounding isolated-vertex incidences

For each vertex \(v\), let \(d_v\) be its degree in \(G\). It has \(d_v\) distinct nonzero incident labels. The number \(m_v\) counts the solutions of
\[
\ell(e)\cdot z=1\qquad\text{for every edge }e\text{ incident to }v.
\tag{9}
\]
If the system is inconsistent, \(m_v=0\). Otherwise, if the incident labels span a subspace of dimension \(r\), the solution set is a translate of an orthogonal subspace of dimension \(4-r\), hence has \(2^{4-r}\) elements. None is zero. For any solution, the dot product with that solution is a nonzero linear functional on the incident-label span. Such a functional takes the value one on exactly \(2^{r-1}\) vectors: translation by a vector where it is one bijects its zero and one fibers. The \(d_v\) distinct labels all lie in its one fiber, so \(d_v\le2^{r-1}\). It follows that
\[
m_v\le
\begin{cases}
8,&d_v=1,\\
4,&d_v=2,\\
2,&d_v\in\{3,4\},\\
1,&d_v\in\{5,6,7,8\}.
\end{cases}
\tag{10}
\]
All degrees are positive by connectedness, they are at most \(C-1\) by simplicity, and their sum is thirty.

When \(C=8\), the degrees range from one to seven. In order of degree, the upper bounds in (10) are \(8,4,2,2,1,1,1\), each at most the corresponding value \(8,7,6,5,4,3,2\) of \(9-d_v\). Therefore
\[
I\le\sum_{v\in B}(9-d_v)=72-30=42.
\tag{11}
\]

When \(C=9\), we prove
\[
I\le37.
\tag{12}
\]
Let \(a_1\) and \(a_2\) be the numbers of degree-one and degree-two vertices, and put \(L=a_1+a_2\). First, \(a_1\le3\). If four degree-one vertices were selected, their incident edges would number at most four, and all remaining edges would lie among the other five vertices, numbering at most \(\binom52=10\). This would allow at most fourteen edges, contradicting \(|E|=15\).

Also \(L\le7\): if eight vertices had degree at most two, they would contribute at most sixteen to the degree sum, and the remaining vertex would contribute at most eight, giving total at most twenty-four rather than thirty.

Every edge either lies among the \(9-L\) vertices of degree at least three or has an endpoint among the \(L\) other vertices. Counting the latter by their degree sum is an upper bound, even if an edge is counted twice. Hence
\[
15\le\binom{9-L}{2}+a_1+2a_2
=\binom{9-L}{2}+2L-a_1.
\tag{13}
\]
For \(L=5,6,7\), the right-hand sides are respectively \(16-a_1\), \(15-a_1\), and \(15-a_1\). Together with \(a_1\le3\) and \(L\le7\), this gives the exhaustive restrictions

| \(a_1\) | Upper bound on \(L\) | Upper bound on \(a_2\) |
|---|---|---|
| \(3\) | \(4\) | \(1\) |
| \(2\) | \(4\) | \(2\) |
| \(1\) | \(5\) | \(4\) |
| \(0\) | \(7\) | \(7\) |

For example, if \(a_1\ge2\), every \(L\in\{5,6,7\}\) violates (13); if \(a_1=1\), both \(L=6\) and \(L=7\) violate it. From (10), bounding every remaining vertex contribution by two gives
\[
I\le8a_1+4a_2+2(9-a_1-a_2)=18+6a_1+2a_2.
\tag{14}
\]
For \(a_1=2,1,0\), this is at most \(34,32,32\), respectively. For \(a_1=3,a_2=0\), it is at most \(36\). The only remaining subcase is \(a_1=3,a_2=1\), where (14) is \(38\). The other five vertices then have degree sum \(30-3-2=25\). At least one of them has degree at least five, since five degrees at most four would sum to at most twenty. Its contribution in (10) is at most one instead of two, lowering the bound to \(37\). This proves (12).

## 5. Final bounds

If \(C=7\), use (5), \(N\le7\), and (6):
\[
U\le16+7+9=32,\qquad
p(G,\ell)\ge1-\frac{32}{64}=\frac12.
\]
If \(C=8\), use (5), \(N\le8\), (6), and (11):
\[
U\le46+8+\frac{42+4\cdot6}{3}=76,\qquad
p(G,\ell)\ge1-\frac{76}{128}=\frac{52}{128}=\frac{13}{32}.
\]
If \(C=9\), use (5), \(N\le9\), (6), and (12):
\[
U\le106+9+37+2\cdot5=162,\qquad
p(G,\ell)\ge1-\frac{162}{256}=\frac{94}{256}=\frac{47}{128}.
\]
These arguments cover every bijective labelling and all vertex-bit assignments, including the two constant assignments giving the empty cut. They permit bridges and low-degree vertices in the connected simple graph. No score or sharpness property is used, and no conclusion about the full hat-problem target is asserted here.
