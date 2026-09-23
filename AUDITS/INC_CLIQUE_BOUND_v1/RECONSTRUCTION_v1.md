# Independent reconstruction — version 1

Status: **candidate**.

Exact claim identity:

    INC-CLIQUE-BOUND-001, CLAIM_CONTRACT_v1.md

This is a proof reconstructed from the accepted pre-audit brief and claim contract. The candidate proof was not read. There are no promoted dependencies and no external mathematical premises.

## Exact claim

Let \(G=(B,E)\) be any finite connected simple undirected graph with \(15\) edges and \(C=|B|\in\{7,8,9\}\). Write \(k_4(G)\) for the number of four-element vertex subsets spanning a complete graph. Then
\[
C=7\implies k_4(G)\le 9,\qquad
C=8\implies k_4(G)\le 6,\qquad
C=9\implies k_4(G)\le 5.
\]

Every clique is counted once by its vertex subset. No restrictions beyond those in this statement are imposed.

## 1. Neighbor transfer

For a graph \(F\), let \(N_F(w)\) be the set of vertices adjacent to \(w\). Suppose \(u\) and \(v\) are adjacent. Put
\[
S=N_F(u)\setminus\bigl(N_F(v)\cup\{v\}\bigr).
\]
Construct \(F'\) by deleting the edges \(\{u,s\}\) for \(s\in S\), and adding the edges \(\{v,s\}\) for \(s\in S\), leaving every other edge unchanged.

The graph remains simple: each added edge has distinct endpoints, and no added edge was already present because \(s\notin N_F(v)\). No two added edges coincide. Exactly \(|S|\) edges are removed and \(|S|\) are added, so the edge count is preserved. The edge \(\{u,v\}\) is preserved. Consequently, if \(F\) is connected, then \(F'\) is connected: replace each deleted edge \(\{u,s\}\) in any old path by the two-edge walk \(u,v,s\). Thus any two vertices still have a walk between them.

We next prove
\[
k_4(F')\ge k_4(F).
\]
A four-clique lost under the transfer must contain a deleted edge, so it has a vertex set \(Q\) containing \(u\) and at least one \(s\in S\). It does not contain \(v\), since \(\{v,s\}\) was absent in \(F\). Associate to this lost clique
\[
Q'=(Q\setminus\{u\})\cup\{v\}.
\]
All edges within \(Q\setminus\{u\}\) remain present, because only edges incident to \(u\) were removed. For any \(t\in Q\setminus\{u\}\), the original edge \(\{u,t\}\) implies either \(t\in S\), in which case \(\{v,t\}\) is added, or \(t\in N_F(v)\), in which case \(\{v,t\}\) remains present. Here \(t\ne v\), as established above. Therefore \(Q'\) is a four-clique in \(F'\).

It was not a four-clique in \(F\), since it contains \(v\) and an \(s\in S\). The map from lost cliques to these new cliques is injective: replace \(v\) by \(u\) to recover \(Q\). Its images are distinct from all surviving old cliques because they were not old cliques. The number of new cliques is therefore at least the number lost, proving the inequality.

Fix a vertex \(v\) in a connected graph. If \(v\) is not universal, select a vertex outside \(N_F(v)\cup\{v\}\) and a shortest path from \(v\) to it. The first three vertices on that path can be denoted \(v,u,s\), with \(u\in N_F(v)\) and \(s\notin N_F(v)\cup\{v\}\). Indeed, if \(s\) were adjacent to \(v\), skipping \(u\) would shorten the path. Thus the transfer from \(u\) to \(v\) has nonempty \(S\).

This transfer increases the degree of \(v\) by \(|S|\), since no edge at \(v\) is deleted. Connectedness, the vertex set, and the edge count are preserved, while the four-clique count does not decrease. Repeating while \(v\) is not universal must terminate: its degree increases by at least one each time and never exceeds one less than the number of vertices. It terminates at a graph in which \(v\) is universal.

Applied to the graph \(G\) in the claim, this produces a connected simple graph \(J\) with the same \(C\) vertices, the same \(15\) edges, a universal vertex \(v\), and
\[
k_4(G)\le k_4(J).
\]

## 2. Triangle bounds for at most nine edges

For any finite simple graph \(H\), including a disconnected graph or one with isolated vertices, let \(t(H)\) denote its number of three-element cliques. We prove that a graph with exactly \(m\) edges, where \(0\le m\le9\), satisfies \(t(H)\le f(m)\), for the following function:
\[
\begin{array}{c|rrrrrrrrrr}
m&0&1&2&3&4&5&6&7&8&9\\ \hline
f(m)&0&0&0&1&1&2&4&4&5&7.
\end{array}
\]

For \(m\le2\), the conclusion follows because a triangle requires three distinct edges. Proceed by induction on \(m\). Remove isolated vertices; doing so changes neither edges nor triangles. For \(m>0\), choose a vertex \(w\) of minimum degree \(d\) in the resulting nonempty graph.

For \(m\le5\), one has \(d\le2\). Otherwise every vertex would have degree at least three; simplicity would require at least four vertices, and the sum of degrees would be at least twelve, forcing at least six edges. For \(m\le9\), one has \(d\le3\). Otherwise simplicity would require at least five vertices, every one of degree at least four, forcing at least ten edges. Since isolated vertices were removed, \(d\ge1\).

Deleting \(w\) removes exactly \(d\) edges. Triangles containing \(w\) correspond to edges between pairs of its neighbors, so there are at most \(\binom d2\) of them. The induction hypothesis therefore gives
\[
t(H)\le f(m-d)+\binom d2.
\]
The following table lists every possible degree contribution that needs to be considered. The dash excludes a degree that the preceding minimum-degree argument rules out.
\[
\begin{array}{c|rrr|r}
m&d=1&d=2&d=3&f(m)\\ \hline
3&0&1&\text{--}&1\\
4&1&1&\text{--}&1\\
5&1&2&\text{--}&2\\
6&2&2&4&4\\
7&4&3&4&4\\
8&4&5&5&5\\
9&5&5&7&7
\end{array}
\]
Each displayed contribution is obtained by substituting the earlier listed value of \(f(m-d)\) and adding \(0\), \(1\), or \(3\) for \(d=1,2,3\), respectively. Every contribution in its row is at most \(f(m)\). This proves the induction, including disconnected graphs and arbitrary numbers of isolated vertices. In particular,
\[
m=7\implies t(H)\le4,\qquad
m=8\implies t(H)\le5,\qquad
m=9\implies t(H)\le7.
\]

## 3. Four-clique bounds for at most nine edges

Any two distinct four-clique vertex sets intersect in \(r\le3\) vertices. The union of their required edge sets contains
\[
12-\binom r2
\]
edges, since the edges counted twice are exactly the pairs in their intersection. For \(r\le3\), this quantity is at least \(9\). Consequently, a graph with at most \(8\) edges has at most one four-clique.

Now consider a graph with at most \(9\) edges. If it has two distinct four-cliques, the same count forces their intersection to have exactly three vertices and their edge union to contain exactly nine edges. The graph therefore has exactly nine edges, and all its edges belong to that union.

Denote the common three vertices by \(a,b,c\), and the two remaining vertices by \(x,y\). On these five vertices, all pairs except \(\{x,y\}\) are edges: each of \(x,y\) is adjacent to \(a,b,c\), and \(a,b,c\) form a triangle. Every vertex outside these five is isolated, because all nine edges have already been used. A four-clique must consequently be a four-element subset of these five vertices and cannot contain both \(x\) and \(y\). There are exactly two such subsets, namely \(\{a,b,c,x\}\) and \(\{a,b,c,y\}\). Thus a graph with at most nine edges has at most two four-cliques.

We have proved
\[
m=7\implies k_4(H)\le1,\qquad
m=8\implies k_4(H)\le1,\qquad
m=9\implies k_4(H)\le2.
\]

## 4. The required three inequalities

Let \(H\) be the induced subgraph of \(J\) obtained by deleting its universal vertex \(v\). It has \(C-1\) vertices and
\[
|E(H)|=15-(C-1)=16-C
\]
edges, because \(v\) is adjacent to each of the other \(C-1\) vertices. No connectedness assumption on \(H\) is required.

Every four-clique of \(J\) either excludes \(v\), and is a four-clique of \(H\), or includes \(v\), and corresponds to exactly one triangle of \(H\). These alternatives are disjoint and exhaustive, so
\[
k_4(J)=k_4(H)+t(H).
\]

If \(C=7\), then \(H\) has nine edges, giving
\[
k_4(G)\le k_4(J)\le2+7=9.
\]
If \(C=8\), then \(H\) has eight edges, giving
\[
k_4(G)\le k_4(J)\le1+5=6.
\]
If \(C=9\), then \(H\) has seven edges, giving
\[
k_4(G)\le k_4(J)\le1+4=5.
\]
This proves all three conclusions for every graph in the claim contract.

## Scope and dependencies

The reconstruction uses precisely the brief's indicated mechanism: neighbor-transfer graph compressions create a universal vertex, and triangle counts in the remaining graph bound the four-cliques containing that vertex. The needed triangle and four-clique bounds were proved above.

There are no promoted or externally assumed mathematical dependencies. Every auxiliary assertion used in the proof is proved in this document. Connectedness is used only to reach a universal vertex by the transfers; the estimates on the remaining graph cover disconnected graphs and isolated vertices. The result is the complete graph-theoretic claim in the versioned contract. It does not by itself claim a proof of the hat-problem target.

No verdict is expressed on the unseen candidate proof.
