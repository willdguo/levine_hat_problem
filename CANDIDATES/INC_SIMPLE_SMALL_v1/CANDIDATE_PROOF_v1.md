# Simple connected graphs on seven through nine vertices — version 1

Status: **candidate**. Every mathematical assertion in this package has this status. The proof is self-contained, with no promoted dependency, numerical experiment, or external graph-counting result as a premise.

## 1. Statement and uniform cut space

Let \(V=\mathbb F_2^4\). Let \(G\) be a connected simple graph with \(15\) edges, bijectively labelled by \(V\setminus\{0\}\), and let its vertex count be \(C\in\{7,8,9\}\). Give each vertex an independent uniform binary bit. The support \(D\) of a cut consists of the labels of edges whose endpoint bits differ. Write

\[
Q_z=\{a\in V:a\cdot z=1\},
\qquad
p=\Pr\bigl(D\text{ is contained in no }Q_z\text{ with }z\ne0\bigr).
\]

A support contained in some \(Q_z\) will be called good. This includes the empty support. We prove

\[
C=7\implies p\geq\frac38,
\qquad C=8\implies p\geq\frac{25}{64},
\qquad C=9\implies p\geq\frac{93}{256}.
\tag{1}
\]

The linear map from vertex-bit assignments to edge-crossing vectors has kernel consisting of the two constant assignments, because \(G\) is connected. Its image is therefore a binary vector space of dimension \(q=C-1\). Every image vector has exactly two original preimages, so the original vertex-bit law induces the uniform law on the \(2^q\) cut vectors. No labelling or orientation is averaged.

For a nonzero \(z\in V\), put \(H_z=\{a\in V:a\cdot z=0\}\). These are exactly the fifteen distinct three-dimensional linear hyperplanes. Each contains seven nonzero labels. Distinct hyperplanes meet in a two-dimensional space, with three nonzero labels. Write \(G_H\) for the graph consisting of the seven edges labelled in \(H\), retaining all \(C\) original vertices, including any isolated ones. Let \(r_H\) be its incidence rank, which is the number of its vertices minus the number of its components.

The rank formula follows directly from the kernel of the vertex-to-edge map: assignments have zero crossing vector precisely when they are constant on each component. Applied to \(G_H\), it also shows that the subspace \(U_H\) of global cuts vanishing on its seven edges has dimension \(q-r_H\). Passing from original assignments to global cuts only quotients by the globally constant assignments, which already vanish on every local edge. Thus

\[
|U_H|=2^{q-r_H}.
\]

A cut is good exactly when it lies in some \(U_H\). Indeed, vanishing on all frequency labels in \(H_z\) is equivalent to having its support inside \(Q_z\). Because all the \(U_H\) contain the zero cut, the number \(g\) of good cut vectors satisfies

\[
g\leq1+\sum_H\bigl(2^{q-r_H}-1\bigr),
\qquad p=1-\frac{g}{2^q}.
\tag{2}
\]

The subtraction in (2) removes the repeated zero cut. If a specified nonzero cut belongs to eight of these subspaces, their nonzero-element counts count it at least eight times; a further subtraction of seven from the right side of (2) is then valid.

## 2. Local ranks, vertex isolations, and cliques

A simple graph of incidence rank \(r\), with nontrivial component ranks \(r_i\), has at most

\[
\sum_i\binom{r_i+1}{2}\leq\binom{r+1}{2}
\tag{3}
\]

edges. The first inequality holds because each component has \(r_i+1\) vertices; the second follows from \(r=\sum_i r_i\), since combining two positive ranks increases the displayed binomial expression by their product. Isolated vertices contribute zero. In particular, a simple seven-edge graph has rank at least four, since rank three permits only six edges.

A simple seven-edge graph of rank four has one of two forms: it is connected on five nonisolated vertices, or its nontrivial components are \(K_4\) and \(K_2\). To verify this exhaustively, a single nontrivial component of rank four has five vertices. If there is more than one such component, the only split of four whose edge upper bound in (3) reaches seven is \(3+1\), with upper bound \(6+1\); equality forces \(K_4\) and \(K_2\). The other splits, \(2+2\), \(2+1+1\), and \(1+1+1+1\), allow at most six, five, and four edges, respectively.

