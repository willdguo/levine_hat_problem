# A four-arrow path can replace the triangle on a glued component

26 November 2026. Direct signed estimates for graphs of arbitrary size. Suppose \(G_f\) is properly colored with the three nonzero vectors in \(\mathbb F_2^2\) on the \(X\)-hats and \(G_g\) has no undirected simple four-cycle. Translate \(x\) by the four sign changes that multiply coordinate \(i\) by \((-1)^{z\cdot c_i}\), where \(z\in\mathbb F_2^2\). Fix \(x\) and write \(B_z(y)\) for the four signed values of \(g\)'s oriented physical edges at these translates. For any fixed \(y\) with a nonzero \(f\)-edge, the four values \(A_z\) are its half-differences between two distinct nonconstant binary characters, including fixed phases. Hence precisely one \(A_z\) is \(+1\), one is \(-1\) and the others vanish. A tie contributes zero. Let \(D_x\) be any graph of allowable unordered support pairs of these \(A\)-words on the four orbit indices. Then
\[
 4u\le\mathbb E_{X,Y} \max_{ij\in D_X}|B_i(Y)-B_j(Y)|. \tag{1}
\]
Each translation preserves the input measure. The upper bound uses neither a restriction on the orientation chosen by \(f\) nor a finite output assumption.

**The four-arrow comparison.** Write \(p_0\) for the probability none of four given oriented edges on \(Y\) is positive. Reversing every physical sign interchanges positive and negative, so their expected range is at most \(2(1-p_0)\). With a four-cycle-free graph, \(p_0\ge7/32\) except in the following two cases, both of which have \(p_0=3/16\).

1. Three arrows form a consistently directed triangle and the fourth has a vertex outside that triangle.
2. The four arrows run successively along one directed path on five distinct vertices.

To prove the assertion, no positive arrow means the signs form a monotone binary labeling of the directed graph. Contract its strongly connected components. The number of admissible labelings on its \(v\) physical vertices is the number of order ideals of the resulting partial order, with probability equal to that count divided by \(2^v\). A partial order on \(d\) vertices has at least \(d+1\) ideals, as seen from the prefixes of a linear extension; if two elements are incomparable there is a second linear extension with a different prefix, giving at least \(d+2\).

For one connected component with four arrows, \(v\le5\). At \(v=5\) the graph is a tree with four distinct edges. The minimum six ideals occur only for the total order, in which the four arrows must be its four successive comparabilities. For \(v=4\), a strongly connected component with all four vertices requires precisely a directed four-cycle, excluded here. One with three vertices must use a directed triangle and the fourth arrow connects the remaining vertex. Otherwise at most one strongly connected pair can occur (two such pairs exhaust the arrows before connecting them), so at least three elements remain after contraction and \(p_0\ge4/16\). For \(v\le3\) the two constant labelings already give \(p_0\ge1/4\).

For a disconnected \(3+1\) split, three connected arrows outside the directed triangle case have \(p_0\ge5/16\): a four-vertex tree has at least five ideals, a three-vertex component that is not strongly connected has at least three, and two vertices always have the two constant assignments. The independent fourth arrow gives a factor \(3/4\). In a \(2+2\), \(2+1+1\) or \(1+1+1+1\) split, the elementary lower bounds \(1/2\) for two arrows and \(3/4\) for one suffice. If one or more arrows are ties, the same three-arrow comparison or the directed triangle bound \(1/4\) applies. A directed triangle with an outside arrow has \(p_0=(1/4)(3/4)\), also when they share a vertex: under the triangle's equal-sign event the shared sign is still fair. A coherent four-edge path has precisely six monotone sign assignments out of 32. This completes the check with repeated arrows and opposite orientations included.

Consequently (1) gives \(u\le(25+\Pr(\mathrm{exception}))/64\), so \(u>2/5\) requires exceptional orbits of mass greater than \(3/5\) for every such coloring.

**Refining a path by the input supports.** On a coherent four-edge path, each pair \(i,j\) of arrow positions is the sole nonzero opposite pair on exactly two assignments of the five signs: start with either sign and alternate only at \(i,j\). These events for the six choices of pair are disjoint. If \(ij\notin D_x\), the available range drops by at least one on that event. Thus the path's orbit contribution is at most
\[
 \frac{13}{32}-\frac{\#\{ij:ij\notin D_x\}}{64}.
\]
For a directed triangle and an outside arrow, omitting a pair internal to the directed triangle also loses at least \(1/32\) in orbit contribution. The two triangle assignments with precisely that positive/negative pair have probability \(1/4\); conditionally the outside arrow is zero with probability \(1/2\), since at least one of its independent endpoints is outside. An isolated outside index costs at least \(1/32\) as well, by the event that the triangle is monochromatic and the outside arrow is cut.

**A three-triangle cactus against any opposing graph of girth at least five.** Suppose \(G_f\) is contained in a triangle cactus of \(r\) petals as in [Cactus counts](CACTUS_COUNTS.md). Color the entire containing cactus and let \(D_x\) be the union of all support pairs offered by its triangles. On each individual triangle the four translates visit all four minority states. At the unique monochromatic translate none of its three edges is cut; at each other translate two edges are cut, and any one edge is cut on two translates. Its three possible supports are therefore exactly the pairs among the three nonmonochromatic indices. The omitted monochromatic index is determined bijectively by that triangle's two relative signs, so these indices are independent uniform across the \(r\) petals even at articulations. The union \(D_x\) is the complete graph precisely when three or more distinct indices were omitted. Consequently
\[
 \Pr(D_x=K_4)=1-\frac{4+6(2^r-2)}{4^r}.
\]
If \(G_g\) has no triangles and no four-cycles, the path is its only exception. Unless \(D_x\) is complete, even this exception is bounded by \(25/64\). Thus
\[
 u\le\frac{25+\Pr(D_x=K_4)}{64}.
\]
For \(r=2\) this gives \(u\le25/64\); for \(r=3\) it gives \(u\le203/512<2/5\). The opposing graph may have arbitrarily many physical hats, and neither signed-score regime assumptions nor an affine certificate enter. These estimates do not handle an arbitrary opponent containing directed triangles.
