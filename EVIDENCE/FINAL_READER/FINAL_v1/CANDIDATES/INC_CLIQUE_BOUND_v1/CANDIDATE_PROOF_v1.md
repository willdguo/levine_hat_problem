# Candidate proof — `INC-CLIQUE-BOUND-001`, version 1

Status: **candidate**. Every mathematical assertion in this file has status **candidate**. Promoted dependencies: none. This standalone argument is a proof-author extraction and requires a fresh verification cadence; its authoring source confers no verification status.

## Theorem and conventions

Let \(G=(B,E)\) be a finite connected simple undirected graph, where an edge is an unordered pair of distinct vertices and no edge is repeated. Suppose \(|E|=15\) and \(C=|B|\in\{7,8,9\}\). A copy of \(K_4\) is a four-element subset of \(B\) all of whose two-element subsets belong to \(E\). Write \(k_4(G)\) for the number of these subsets. Then
\[
\begin{aligned}
C=7&\implies k_4(G)\le9,\\
C=8&\implies k_4(G)\le6,\\
C=9&\implies k_4(G)\le5.
\end{aligned}
\]

## Neighbor transfers

For a graph \(F\), let \(N_F(x)\) be the set of vertices adjacent to \(x\). A vertex is universal if it is adjacent to every other vertex. Fix a vertex \(u\) of a finite connected simple graph \(F\), and take any neighbor \(v\) of \(u\). Define
\[
W=N_F(v)\setminus\bigl(N_F(u)\cup\{u\}\bigr).
\]
Form \(F'\) on the same vertex set by removing the edges \(vw\) for all \(w\in W\), adding the edges \(uw\) for all \(w\in W\), and leaving every other edge unchanged.

For each \(w\in W\), the vertices \(u,v,w\) are distinct: the definition excludes \(u\), and the open neighborhood \(N_F(v)\) excludes \(v\). The edge \(uw\) was absent in \(F\), whereas \(vw\) was present. Distinct choices of \(w\) give distinct removed edges and distinct added edges. No added edge equals a removed edge because \(w\ne u,v\). Consequently \(F'\) is simple and has exactly the same number of edges as \(F\). In particular, the edge \(uv\) is retained, and every old edge incident to \(u\) is retained.

The graph \(F'\) is connected. To see this, start with an \(F\)-path between any two vertices. Each edge that was not removed remains usable in \(F'\). If a removed edge has endpoints \(v,w\), replace that part of the path by the two edges of \(v,u,w\), both of which are present in \(F'\). Traversing the reverse edge uses the reverse two-edge walk. Making these replacements throughout gives a walk in \(F'\) with the same endpoints. A finite walk contains a path between its endpoints after successive removal of closed subwalks. Thus every pair of vertices remains connected.

We next prove
\[
k_4(F')\ge k_4(F).
\]
Call a four-vertex set destroyed if it is a clique of \(F\) but not of \(F'\). Every destroyed set contains a removed edge \(vw\) with \(w\in W\), so it contains \(v\). It does not contain \(u\), because the edge \(uw\) was absent in \(F\). Write the destroyed set as \(\{v\}\cup T\), where \(T\) has three vertices. The vertices of \(T\) are pairwise adjacent in \(F\); all three of these edges remain present because none is incident to \(v\). Each \(x\in T\) is a neighbor of \(v\), and \(x\ne u\). If \(x\in N_F(u)\), the edge \(ux\) is retained. Otherwise \(x\in W\), and the edge \(ux\) is added. Therefore \(\{u\}\cup T\) is a four-clique in \(F'\).

Moreover, \(T\) contains the vertex \(w\in W\) from the removed edge, so \(\{u\}\cup T\) was not a clique of \(F\). The replacement therefore maps destroyed cliques to newly created cliques. It is injective: deleting \(u\) and adjoining the fixed vertex \(v\) recovers the original set. Every original clique either survives or is destroyed, and every new clique either survives from \(F\) or is newly created. The injection proves that newly created cliques are at least as numerous as destroyed cliques, establishing the inequality.

Suppose now that the fixed vertex \(u\) is not universal in the current connected graph \(F\). Choose a vertex not adjacent to \(u\) and a shortest path from \(u\) to that vertex. The path has at least two edges. Write its first three vertices as \(u,v,w\). Its edges include \(uv\) and \(vw\), but \(uw\) is absent: an edge \(uw\) would shorten the chosen path. Hence \(w\in W\) for the transfer at the adjacent pair \(u,v\), and this \(W\) is nonempty. That transfer strictly increases the degree of \(u\), since it adds \(|W|\) previously absent incident edges and removes none of its incident edges.

Start with \(F=G\), keep the same fixed vertex \(u\), and perform such a nonempty transfer whenever \(u\) is not universal. Every step preserves connectedness, simplicity, and the edge count, and does not decrease \(k_4\). The degree of \(u\) strictly increases at every step and is bounded above by \(C-1\). There can therefore be only finitely many steps. The final graph \(G^*\) has \(u\) universal: otherwise the preceding shortest-path construction would provide another nonempty transfer, contradicting termination. Thus
\[
|E(G^*)|=15,\qquad |V(G^*)|=C,\qquad k_4(G)\le k_4(G^*).
\]

Delete the universal vertex \(u\) and its incident edges from \(G^*\), and let \(R\) be the resulting simple graph. No connectedness assertion about \(R\) is needed; it may have isolated vertices. Its edge count is
\[
|E(R)|=15-(C-1)=16-C.
\]
Let \(t(R)\) count three-element subsets whose vertices are pairwise adjacent. A four-clique of \(G^*\) containing \(u\) is uniquely the union of \(\{u\}\) and a triangle of \(R\), because \(u\) is universal. A four-clique avoiding \(u\) is precisely a four-clique of \(R\). These disjoint possibilities give
\[
k_4(G^*)=t(R)+k_4(R).
\tag{1}
\]

## Triangle estimates for graphs with at most nine edges

The following estimates apply to every finite simple graph \(F\), with no restriction on its number of vertices or connectedness. Define constants by
\[
\begin{array}{c|rrrrrrrrrr}
m&0&1&2&3&4&5&6&7&8&9\\ \hline
T_m&0&0&0&1&1&2&4&4&5&7
\end{array}
\]
We prove, by induction on the edge count \(m\), that
\[
|E(F)|=m\le9\quad\implies\quad t(F)\le T_m.
\]
The assertion holds for \(m=0,1,2\), since three distinct edges are necessary for a triangle.

For the induction step, let \(3\le m\le9\) and assume all smaller edge counts are proved. Remove all isolated vertices, which changes neither the edge count nor the triangle count. At least one vertex remains, and all remaining degrees are positive.

If \(m\le5\), some remaining vertex has degree at most two. Indeed, if every degree were at least three, simplicity would require at least four vertices; summing their degrees would give \(2m\ge3\cdot4=12\), contrary to \(m\le5\). If \(m\le9\), some remaining vertex has degree at most three. Otherwise every degree would be at least four, simplicity would require at least five vertices, and the degree sum would give \(2m\ge4\cdot5=20\), contrary to \(m\le9\). These degree-sum identities follow by counting each edge at its two endpoints.

Choose such a vertex of degree \(d\). The possible positive values are \(d\in\{1,2\}\) for \(3\le m\le5\), and \(d\in\{1,2,3\}\) for \(6\le m\le9\). A triangle containing that vertex determines a distinct unordered pair of its neighbors. There are at most \(\binom d2\) such pairs, whether or not every pair is adjacent. Deleting the vertex removes exactly \(d\) edges; all triangles not containing it survive. By induction the graph after deletion has at most \(T_{m-d}\) triangles. Hence
\[
t(F)\le T_{m-d}+\binom d2.
\]
Every possible recurrence value is displayed below. For each row the entries in the third column correspond, in order, to the degrees in the second column.
\[
\begin{array}{c|c|c|c}
m&\text{possible }d&\bigl(T_{m-d}+\binom d2\bigr)_d&T_m\\ \hline
3&(1,2)&(0,1)&1\\
4&(1,2)&(1,1)&1\\
5&(1,2)&(1,2)&2\\
6&(1,2,3)&(2,2,4)&4\\
7&(1,2,3)&(4,3,4)&4\\
8&(1,2,3)&(4,5,5)&5\\
9&(1,2,3)&(5,5,7)&7
\end{array}
\]
All displayed values are at most their row's \(T_m\). This proves the induction, including every allowable degree case. The table consists solely of the explicit integer inequalities of the proof; it has no computational premise.

## Four-clique estimates for graphs with seven, eight, or nine edges

Let \(F\) be any finite simple graph. Two distinct copies of \(K_4\) have at most three common vertices. Their edge sets have as their intersection exactly the edges joining pairs of common vertices, so they share at most \(\binom32=3\) edges. Since each clique has six edges, their union has at least \(6+6-3=9\) edges. Thus, when \(|E(F)|\) is seven or eight, the graph has at most one four-clique.

If \(|E(F)|=9\), it has at most two four-cliques. This is immediate if it has zero or one. Otherwise choose two distinct four-cliques. Their union already requires at least nine edges, so it uses all the edges of \(F\). Their intersection must have exactly three vertices: an intersection of at most two vertices would share at most one edge and require at least eleven union edges. Denote their common three-vertex set by \(T\) and their respective remaining vertices by \(a,b\). The graph on \(T\cup\{a,b\}\) contains every possible edge except \(ab\), and \(ab\) is absent because the other nine edges exhaust the edge count. There are no edges outside this five-vertex set, so every vertex outside it is isolated and cannot belong to a four-clique.

A four-element subset of \(T\cup\{a,b\}\) is a clique exactly when it does not contain both \(a\) and \(b\). The only such subsets are \(T\cup\{a\}\) and \(T\cup\{b\}\): omitting a vertex of \(T\) would retain both \(a\) and \(b\). These are exactly the original two cliques. Consequently
\[
\begin{aligned}
|E(F)|\in\{7,8\}&\implies k_4(F)\le1,\\
|E(F)|=9&\implies k_4(F)\le2.
\end{aligned}
\]

## Conclusion

Apply the triangle and four-clique estimates to the residual graph \(R\) in equation (1). Its edge count is respectively nine, eight, or seven as \(C\) is seven, eight, or nine. Therefore
\[
\begin{aligned}
C=7:&\quad k_4(G)\le k_4(G^*)=t(R)+k_4(R)\le7+2=9,\\
C=8:&\quad k_4(G)\le k_4(G^*)=t(R)+k_4(R)\le5+1=6,\\
C=9:&\quad k_4(G)\le k_4(G^*)=t(R)+k_4(R)\le4+1=5.
\end{aligned}
\]
These are all three asserted bounds. Every auxiliary fact used above is proved within this argument; there is no external theorem, source premise by reference, promoted dependency, or computational assumption.