Let \(n_4\) be the number of frequency hyperplanes for which \(r_H=4\). Let \(J\) count those rank-four local graphs having components \(K_4\) and \(K_2\). Let \(I\) count all pairs consisting of an original vertex and a frequency hyperplane in which that vertex is isolated. The two rank-four forms have respectively \(C-5\) and \(C-6\) isolated vertices. Counting just their contributions to \(I\) gives

\[
(C-5)n_4-J\leq I.
\tag{4}
\]

Let \(K\) denote the number of \(K_4\) subgraphs of the global graph. Each can lie in at most one frequency hyperplane: its six distinct edge labels cannot lie in the three-label intersection of two distinct hyperplanes. Each plane counted by \(J\) contains its own \(K_4\), so \(J\leq K\). Hence

\[
(C-5)n_4\leq I+K.
\tag{5}
\]

We next bound isolations at a vertex of degree \(d\). Let its incident labels span a frequency space of dimension \(s\). Isolation in \(H_z\) requires every incident label to satisfy \(a\cdot z=1\). If consistent, these equations have \(2^{4-s}\) solutions, all nonzero. Their labels then lie in one affine half of their \(s\)-dimensional span, which has \(2^{s-1}\) elements. Thus \(d\leq2^{s-1}\). Since the graph is connected and \(C\leq9\), every degree is between one and eight. A valid bound on the number of isolating planes is consequently

\[
\phi(1)=8,\quad \phi(2)=4,\quad
\phi(3)=\phi(4)=2,\quad
\phi(d)=1\quad(5\leq d\leq8).
\tag{6}
\]

In particular, \(I\leq\sum_v\phi(d_v)\), and the degree sum is always \(\sum_v d_v=30\).

Because every local rank is at least four, (2) gives the following bounds, according to the original vertex count:

\[
\begin{array}{c|c|c}
C&q&\text{upper bound for }g\\ \hline
7&6&1+3n_4+(15-n_4)=16+2n_4\\
8&7&1+7n_4+3(15-n_4)=46+4n_4\\
9&8&1+15n_4+7(15-n_4)=106+8n_4.
\end{array}
\tag{7}
\]

For each row, ranks other than four are at least five, so their nonzero subspace sizes are at most the second coefficient used there. All denominators for probability remain the original uniform cut-space size \(2^{C-1}\).

## 3. Elementary clique bounds used below

We prove every small clique estimate needed later. A vertex of degree at most two lies in no \(K_4\); a vertex of degree three lies in at most one; and a vertex of degree four lies in at most four. In general, each \(K_4\) through a vertex determines a three-element subset of its neighbours, proving the corresponding binomial upper bound.

On five vertices there are at most five \(K_4\) subgraphs. Two distinct ones on five vertices have nine edges in their union, since they share three vertices and hence three edges. Thus a five-vertex graph with at most seven edges, or with at most six edges, has at most one \(K_4\). A five-vertex graph with at most nine edges has at most two: complete it to \(K_5\) minus an edge; exactly three of the five four-vertex subsets contain the missing edge.

On six vertices with at most thirteen edges there are at most six \(K_4\) subgraphs. It suffices to complete to thirteen edges, so that exactly two edges of \(K_6\) are missing. Of its fifteen four-vertex subsets, each missing edge excludes six. If the missing edges meet, three four-vertex subsets contain both; if disjoint, one does. Inclusion-exclusion leaves respectively six or four possible cliques.

On six vertices with at most twelve edges there are at most five \(K_4\) subgraphs. Complete to exactly twelve edges, with three missing edges. Let \(A\) be the number of pairs of missing edges that meet, and \(B\) the number of four-vertex subsets containing all three missing edges. A meeting pair is contained in three four-vertex subsets and a disjoint pair in one, so inclusion-exclusion gives

\[
15-3\cdot6+(3+2A)-B=2A-B.
\]

If \(A\leq2\), this is at most four. If \(A=3\), three pairwise meeting distinct edges form either a three-edge star or a triangle: after taking two meeting edges, a third meeting both either uses their common vertex or joins their other endpoints. In the star case \(B=1\), and in the triangle case \(B=3\). The resulting bounds are five and three. This proves the twelve-edge bound.

