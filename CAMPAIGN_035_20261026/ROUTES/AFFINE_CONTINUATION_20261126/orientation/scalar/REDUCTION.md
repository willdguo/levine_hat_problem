# Physical triangle components and a scalar Rademacher inequality

Suppose the actual directed antipodal output edges of each player lie within disjoint triples on their own stack. Let \(R_f(Y)=e_{f(Y)}-e_{f(-Y)}\), so that \(A=\langle R_f(Y),X\rangle/2\), and likewise for \(g\). On each triple let \(\Pi=I-\mathbf1\mathbf1^\top/3\), using the direct sums \(\Pi_X,\Pi_Y\) on the two sides' output triples. Hats outside those triples may be used as additional inputs by either strategy. Define
\[
F=\tfrac12\mathbb E[R_f(Y)(\Pi_Y Y)^\top],\qquad
G=\tfrac12\mathbb E[R_g(X)(\Pi_X X)^\top].
\]
Then \(u=4P-1=\operatorname{tr}(FG)\) by independence and by the zero coordinate sum of every directed edge within its triple. This formula retains the physical block spins. Revealing both players' spins leads to a different one-sided bound and an explicit 27/64 obstruction.

Let \(c_n\) be the supremum of \(\mathbb E|\langle w,Y\rangle|/\|w\|_2\) when \(w\) is supported on \(n\) disjoint triples and sums to zero separately on each. If the players use \(m,n\) output triples, respectively, then
\[
 \|F\|_{\rm F}\le3c_n/4,\qquad \|G\|_{\rm F}\le3c_m/4,\qquad u\le 9c_nc_m/16 .
\]
Indeed, by Hilbert–Schmidt duality take any \(Q=\Pi_X Q\Pi_Y\) with \(\|Q\|_{\rm F}=1\). The quantity \(2\langle Q,F\rangle\) is at most the expected maximum of the coordinate ranges of the triples of \(QY\). Write \(Q_i\) for its three-row blocks and let \(U_i\) be independent uniform row permutations of these triples. Their row means vanish, so \(\mathbb E U_iQ_i=0\). By conditioning on \(U_i\) and convexity of the range, for fixed \(Y\),
\[
 \max_i {\rm range}(Q_iY)\le \mathbb E_U{\rm range}\Bigl(\sum_i U_i Q_iY\Bigr).
\]
The merged matrix \(B=\sum_iU_iQ_i\) has \(\mathbb E\|B\|_{\rm F}^2=\|Q\|_{\rm F}^2\). For any three numbers their range is half the sum of their three pairwise absolute differences. Each pairwise row difference of \(B\) belongs to the input block-centering subspace. Thus
\[
 \mathbb E_Y{\rm range}(BY)
 \le \frac{c_n}{2}\sum_{j<k}\|B_j-B_k\|_2
 \le \frac{3c_n}{2}\|B\|_{\rm F}.
\]
The last step uses \(\sum_{j<k}\|B_j-B_k\|^2=3\|B\|_{\rm F}^2\), as the three rows sum to zero. Average in \(U\) and divide by two; exchange the players for the other bound. The same reduction to \(\sup_n c_n\) works for countably many components by applying it to finite submatrices on both sides, replacing a directed edge outside a retained component by the zero vector. The truncated traces converge to the original because the omitted output event on either side has probability tending to zero. No restriction is placed on other observations that influence the choice of an edge.

**Two triples, exactly.** One has \(c_1^2=2/3\) and \(c_2^2=17/24\). In each block permute coordinates and reverse their signs simultaneously to write \(w=(a,b,-a-b)\), with \(0\le a\le b\). The absolute value of its random signed sum is uniformly distributed, with multiplicity, on \(0,2a,2b,2(a+b)\). Its variance is \(2(a^2+ab+b^2)\); optimizing its mean gives \(c_1^2=2/3\). For two independent symmetric block sums \(X_1,X_2\),
\[
 \mathbb E|X_1+X_2|=\mathbb E\max(|X_1|,|X_2|).
\]
Interleave the two sorted triples of nonzero-list entries, breaking ties arbitrarily (a listed entry can be zero). In the average of the 16 maxima each listed entry of a block occurs \(1+\#\{\text{earlier entries from the other block}\}\) times, accounting for the other block's distinguished zero. If these multiplicities on one block are \(s,t,v\), its contribution is \(A a+B b\) for \(A=(s+v)/8,\ B=(t+v)/8\). Relative to the variance quadratic form its squared dual norm is \(2(A^2-AB+B^2)/3\). Sum these norms squared for the two blocks. For the 20 interleavings the resulting values and multiplicities are
\[
\begin{array}{c|rrrrrr}
\text{squared dual norm}&61/96&31/48&2/3&65/96&11/16&17/24\\
\text{multiplicity}&2&2&6&6&2&2 .
\end{array}
\]
To reproduce the count, select each three-element subset of the six positions for the first block, start both counters at zero, read its three multiplicities in each block by the preceding rule, and substitute into the displayed quadratic. The table bounds every possible ordering, including ties, by \(17/24\). Equality holds for the two blocks \((1,1,-2)\) and \((1,1,-2)/4\). Their lists are separated and their variances and means saturate the displayed dual norm.

Consequently, for **arbitrary physical strategies whose antipodal edges are contained in at most two disjoint output triples on each side**, the exact maximum is \(u=51/128\), equivalently \(P=179/512\). The upper bound follows from \(9c_2^2/16\). For attainment use the cyclic success rule on the first mixed triple of two successive blocks. If both are monochromatic on the observed stack, orient a fixed pair in the first triple according to its common sign. Input stacks with all their two triples monochromatic give zero oriented product, independently of this fallback. The sole first-block mixed–mixed contribution to \(u\) is \(3/8\), and a double monochromatic first block has probability \(1/16\) and contributes a second \(3/8\) conditionally. The resulting \(3/8+(3/8)/16=51/128\) matches the upper bound.

**Scalar target at the reduction stage.** An upper bound \(\sup_n c_n\le\sqrt{32/45}\) would give the sharp \(7/20\) probability bound for any number of disjoint triangle components. The candidate scalar constant cannot be lowered: concatenating blocks \(4^{-k}(1,1,-2)\) separates each earlier nonzero value from all later tail sums. The absolute mean is the sum of the first nonzero-block contributions, while variances add, giving squared ratio \((2/3)\sum_{k=0}^{n-1}16^{-k}\) and limit \(32/45\). The subsequent sharp marked-induction proof establishes this scalar statement. Extending the resulting triangle theorem to unrestricted graphs remains open.
