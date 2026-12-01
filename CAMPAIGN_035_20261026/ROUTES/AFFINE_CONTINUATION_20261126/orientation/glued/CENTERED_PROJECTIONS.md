# Triple-centered moments of an unrestricted selector

Let `F` denote the first-moment matrix with entries
\(F_{ij}=\mathbb E[1_{\{f(Y)=i\}}Y_j]\). Independently partition the output and input coordinates into triples and write \(P_X,P_Y\) for the orthogonal projections subtracting the mean on each triple. For every measurable selector,
\[
             \|P_X F P_Y\|_{\mathrm F}^2\le 2/5.
\]
Consequently the contribution \(\operatorname{tr}((P_XFP_Y)(P_YGP_X))\) to the two-player correlation is at most \(2/5\) for arbitrary selectors on both sides. The constant is attained by the recursive cyclic strategy with its natural partitions. Three other terms, involving complementary projections, are present in the full trace.

**A range inequality.** Consider finitely many real triples \(z_i\), each of coordinate sum zero, and their independent uniform coordinate permutations \(U_i\). The expected range of \(\sum_i U_i z_i\) dominates the range of the union of all their coordinates. By conditional Jensen we may retain just the one or two triples containing the two extrema. For a single retained triple the assertion is equality. For two, let \(L(v,w)=\mathbb E\operatorname{range}(Uv+Vw)\). For any three reals the range equals half the sum of the three pairwise absolute differences. A fixed directed difference in a randomly permuted triple is symmetric and its absolute value is uniform on the list of its three unsigned differences, with multiplicity. For independent symmetric variables the expectation of the absolute sum is the expectation of the larger absolute value. Hence
\[
 L(v,w)=\tfrac32\mathbb E\max(D_v,D_w),
\]
where the gap samples are independent. In particular \(L\) is unchanged by replacing \(w\) with \(-w\) or by permuting either triple. Take the overall maximum from \(v\) and minimum from \(w\). Align the maxima of \(v,-w\), and put \(z=(v-w)/2\) in this ordering. Joint convexity of \(L\) and interchange symmetry give \(L(v,w)\ge L(z,z)\). If the two successive gaps in sorted \(z\) have sizes \(a\le b\) in either order, the three unsigned differences are \(a,b,a+b\). Thus
\[
 L(z,z)=\frac{a+3b+5(a+b)}6=a+\tfrac43 b
         \ \ge\ 2\max z=\max v-\min w,
\]
where \(\max z\le(a+2b)/3\) uses its zero sum. This proves the range inequality, including ties.

**Moment bound.** Test against any finite-support matrix \(Q=P_XQP_Y\) of Frobenius norm one. For the physical directed vector \(r=e_{f(Y)}-e_{f(-Y)}\), one has \(2\langle F,Q\rangle=\mathbb E\langle r,QY\rangle\). This is at most the expected coordinate range of \(QY\), even if the two selected labels lie in different triples. Zero rows outside the support cause no change to the range because every triple is centered. Write \(Q_i\) for its three-row blocks and \(B=\sum_i U_iQ_i\). The lemma bounds the expected coordinate range by \(\mathbb E_{Y,U}\operatorname{range}(BY)\). Each row difference of \(B\) is balanced on each input triple. Applying the [sharp scalar theorem](../../TRIANGLE_THEOREM/triangle-bound.tex) to the three row differences gives
\[
 \mathbb E_Y\operatorname{range}(BY)
 \le\tfrac12\sqrt{32/45}\sum_{j<k}\|B_j-B_k\|_2
 \le\tfrac32\sqrt{32/45}\|B\|_{\mathrm F}.
\]
The last inequality uses \(\sum_{j<k}\|B_j-B_k\|^2=3\|B\|_{\mathrm F}^2\). The independent zero-mean permutations yield \(\mathbb E\|B\|_{\mathrm F}^2=1\). Negating the test matrix gives the same bound on the absolute pairing. Duality and exhaustion by whole finite triples yield the assertion. The raw matrix is Hilbert–Schmidt by Bessel's inequality applied to each output indicator, followed by summation over the disjoint events. Thus all four projected traces exist for countably infinite input and output sets.
