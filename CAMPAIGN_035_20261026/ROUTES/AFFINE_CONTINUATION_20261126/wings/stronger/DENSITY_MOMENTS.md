# Density-aware additive-count comparisons

Use the binary rearrangement theorem and \(H_3,H_4\) recursions in `../../dual_search/LEX_COUNTS.md`. Denote by \(\theta\) the true density of the color under consideration. Its closed interval is \([p,q]\) for highs and \([1-q,1-p]\) for lows. For the four-point sampler, let \(K\) be the number of positions of this color. The formal labels are retained even when some of their random images agree. Each subset of at most three of the formal positions has independent uniform images before conditioning. Consequently \(\mathbb E\binom{K}{j}=\binom4j\theta^j\) for \(0\le j\le3\).

If \(a=2^{-h}\) and \(a\le\theta\le2a\), the pinned binary recursions, followed by scaling from the containing subgroup of density \(2a\), give
\[
 H_4(\theta)=a^3+6a(\theta-a)^2+H_4(\theta-a),\qquad
 H_3(\theta)=4a^2-6a\theta+3\theta^2.
\]
At the shared dyadic endpoints either adjacent branch agrees. For \(H_4\), apply the recursion while the full remaining interval lies in a common dyadic band. Let \(a_1,\ldots,a_h\) be the successive subtracted powers and \(c_i=\sum_{s\le i}a_s\). Then
\[
 H_4(\theta)=\sum_{i=1}^h [a_i^3+6a_i(\theta-c_i)^2]+H_4(\theta-c_h).
\]
Bound the remainder by either \((\theta-c_h)^3\), by dropping the fourth color test, or by \(H_4(\theta_{\max}-c_h)\), by monotonicity. A nondyadic endpoint may be rounded upward here. Each choice yields a cubic polynomial \(g(x)=\sum_{j=0}^3 b_jx^j\) majorizing \(H_4\) throughout the box. Thus
\[
 \Pr(K=4)\le H_4(\theta)\le \sum_{k=0}^4\Pr(K=k)\sum_{j=0}^3 b_j \frac{\binom kj}{\binom4j}.
\]

For a marked high or low position, let \(W\) be a nonnegative function of that position, vanishing outside the prescribed mark class. Condition on the marked position. The remaining three positions have uniform marginals and any two are independent uniform. If \(J\) counts the remaining positions of the desired color, then \(\mathbb E[J\mid\mathrm{mark}]=3\theta\) and \(\mathbb E[\binom J2\mid\mathrm{mark}]=3\theta^2\). The rooted rearrangement bound and the quadratic formula above therefore give
\[
 \mathbb E[W1_{J=3}]\le H_3(\theta)\mathbb EW=
 \mathbb E\big[W(4a^2-2aJ+\tbinom J2)\big].
\]
Sum over the four possible marked positions. For the signed high deficit, its square-total at count \(k\) is \(A_k\), with complementary total \(k(4+n)P_k-A_k\) on \(M\le n\). For a signed low deficit these totals are \(L_k\) and \((4-k)(5-m/2)P_k-L_k\) on \(M\ge m\). All are sums of nonnegative single-position functions under the same assumptions as the original lex bounds. The inequalities are global. No higher conditional-count identity given the full kernel pair is needed.
