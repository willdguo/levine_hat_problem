# A graph-only four-translate bound against an unrestricted opponent

26 November 2026. Give the first output graph \(G\) any proper coloring by the three nonzero binary pairs. For the three unordered color pairs \(t\), let \(W_t\) be the binary span of the physical incidence-vector differences \(e+e'\) of all edges of that color pair. Use the zero space if there are fewer than two. Let \(h\) be the rank of the incidence vectors of all edges of \(G\). Let \(d\le2\) be the rank of their color differences. Write \(2^{-\infty}=0\) for an infinite rank. A finite set of independent linear equations on the countable fair sign cube has probability \(2^{-\text{rank}}\); decreasing intersections give this convention for infinitely many.

Let \(D_x\) be the graph of all available support pairs of the edge profiles on the four translates. For an edge of color pair \(t=\{a,b\}\) the profile is nonzero precisely on the two indices \(z\) satisfying \(z\cdot(a+b)=1+x\cdot e\), with bits used in this formula. For a fixed \(t\) the two possible pairs are complementary. Hence \(D_x=K_4\) iff the cut bits on each of the three color classes of edges are nonconstant. Its probability \(\phi\) follows from inclusion-exclusion:
\[
 \phi=1-\sum_t2^{-\dim W_t}
 +\sum_{t<v}2^{-\dim(W_t+W_v)}
 -2^{-\dim(W_1+W_2+W_3)} .
\]
A translate index is isolated iff no physical edge is cut there. The probability that some translate has this property is \(\eta=2^{d-h}\), taking \(\eta=0\) when \(h=\infty\). For finite \(h\) the original cut word is uniform on its \(h\)-dimensional image, and precisely the \(2^d\) shift words can cancel it. For infinite \(h\) none of the four fixed shift words can match the entire cut word with positive probability.

The four-arrow argument in [Two triangles](TWO_TRIANGLES_ANY_OPPONENT.md) only needs to know if an index is isolated or a pair is missing. It gives, for every unrestricted opponent,
\[
 u\le \tfrac38\eta+\tfrac{13}{32}(1-\phi-\eta)+\tfrac7{16}\phi
     =\frac{13+\phi-\eta}{32}.
\]
In particular \(\eta-\phi\ge1/5\) suffices for \(u\le2/5\), with no signed-score threshold. If the other output graph has no four-cycle, the \(\phi/32\) surcharge drops out. This is a structural sufficient condition, not a bound at the target for all graphs.

The condition \(\phi=0\) also has a short exact characterization. It holds when at least one \(W_t\) is zero. Otherwise if there is no cut vector nonorthogonal to every \(W_t\), pick arbitrary nonzero \(w_t\in W_t\). The three equations \(x\cdot w_t=1\) are inconsistent. Among three nonzero binary vectors, their only possible odd linear dependency uses all three, so \(w_1+w_2+w_3=0\). Fixing any two shows the third space has just one nonzero vector, and the same follows for each. Conversely if all three spaces have dimension one and their three generators sum to zero, the three equations are inconsistent on every \(x\). If some triple of nonzero choices lacks this dependency, its consistent finite linear system has positive measure, so \(\phi>0\) even for graphs with countably many edges.
