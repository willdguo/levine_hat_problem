# An arbitrary bipartite part and one odd cycle on a single output side

Let \(G\) be the physical graph of the nonzero antipodal choices of one player. The other player may use any measurable strategy. If \(G\) contains exactly one simple odd cycle, of length \(g\), then
\[
 P\le\begin{cases}
 179/512,&g=3,\\
 357/1024,&g\ge5 .
 \end{cases}
\]
Both upper bounds are strictly below \(7/20\). The graph may contain arbitrarily many even cycles or vertices. The argument bounds the unsigned probability of two marked edges. A mark means opposite endpoint signs.

**Three shifts.** Let \(C\) denote the unique odd cycle and remove three distinct edges from it, giving a graph \(H\). No path off the cycle with distinct endpoints on \(C\) and otherwise disjoint from \(C\) can exist; adding it to the two arcs would give an additional odd cycle, since the arcs have opposite parities. Thus the three residual cycle segments belong to distinct components of \(H\). Segments consisting of just one vertex are allowed. The graph \(H\) has no odd cycle, so choose a bipartition on each component, for instance using distance parity from a fixed root.

Give the three components containing cycle segments the constant flip bits \(0,s,t\) respectively, and give the other components zero. These flips leave every edge of \(H\) unchanged and give differences \(s,t,s+t\) on the three removed edges, up to reordering. Also choose a flip bit \(z\), applied to one color of each bipartition of \(H\). Its color phases on the three distinguished components may be chosen so each of the three removed edges has equally colored endpoints. Indeed alternate the coloring along every residual cycle segment and keep the color across each removed edge; returning along the cycle involves \(g-3\) alternations, an even number. Extend these choices to the component bipartitions. Thus the \(z\) shift toggles all ordinary edge marks and preserves the three distinguished ones. Each of the eight deterministic translations indexed by \((s,t,z)\) preserves the product sign law, including for a countable graph.

Fix the original \(X\) stack and average over the eight translates. The three distinguished marks as \((s,t)\) varies range over all four binary triples of a fixed parity \(c\), each once, independently of \(z\). Reindex the four states by \(0,1,2,3\). At even parity the three available distinguished-edge mark vectors are the pairs of nonzero states, constant in \(z\); at odd parity they are their three complements. Every ordinary edge has mark vector either \(z\) or \(1-z\). A tied choice gives the zero vector. These facts hold for every possible choice by Alice on input \(Y\).

At the eight fixed inputs Bob specifies eight fixed physical edges or ties. Their marks on independent \(Y\) are homogeneous linear forms of the fair sign bits over \(\mathbb F_2\), including the zero form. Therefore their joint word is uniform on a subspace \(D\le\mathbb F_2^8\). Permuting the eight positions as above preserves this description. With positions \(2i+z\), the possible nonzero Alice words at even parity are the bit masks
\[
    \mathcal A_0=\{240,204,60,85,170\}.
\]
At odd parity replace the first three masks by their bitwise complements within eight bits. For \(\mathcal A_c\) so defined the conditional both-mark probability is at most
\[
  (8|D|)^{-1}\sum_{b\in D}\max_{a\in\mathcal A_c}|a\cap b|.
\]
The bound allows the optimizing word to inspect all of \(Y\); it only uses which marks are available across the translates. An empty graph or a tie causes no difficulty.

**Exact finite comparison.** Enumerate subspaces via reduced row echelon bases. Given the pivot columns in increasing order, every nonpivot entry to the right of a row's pivot is free and all other entries are fixed. Taking all XOR sums of the resulting basis rows lists \(D\) once. [The complete Python verifier](check_eight.py) evaluates the displayed integer sums. The maxima at each rank are

| rank | number of subspaces | even maximum | odd maximum |
|---:|---:|---:|---:|
| 0 | 1 | 0 | 0 |
| 1 | 255 | 1/4 | 1/4 |
| 2 | 10795 | 3/8 | 3/8 |
| 3 | 97155 | 25/64 | 25/64 |
| 4 | 200787 | 51/128 | 25/64 |
| 5 | 97155 | 97/256 | 3/8 |
| 6 | 10795 | 187/512 | 187/512 |
| 7 | 255 | 365/1024 | 365/1024 |
| 8 | 1 | 719/2048 | 719/2048 |

If \(g=3\) the three removed edges form a cycle and their original marks have even parity. For \(g\ge5\) the three edges form a proper subset of the simple cycle, with a vertex of odd degree, so their total parity is a nonzero linear form and is fair. The conditional bounds are uniform over \(D\), even though \(D\) can depend on \(X\). The respective unsigned bounds are therefore \(51/128\) and \((51/128+25/64)/2=101/256\). Since \(4P-1=\mathbb E AB\le\mathbb E|AB|\) for the two signed half-differences, the theorem follows. In combination with the bipartite bound \(4P-1\le3/8\), any pair improving on \(7/20\) needs at least two distinct simple odd cycles in **each** physical output graph.

The same argument is quantitative after deleting rare edges. Suppose the deleted edges carry total unconditional nonzero-edge probability \(e\) and the retained graph has the stated one-cycle structure. Replace every deleted edge by one fixed fresh bridge on two independent unused hats. This preserves the graph premise. Given the observed \(Y\) on such an input, the old cut \(I\) is fair over \(X\) and the new cut is fair independently of Bob. The decrease in the joint-cut probability is at most \(\mathbb E[(I-1/2)J\mid Y]\le1/4\), where \(J\) is Bob's original binary mark. Therefore \(4P-1\le51/128+e/4\) for a retained triangle and \(4P-1\le101/256+e/4\) for a longer retained odd cycle. If the retained graph is already bipartite, the direct two-translate bound \(3/8+e/4\) holds. In particular every deletion reducing either graph to at most one odd cycle must cost more than \(1/160\) in any pair with \(P>7/20\).