On six vertices with at most ten edges there are at most five \(K_4\) subgraphs. The average degree is at most \(20/6<4\), so delete a vertex of degree at most three. Degree at most two loses no clique and leaves at most the five cliques of \(K_5\). Degree three loses at most one and leaves at most seven edges on five vertices, allowing at most one further clique. Both alternatives imply the claimed bound.

On six vertices with at most nine edges there are at most two \(K_4\) subgraphs. Again delete a vertex of degree at most three. Degree at most two leaves five vertices with at most nine edges and loses no clique, so the five-vertex bound gives two. Degree three loses at most one and leaves at most six edges, which give at most one further clique.

These facts imply the following bounds on seven and eight vertices; their derivations are included to fix every edge-count case. On seven vertices with at most thirteen edges there is a vertex of degree at most three. If its degree is at most two, deleting it loses no clique and leaves the six-vertex thirteen-edge bound of six. If its degree is three, deleting it loses at most one and leaves at most ten edges on six vertices, with at most five further cliques. Thus the bound is six. On seven vertices with at most twelve edges, deletion of a vertex of degree at most two leaves at most five cliques by the six-vertex twelve-edge bound, while deletion of a degree-three vertex leaves at most nine edges and loses at most one, giving at most three. Thus the twelve-edge bound is five.

On seven vertices with at most ten or at most nine edges, the average degree is less than three, so a vertex of degree at most two exists. Its deletion loses no clique and yields, respectively, the six-vertex bounds of five and two. On eight vertices with at most thirteen edges, there is a vertex of degree at most three. Degree at most two reduces to the seven-vertex thirteen-edge bound of six; degree three loses at most one and leaves at most ten edges on seven vertices, with at most five further cliques. Hence the bound is six. On eight vertices with at most twelve edges, the same deletion reduces either to the seven-vertex twelve-edge bound of five, or to its nine-edge bound of two with at most one additional clique. Hence the bound is five.

For reference, the established estimates are

\[
\begin{array}{c|c|c}
\text{vertices}&\text{edge upper bound}&\text{clique upper bound}\\ \hline
6&13&6\\
6&12&5\\
6&10&5\\
6&9&2\\
7&13&6\\
7&12&5\\
7&10&5\\
7&9&2\\
8&13&6\\
8&12&5.
\end{array}
\tag{8}
\]

These arguments allow isolated vertices. Completing a graph to a stated edge count can only add cliques, so every estimate applies to graphs with fewer edges as stated.

## 4. Bridge restrictions and the repeated bridge cut

A bridge means an edge whose deletion increases the component count. Such an edge lies on no cycle: an alternate path between its endpoints would prevent it from being a bridge, and conversely every non-bridge has such an alternate path. In particular, a global bridge remains a bridge in every subgraph containing it, so deleting it from that subgraph decreases the incidence rank by exactly one. Deleting any collection of distinct global bridges decreases the rank by their number.

A rank-four local graph contains at most one global bridge. If it contained two, deleting both would leave five simple edges of rank two, contradicting (3), which permits at most three. A fixed global bridge belongs to at most one rank-four frequency hyperplane. To prove this, in any such plane delete the bridge. Six edges of rank three remain. Equality in (3) forces their nontrivial component to be \(K_4\): a split of rank three into positive component ranks permits fewer than six edges. If two rank-four planes contained the fixed bridge, their intersection would contain exactly three frequency labels, one of which is the bridge. The two remaining \(K_4\) edge sets would therefore intersect in exactly two edges. But if two \(K_4\) subgraphs of a simple graph share \(t\) vertices, their edge intersection has exactly \(\binom t2\) edges, never two. This contradiction proves the assertion.

There are exactly eight hyperplanes avoiding one specified nonzero label: their normals satisfy one equation with right side one. There are exactly four avoiding two distinct labels: over the binary field those two labels are independent, so the two equations with right sides one have four solutions, all nonzero. For three distinct labels, there are at most two avoiding hyperplanes. Independent labels give two solutions; dependent labels form a frequency triangle, and their three equations with right side one are inconsistent.

It follows that if the global graph has exactly \(b\) bridges, then

\[
b=1\implies n_4\leq9,
\qquad b=2\implies n_4\leq6,
\qquad b=3\implies n_4\leq5.
\tag{9}
\]

