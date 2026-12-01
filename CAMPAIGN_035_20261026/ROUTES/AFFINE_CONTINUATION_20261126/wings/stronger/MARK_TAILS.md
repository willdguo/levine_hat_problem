# Marked response near its maximum

Work in the chart's exterior space, identified with a vector space over \(\mathbb F_2\). For a color class \(E\) of density \(\theta\), let
\[
 r_E(x)=\mathbb E_{y,z}1_E(y)1_E(z)1_E(x+y+z).
\]
The marked four-point sampler has this response at a specified position \(x\). For any set \(F\), the four-set compression theorem in `../../dual_search/LEX_COUNTS.md` bounds \(\mathbb E1_F r_E\) by \(\mathbb E 1_{F^*}r_{E^*}\) for the respective binary initial segments. Enlarge \(E^*\) to an initial segment of dyadic upper density \(u\ge\theta\). This can be done in a larger binary space by copying all original hats over unused bits if the upper endpoint needs more binary positions. The initial segments are nested and \(r\) increases pointwise with the segment.

Suppose a marked-point weight \(w\) is nonnegative, is bounded by \(C\), and has support of mass at most \(v\). For \(z\ge0\), choose \(F=\{w>0,r_E>z\}\), so \(\Pr(F)\le v\). Then
\[
 \mathbb E[w r_E]\le z\mathbb Ew+C\mathbb E[1_F(r_E-z)]
 \le z\mathbb Ew+C\sup_{\Pr(B)\le v}\mathbb E[1_B(r_{[u]}-z)].
\]
For the histogram of the response to the initial segment \([u]\), maximize the last expression by filling up to mass \(v\) with its largest values above \(z\). Denote this rational maximum by \(K(u,v,z)\). This applies equally to signed deficits themselves and their complements with respect to \(C\). The support upper bound \(v\) is \(q\) for a high mark and \(1-p\) for a low mark.

Here is the complete histogram recursion, using mass relative to the full space. Inside a subgroup of mass \(U\), an empty initial segment has response zero and a full segment has constant response \(U^2\). Otherwise take the largest dyadic power \(a\le u\). For \(u=a\), the histogram has value \(a^2\) on mass \(a\) and zero elsewhere. For \(u=a+b>a\), the class fills a subgroup of mass \(a\) and has a tail of mass \(b\) in the other coset of a larger subgroup of mass \(2a\). Outside this larger subgroup the response vanishes. In its filled half the response equals \(a^2+3b^2\), by separating the three positions into patterns with zero or two tail points. The two tail points are independent in every two-tail pattern. In its other half the three patterns with one tail point contribute \(3ab\) and the three-tail pattern gives the response histogram for the tail within a subgroup of mass \(a\). The recursion terminates for dyadic \(u\).

Summing the inequality over the four formal marks gives
\[
 W_{k_*}\le z\sum_k W_k+4C K(u,v,z),
\]
where \(k_*\) is the required high count when all three other positions have the target color. For high marks use \(A_k\), or \(k(4+n)P_k-A_k\), and \(C=4+n\). For low marks use \(L_k\), or \((4-k)(5-m/2)P_k-L_k\), and \(C=5-m/2\). The corner \(z=\max r_{[u]}\) recovers the earlier pointwise estimate. Every test between successive histogram values is implied by its endpoints, since the right-hand side is affine in \(z\) there. These are global inequalities. The separate builder `lex_mark_tails.py` appends all endpoint prices.
