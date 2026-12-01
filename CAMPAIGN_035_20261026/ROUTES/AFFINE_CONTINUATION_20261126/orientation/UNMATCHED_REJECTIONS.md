# Fourier cost of unmatched frequencies

Use the fixed finite noncolliding chart at a maximizing anchor \((a,e)\). Set \(R=\{y:a\cdot r(y)\ne e\cdot y\}\), \(\delta=\Pr(R)=(1-M)/2\), \(d=1/2+\delta\), and \(\chi_v(y)=(-1)^{v\cdot y}\). For every unmatched pair at lifts \(x,x+a\) put \(v=\gamma(x)+\gamma(x+a)+e\ne0\). Then
\[
 d-Q_x\ge 2\Pr(R,\chi_v=+1)=\delta+\widehat{1_R}(v).
\]
Indeed the two literal signs agree exactly when \(\chi_v=(-1)^{1_R}\). Their average is at most the indicator of this agreement. Since \(\chi_v\) is fair, its agreement probability equals \(1/2+\delta-2\Pr(R,\chi_v=+1)\).

Suppose the high set is contained in an exterior \(C\), with kernel \(H\), and the checkpoint high-only estimate \(\mu_s+\ell\le u=1/2+M/4\) applies, where \(\ell=\mathbb E_C[1_{\mathrm{low}}(d-s)]\). This holds in particular for \(M\ge1/\sqrt2,\ S>5/8\) in the dense case of the checkpoint. Give each unmatched pair its normalized mass on its own half \(C\) or \(H\). Write \(b_v\) for their mass at frequency \(v\), \(b=\sum b_v\), and \(W=d+u-2S\). The mass convention means \(0\le b\le2\). Every unmatched pair is low, and the other low deficits are nonnegative, so
\[
 W\ge\mathbb E_H(d-s)+\ell\ge\sum_{v\ne0}b_v\bigl(\delta+\widehat{1_R}(v)\bigr)
 \ge \delta b-\sqrt{\delta(1-\delta)\sum_{v\ne0}b_v^2}.
\]
The final step is Parseval for \(1_R\) and Cauchy–Schwarz. If \(\delta>0\) and \(\delta b>W\), this forces \(\sum b_v^2\ge(\delta b-W)^2/(\delta(1-\delta))\). It covers all unmatched pairs, including one-lift disagreements.

There is also a dimension constraint. Fix \(0\le\epsilon<1/2\) and \(\delta>0\). The frequencies with \(\Pr(\chi_v=+1\mid R)\le\epsilon\) span dimension at most
\[
 \frac{\log_2(1/\delta)}{1-H_2(\epsilon)},
\]
where \(H_2\) is binary entropy. Indeed choose a basis from that very set and let \(k\) be its size, and \(Y\) uniform on a binary \(n\)-cube conditioned on \(R\). Then \(H(Y)=n+\log_2\delta\). Its \(k\) character bits determine a fiber of size \(2^{n-k}\), and by subadditivity their joint entropy is at most \(kH_2(\epsilon)\). Combining the two entropy estimates proves the claim, including an empty basis. For every \(0<\epsilon<1/2\), the total unmatched mass outside this span is at most \(W/(2\delta\epsilon)\) by the deficit bound. The estimate may be vacuous when the deficit budget is too large.

For the both-disagreeing unmatched pairs in [the low-deficit lemma](../far/LOW_DEFICITS.md), the two losses add:
\[
 d-s_x\ge 2\Pr(R,\chi_v=+1)+\Pr(T,\chi_v=+1).
\]
Here \(T\) is the two-agreement orbit event of that lemma. Its proof cancels the integral on the second event inside the agreement indicator, after which the first formula gives the stronger bound. For two distinct nonzero frequencies, the sum of these strengthened fees is at least \(\theta+\delta-1/4\), where \(\theta=\Pr(T)\): \(R,T\) are disjoint, the simultaneous negative fiber has measure \(1/4\), and within it the weight \(2\,1_R+1_T\) has integral at most \(1/4+\delta\). The dimension and concentration bounds impose no unrestricted numerical ceiling without additional control of \(b\) or these frequencies.