Indeed, a rank-four plane either avoids all bridge labels or contains a bridge. There are at most eight, four, or two of the former planes. Each bridge belongs to at most one of the latter, and no such plane contains two bridges.

Fix any bridge with label \(a\). Deleting it separates the connected global graph into two components. The vertex assignment taking value zero on one component and one on the other has crossing support exactly \(\{a\}\). This is a nonzero cut vector and belongs to all eight \(U_H\) whose hyperplanes avoid \(a\). By the last observation of Section 1, any graph having a bridge admits the additional upper-bound improvement

\[
g\leq1+\sum_H\bigl(2^{q-r_H}-1\bigr)-7.
\tag{10}
\]

We use this only when needed. The cut being counted is an actual original graph cut, and its eight occurrences refer to distinct frequency hyperplanes.

## 5. Seven vertices

Assume \(C=7\). We first prove \(I\leq16\). If the minimum degree is at least three, the possible degrees lie between three and six, and (6) gives

\[
\phi(d)\leq\frac{8-d}{2}\qquad(3\leq d\leq6).
\]

Summing and using the degree sum yields \(I\leq(56-30)/2=13\).

If the minimum degree is two, delete a degree-two vertex. Thirteen edges remain on six vertices, so this graph is \(K_6\) minus two edges. Every vertex of this remaining graph has degree at least three. Thus all six other original vertices have degree at least three, and each contributes at most two to (6). The degree-two vertex contributes at most four, giving \(I\leq4+6\cdot2=16\).

If the minimum degree is one, delete a leaf. The remaining graph is \(K_6\) minus one edge. Attaching the leaf to an endpoint of that missing edge yields degree multiset

\[
\{1,4,5,5,5,5,5\};
\]

attaching it to another vertex yields

\[
\{1,4,4,5,5,5,6\}.
\]

The corresponding sums of (6) are fifteen and sixteen. These cases exhaust the positive minimum degrees and prove \(I\leq16\).

Next \(K\leq9\). A degree-one deletion loses no clique and leaves \(K_6\) minus an edge, which has \(15-6=9\) cliques. A degree-two deletion loses none and leaves at most six by (8). If the minimum degree is at least three, some vertex has degree three or four because the average is \(30/7<5\). Its deletion loses at most four cliques and leaves at most twelve edges on six vertices, which give at most five more by (8). This proves the uniform bound of nine.

Equation (5) now yields \(2n_4\leq16+9=25\), so \(n_4\leq12\). The first row of (7) gives \(g\leq16+2\cdot12=40\) out of \(64\) cut vectors. Therefore

\[
p\geq\frac{64-40}{64}=\frac38.
\tag{11}
\]

## 6. Eight vertices with minimum degree at least two

Assume \(C=8\) and minimum degree at least two. Let \(t\) be the number of degree-two vertices and \(h\) the number of degree-seven vertices. There cannot be four degree-two vertices: deleting any four of them removes at most eight edges, leaving at least seven edges on four vertices, although a simple graph on four vertices has at most six. Thus \(t\leq3\). Every other vertex has degree at least three, giving

\[
30\geq2t+7h+3(8-t-h)=24-t+4h.
\tag{12}
\]

For degrees between two and seven, (6) is bounded by \((8-d)/2\), with an additional one when \(d=2\) and an additional half when \(d=7\). Consequently

\[
I\leq17+t+\frac h2.
\tag{13}
\]

The constraints \(t\leq3\) and \(4h\leq6+t\) show that (13) is at most \(20\), after rounding down because \(I\) is an integer, except possibly when \(t=3\) and \(h=2\). More explicitly, for \(t=0,1,2,3\), the allowed values of \(h\) are at most \(1,1,2,2\), respectively; for \(t=3,h\leq1\), the bound is at most \(20.5\), hence \(I\leq20\). In the exceptional combination \(t=3,h=2\), the remaining three vertices have degree sum \(30-6-14=10\) and each has degree at least three. Their degrees are therefore \(3,3,4\). The exact sum of (6) is then \(3\cdot4+2\cdot1+3\cdot2=20\). We have proved \(I\leq20\) in every case.

