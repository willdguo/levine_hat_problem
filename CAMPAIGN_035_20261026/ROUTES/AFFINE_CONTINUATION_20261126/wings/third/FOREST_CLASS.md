# Forest selectors

Let \(V_{\rm forest}\) be the supremum when the unoriented antipodal edge graphs of both strategies are forests, disregarding null events and allowing coincident choices. Then
\[
 V_{\rm forest}=\frac{1+V_2}{4}.
\]
The same value is attained as a supremum when both graphs are stars. Thus the unrestricted value exceeding \(1/3\) does not by itself give such a value on a prescribed pair of matchings (see `MATCHING_CLASS.md`).

For a finite or countably infinite forest, root each connected component, counting unused vertices as singleton components. The root signs and edge parities of an independent fair vertex-sign field are all independent fair signs. In any finite binary linear relation among root coordinates and edge parities, summing coordinates in each component shows that the coefficient of its root is zero. A nonempty finite subset of forest edges then has a vertex of odd degree, contradicting the remaining relation. Independence follows for every finite subset, hence for the countable family. Conversely each vertex sign is a product of its root sign and the edge parities along its unique finite path to the root.

Write \(A,B\) for the two usual oriented half-differences, and \(U=\mathbb E AB=4P-1\). A noncolliding half-difference is nonzero precisely when its selected edge has unequal signs. Thus \(AB\le|AB|\) is bounded by the indicator that both selected crossing bits are one. These crossing bits form independent fair stacks on each side. Conditional on both collections of root signs, the edge indices are ordinary measurable functions of the opposing crossing bits. The expected indicator is at most \(V_2\). If a rule collides, its left-side half-difference is zero and its right-side index may be set to any extra independent fair coordinate. Finite edge families can be padded in the same way. This proves the upper bound.

For the converse give each stack a center and one leaf for every virtual hat index. The indicators \(D_i^X=1_{X_i\ne X_0}\) and \(D_j^Y=1_{Y_j\ne Y_0}\) are independent fair virtual stacks. Take any original virtual pair \(f,g\). Alice uses the edge from her center to leaf \(f(D^Y)\), pointing to the center when \(Y_0=+1\) and the leaf when \(Y_0=-1\). Bob uses the edge to \(g(D^X)\) with the analogous orientation from \(X_0\). The crossing bits do not change on antipodal inputs. Consequently
\[
 A=X_0Y_0D^X_{f(D^Y)},\qquad B=X_0Y_0D^Y_{g(D^X)}.
\]
Their product is exactly the virtual winning indicator. Taking the supremum proves equality.

There is a quantitative version for arbitrary strategies. Fix a forest on each stack and let \(\eta_f,\eta_g\) be the respective probabilities of choosing a distinct antipodal edge outside those forests. In the product of selected crossing indicators replace the first outside-forest choice by a fresh independent fair bit. The decrease in expected product is at most \(\mathbb E[1_{\rm outside}(D-1/2)_+]\), since the other factor lies in \([0,1]\). The old crossing bit \(D\) is fair conditional on the opposing stack whenever a distinct edge is selected, giving \(\eta_f/4\). Replacing the second choice by a separate independent bit costs at most \(\eta_g/4\) by the same argument. The choices may still inspect all vertex signs, which are recoverable from the forest parities and independent roots as above. The modified crossing probability, padding any coincident choices, is at most \(V_2\). Hence
\[
 4P-1\le V_2+\frac{\eta_f+\eta_g}{4}.
\]
The bound holds for each choice of forests, so their worst-case retained mass need not be assumed attained. With \(V_2\le5628391/16000000\), a strategy above \(7/20\) requires \(\eta_f+\eta_g>771609/4000000=0.19290225\) for every such pair of forests.
