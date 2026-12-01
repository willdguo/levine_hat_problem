# Affine chart of the attaining three-hat strategy

This calculation identifies where the explicit lower witness lies in the larger affine bound. Use the same three-hat strategy as in the first milestone: in the first mixed triple, on a unique one at \(i\) select \(-i\), and on a unique zero select \(1-i\), with both players indexing their hats by \(\mathbb Z/3\). Its unordered edge at a minority position \(b\) is \(\{-b,1-b\}\), missing \(2-b\). This remains true on negating all signs. The first mixed block is finite almost surely.

Define \(F(x)=\mathbb E_y(-1)^{x\cdot r(y)}\), and \(q(x)=\mathbb E_y(-1)^{x\cdot r(y)+y\cdot\gamma(x)}\) using the actual assigned edge. Write \(x'\) for the tail after discarding a first triple. Conditioning on the first \(Y\) triple gives
\[
\begin{array}{c|cc}
 &F(x)&q(x)\\ \hline
x\text{ first mixed}&-1/4+F(x')/4&3/4+F(x')/4\\
x\text{ first mono}&3/4+F(x')/4&q(x')/4 .
\end{array}
\]
When both are mixed, the two edge parities agree: for minority indices \(b,t\), each is odd precisely when \(b+t\ne2\). For mixed \(x\) there are two negative and one positive unweighted first-block edge character. On mono \(x\), mixed \(Y\) uses a head edge with unweighted character one while Bob selects a tail edge of independent zero-mean character. These facts give all four entries. As convex weighted sums over successive blocks, \(-1/3\le F\le1\). Also \(F(x)+q(x)\le1\): on a first mixed block their sum is \((1+F(x'))/2\), and each preceding mono block sends the tail sum \(z\) to \((3+z)/4\). Isolated all-mono configurations and null-set fallbacks do not affect the chart integrals.

For any singleton \(a\) in the first physical triple, choose the edge \(e\) of the other player's first triple that omits \(2-a\) (here \(a\) denotes its index). The prediction \(a\cdot r(y)=y\cdot e\) is exact: it agrees on each minority and on the monochrome head. Hence \(M=1\). In the quotient by this anchor, let \(C\) be the event that the other two hats of the \(X\) triple are different. On \(C\) both lifts are mixed, their raw pair score is \(3/4+F(x')/4\ge2/3\), and their actual two edges use one fixed common third hat. On the complementary kernel the two lifts have one mixed and one mono head, so their pair score is \(3/8+(F(x')+q(x'))/8\le1/2\). Thus the high density is exactly \(p=1\) on the exterior and zero on the kernel. Because the nonzero physical edge \(r(Y')\) has mean-zero character over the independent \(X'\), the raw high mass on \(C\) is \(3/4\).

This witness falls in the large bipartite-cut Bellman regime of the checkpoint: every exterior edge crosses the cut of the two anchor endpoints, and its raw integral is \(3/4>5/8\). The unrestricted numerical hard instances above the Bellman threshold must avoid this particular feature of the lower witness.