There are at most six \(K_4\) subgraphs. If a degree-two vertex exists, delete it; no clique is lost and thirteen edges remain on seven vertices, with at most six cliques by (8). Otherwise the minimum degree is at least three and the average is \(30/8<4\), so a degree-three vertex exists. Its deletion loses at most one clique and leaves twelve edges on seven vertices, with at most five more. Thus \(K\leq6\).

Equation (5) gives \(3n_4\leq20+6=26\), hence \(n_4\leq8\). We retain this bound on the number of rank-four planes as well as its probability consequence. The second row of (7) gives \(g\leq46+4\cdot8=78\) out of \(128\) cut vectors, so

\[
p\geq\frac{128-78}{128}=\frac{25}{64}.
\tag{14}
\]

## 7. Eight vertices with bridges

An eight-vertex connected graph has rank seven. If it had at least three bridges, deleting any three would leave twelve simple edges at rank four, contradicting (3), which permits at most ten. Thus it has at most two bridges.

With exactly one bridge, (9) gives \(n_4\leq9\), and (10) improves the second row of (7) by seven. Hence

\[
g\leq46+4\cdot9-7=75,
\qquad p\geq\frac{53}{128}>\frac{25}{64}.
\]

With exactly two bridges, (9) gives \(n_4\leq6\), and even without the improvement (10),

\[
g\leq46+4\cdot6=70,
\qquad p\geq\frac{58}{128}>\frac{25}{64}.
\]

Every connected graph having a leaf has a bridge. Thus an eight-vertex graph either has minimum degree at least two, as in Section 6, or has one or two bridges, as just treated. This proves the eight-vertex implication in (1).

## 8. Nine vertices with at least two bridges

A nine-vertex connected graph has rank eight. If it had at least four bridges, deleting any four would leave eleven simple edges at rank four, again contradicting (3). Hence it has at most three bridges.

With exactly two bridges, (9) gives \(n_4\leq6\), so the last row of (7) implies

\[
g\leq106+8\cdot6=154,
\qquad p\geq\frac{102}{256}.
\tag{15}
\]

With exactly three bridges, (9) gives \(n_4\leq5\), and

\[
g\leq106+8\cdot5=146,
\qquad p\geq\frac{110}{256}.
\tag{16}
\]

Both bounds exceed the required \(93/256\). No condition on whether the bridge labels are independent is missing: Section 4 explicitly counted both possibilities for three distinct labels.

## 9. Nine vertices with minimum degree at least two

Assume \(C=9\) and minimum degree at least two. Let \(t\) count degree-two vertices. Every other vertex has degree between three and eight, contributes at most two to (6), and contributes at most one if its degree is at least five. All \(K_4\) subgraphs lie on the other \(9-t\) vertices, because a degree-two vertex cannot belong to one.

There are at most seven degree-two vertices. If all nine had degree two, the degree sum would be eighteen. If exactly eight had degree two, the ninth would have degree fourteen, exceeding eight. We examine every remaining value of \(t\).

- If \(t=7\), the other two degrees sum to sixteen and are at most eight each, so both are eight. Therefore \(I\leq7\cdot4+2=30\), and \(K=0\).
- If \(t=6\), the other three degrees sum to eighteen. At most one is at most four, since two degrees at most four and the third at most eight would sum to at most sixteen. Their contribution to (6) is therefore at most four. Thus \(I\leq24+4=28\), and \(K=0\).
- If \(t=5\), the other four degrees sum to twenty, so at least one is at least five. Their contribution is at most seven. Consequently \(I\leq20+7=27\), and \(K\leq1\).
- If \(t=4\), the other five degrees sum to twenty-two, so at least one is at least five. Their contribution is at most nine, giving \(I\leq16+9=25\). On five vertices there are at most five \(K_4\) subgraphs, so \(K\leq5\).
- If \(t=3\), the direct degree bound gives \(I\leq12+6\cdot2=24\). Let \(e_{LL}\) count edges among the three degree-two vertices. Deleting those vertices removes \(6-e_{LL}\) edges and leaves \(9+e_{LL}\) edges on six vertices. If \(e_{LL}=3\), the three vertices form a triangle and all their degrees are used within it, making it a separate component, contrary to connectedness. Hence \(e_{LL}\leq2\), so at most eleven edges remain. No clique is lost in this deletion, and the six-vertex twelve-edge bound in (8) gives \(K\leq5\).
- If \(t=2\), then \(I\leq8+7\cdot2=22\). Deleting the two degree-two vertices removes four edges if they are nonadjacent and three if adjacent. At most twelve edges remain on seven vertices, so (8) gives \(K\leq5\).
- If \(t=1\), then \(I\leq4+8\cdot2=20\). Deleting that vertex leaves thirteen edges on eight vertices without losing a clique, so \(K\leq6\) by (8).
- If \(t=0\), then \(I\leq9\cdot2=18\). The average degree is \(30/9<4\), and every degree is at least three, so there is a degree-three vertex. Its deletion loses at most one clique and leaves twelve edges on eight vertices, with at most five further cliques by (8). Thus \(K\leq6\).

