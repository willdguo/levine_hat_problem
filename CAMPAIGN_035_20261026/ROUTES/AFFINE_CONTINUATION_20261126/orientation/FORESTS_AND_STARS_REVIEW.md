# Audit and a sharper one-sided odd-cycle threshold

26 November 2026. I checked [Forests and stars](FORESTS_AND_STARS.md) in the independent, fair, countably indexed game, including ties.

**Audit verdict.** The forest comparison \(u\le V_2+(e_f+e_g)/4\) is valid. Independent edge marks and one root per component follow by including the finite root paths needed for any given cylinder. The first fresh mark is independent of the old opposing activity \(J\), given the original \(Y\), because the old opponent does not read it. On a nonforest choice the old \(I\) is fair in \(X\), so \(\mathbb E[(I-1/2)J\mid Y]\le1/4\), irrespective of \(J\)'s dependence on the old \(I\). The second replacement conditions instead on original \(X\) and its new mark. Its new \(Y\)-mark is independent of \(I'\) under this conditioning, and the same bound holds. Original ties have zero activity, so their replacement costs nothing in this direction. Fixing the two root-sign arrays leaves independent fair mark arrays and admissible selectors on them. The converse construction on stars is the exact identity between the signed two-star value and the ordinary unrestricted win probability proved also in [Hub coordinates](glued/HUB_COORDINATES.md). Thus the forest win supremum is \((1+V_2)/4\), including the nonattainment case by approximation.

For the one-sided cut argument, at the two inputs related by the fixed flip exactly one repaired first arrow is cut for each \(Y\). The sum of the two product indicators is bounded by the union indicator of the two opposing cuts. Its probability is at most \(3/4\) because any distinct physical edge marks are independent over fair vertex signs, even with one shared endpoint. Original ties and coincident arrows only reduce this. Deleting the minimum-weight edge in each of a family of pairwise edge-disjoint odd cycles costs at most \(1/g\) when the cycles all have length at least \(g\). The remaining finite or countable graph has a proper two-coloring, and the displayed numbers in the parent note, including \(P\le123/352\) for \(g=11\), follow. No correction to those statements is needed.

### A proper three-coloring with two predominant colors

Suppose the first graph has a proper coloring by the three nonzero vectors of \(\mathbb F_2^2\). Suppose its nonzero arrows outside one prescribed unordered pair of colors have selection probability \(\alpha\le1/4\). Then against **any** opponent,
\[
 u\le\max\{25/64,\ 11/32+\alpha/4\}. \tag{1}
\]

Use the four sign translates of [Oriented paths](glued/ORIENTED_PATHS.md). At a fixed \(x\) let \(B_z(Y)\) be Bob's four oriented half-differences, with ties allowed. If Alice uses a nonzero arrow, its four values are supported on two translate indices, once positive and once negative. For an edge of the prescribed color pair these two indices are one of two complementary pairs forming a fixed matching \(M\) of the four translate indices; this follows from its nonzero character difference. A tied arrow contributes zero. For all \(x\), the probability over \(Y\) that Alice uses any other nonzero color pair is the same \(\alpha\).

For fixed \(x\), the order-ideal count in [Oriented paths](glued/ORIENTED_PATHS.md) and the four-cycle case of [Two triangles](glued/TWO_TRIANGLES_ANY_OPPONENT.md) show that the expected range of the four \(B\)-values is at most \(25/16\), apart from the following three types. The full directed sum of products over the four translates is bounded by this range. We bound the exceptional types before averaging in \(x\).

* On a coherently directed four-cycle, the expected unrestricted range is at most \(7/4\). Each of the four arrow-position pairs missing from \(M\) is the unique positive/negative pair on two of the sixteen vertex-sign assignments. Those events are disjoint. On their union of mass \(1/2\), an \(M\)-supported input cannot attain the full range, and loses at least one. Nonprescribed arrows can cover mass at most \(\alpha\) there. The expected sum is thus at most \(7/4-(1/2-\alpha)\).
* On a coherent four-edge path, the expected range is at most \(13/8\). The same four unique-pair events now have total probability \(4(2/32)=1/4\). This gives at most \(13/8-(1/4-\alpha)\).
* If three arrows comprise a directed triangle and the fourth has a physical endpoint outside it, then \(M\) contains only one pair within the three cycle positions. Each of the other two internal pairs is exactly the cycle's unique positive/negative pair on two of its eight sign assignments. Conditional on any such assignment, the outside arrow is zero with probability \(1/2\), whether it shares one cycle vertex or none. Thus on mass \(1/4\) the two eligible support pairs in \(M\) miss the only full-range pair. The expected sum is at most \(13/8-(1/4-\alpha)\) again.

Taking the largest of these bounds and \(25/16\) and dividing by four proves (1). The calculation does not require any independence between the choice of a nonprescribed edge and the unique-pair events: only the union bound using its marginal \(\alpha\) enters.

### Consequence for disjoint odd cycles and homomorphisms

If the first graph admits a homomorphism to the odd cycle \(C_g\), for a chosen vertex \(v\) of \(C_g\) color \(v\) with the third color and color the remaining even path alternately with the first two colors. The nonprescribed edges are precisely those mapped to the two edges incident with \(v\). Summing their probabilities over \(v\) gives at most two, as each nonzero selected edge is counted twice. Some \(v\) therefore gives \(\alpha\le2/g\).

The same conclusion applies whenever all odd simple cycles of the first graph are pairwise edge-disjoint and each has length at least odd \(g\). In a finite such graph, each two-connected nonbipartite block is an odd cycle: start with any odd cycle in the block. A chord would give an additional odd cycle sharing a nonempty path with the first. If some vertex of the block is outside that cycle, a component off the cycle must have at least two distinct neighbors on it; otherwise its single attachment is a cut vertex of the block. A path between two attachments through this component is an ear. The two paths joining its endpoints along the original odd cycle have opposite parity, so the ear again gives a second odd cycle sharing edges. This proves the block assertion. Map each bipartite block to an edge of \(C_g\). Map an odd cycle of length \(g+2k\) by taking one full tour of \(C_g\) and \(k\) two-step backtracks. Glue these maps along the block-cut tree, rotating \(C_g\) to align each shared vertex. Every finite subgraph thus has a homomorphism. For a countable graph, enumerate the vertices and consider the finitely branching tree of homomorphisms on the first \(n\) vertices: it has nonempty levels at every \(n\), and recursively choosing a child with arbitrarily deep extensions yields a homomorphism of the union.

In particular \(g\ge9\) already gives
\[
 u\le\max\{25/64,\ 11/32+1/(2g)\}
 \le115/288<2/5,\qquad P\le403/1152<7/20 .
\]
For \(g\ge11\) (1) gives \(u\le25/64\); for still larger \(g\) the parent note's near-bipartite \(3/8+1/(4g)\) may be stronger. This comparison improves a one-sided class, not the unrestricted bound. A single seven-cycle is not settled at \(2/5\) by (1).