Every case satisfies \(I+K\leq30\). Equation (5) yields \(4n_4\leq30\), hence \(n_4\leq7\). Therefore

\[
g\leq106+8\cdot7=162,
\qquad p\geq\frac{94}{256}.
\tag{17}
\]

## 10. Nine vertices with exactly one bridge and a leaf

Assume \(C=9\), and that the graph has exactly one bridge and has a leaf. The incident edge of the leaf must be that bridge. Delete the leaf and this edge, leaving a connected core on eight vertices with fourteen edges. The core has no bridges: a core edge belonging to no core cycle also belongs to no original cycle, since a cycle cannot use a leaf edge. It would therefore be another original bridge. As a connected graph with more than one vertex and no bridge, the core has minimum degree at least two.

Let \(a\) be the deleted edge's frequency label. Choose any missing unordered edge on the core and add it, giving it label \(a\). A missing edge exists because a simple graph on eight vertices can have twenty-eight edges and the core has fourteen. The completed graph is simple, connected, has fifteen bijectively labelled edges, and has minimum degree at least two. Section 6 therefore proves that this completed graph has at most eight rank-four frequency hyperplanes.

We verify carefully that every rank-four hyperplane in the original graph remains rank four in the completion. If a hyperplane avoids \(a\), its edge set is the same in the original and completed graphs, except that the original graph retains the deleted leaf as an isolated vertex. Adding or removing an isolated vertex changes both the vertex count and component count by one, so it does not change incidence rank.

If a hyperplane contains \(a\), first consider just its six core edges. In the original graph, adjoining the bridge edge and leaf increases their incidence rank by one. In the completion, adjoining the chosen core edge increases their rank by either zero or one, according to whether its endpoints are already in one component. Thus the completed local rank is at most the original local rank. Whenever the latter is four, the former is at most four; it is also at least four because it is a simple seven-edge graph, by Section 2. It is therefore exactly four.

This proves that the original graph has \(n_4\leq8\). The argument transfers only local graph ranks. It makes no assertion about scores, partitions, or distributions of a modified graph. For the original uniform cut law, its nonzero bridge cut lies in the eight bridge-avoiding good subspaces exactly as in Section 4. Combining the last row of (7) with the subtraction (10) gives

\[
g\leq106+8\cdot8-7=163,
\qquad p\geq\frac{256-163}{256}=\frac{93}{256}.
\tag{18}
\]

## 11. Exhaustion and conclusion

The seven-vertex case is Section 5. For eight vertices, minimum degree at least two is Section 6; otherwise a leaf gives a bridge, and Section 7 treats all possible bridge counts.

For nine vertices, Section 8 proves there are at most three bridges and treats bridge counts two and three. A graph with no leaf has minimum degree at least two and is covered by Section 9, regardless of its bridge count. Any remaining graph has a leaf and at most one bridge. Its leaf edge is a bridge, so it has exactly one and is covered by Section 10. This covers every connected simple graph in the contract and every frequency bijection.

The cut counts throughout refer to the same original vertex-bit law, using its uniform image with exactly two preimages per cut. All local ranks retain isolated original vertices. The empty support and the repeated zero cut are included explicitly. The estimates (11), (14), and (18), together with their stronger intervening cases, prove all three assertions in (1).

The proof establishes only the standalone support-probability statement in the contract. Its status remains **candidate** until the full required verification cadence passes for this exact version.
