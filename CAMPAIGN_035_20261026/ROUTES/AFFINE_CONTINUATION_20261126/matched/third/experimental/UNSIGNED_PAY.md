# Pricing the true high mass in the matched-exterior comparisons

Use the hypotheses and notation of the dated matched proof, \(\Pr_C(E)=p>1/2\), \(S>t\ge5/8\), \(M\ge3/4\), \(\delta=(1-M)/2\), \(d=1-M/2\), \(T=M-d\). Set \(X(x)=M-Q_x\) on numerical highs, \(X=0\) elsewhere, and \(\bar X=\mathbb E_CX\). It is important that \(Q\) here is the actual raw pair score. The paid high mass is exactly \(pM-\bar X+(1-p)\delta\). In particular \(\bar X\ge pM+(1-p)\delta-5/8\).

The positive matched-literal budget yields the stronger inequality
\[
 B_{\rm low}:=\int_{D\setminus E}(s-\delta)_+
 \ \le\ 5/8-pM+\bar X-(1-p)\delta.
\]
Indeed (2) of the matched proof bounds \(\int_D(Q-\delta)_+\); the high part is exactly \(p(M-\delta)-\bar X\), since \(Q>d>\delta\) on \(E\). Replacing \(\bar X\) by the signed deficit gives the previously used weaker bound.

In any inner group of mass \(g\), let \(c_2,c_3\) be its unnormalized structural two- and three-high masses. Write \(x_k,L_k,P_k\) for its stored raw variable, signed low deficit and mass at count \(k\). The true four-point summed raw high deficit is \(2\sum_k x_k=4g\bar X\); \(x_0=0\). The four exterior points have the same uniform marginal conditional on all inner data, and every low of a structural square is matched. Consequently
\[
\begin{aligned}
 2\sum_k x_k &\ge g[4pM+4(1-p)\delta-5/2],\\
 2\sum_k x_k+\sum_k L_k&\ge g[4pM+4(1-p)\delta-5/2]+c_2+c_3/2,\\
 2\sum_k x_k&\ge 4g(p-1/2)T .
\end{aligned}
\]
For the second comparison, summed marked-low weights are at least \(c_2+c_3/2-\sum L_k\), since \((s-\delta)_+\ge 1/2-(d-s)\). For the third comparison, the raised raw exterior ceiling is \(d+T/2\), giving \(\bar X\ge(p-1/2)T\). This last scalar condition on raw deficits is already present in the native graph LP in endpoint-relaxed form. The present row also uses \(4gp=\sum kP_k\), taking a lower endpoint bound coefficientwise. No numerical high property is imposed on a low.

In addition, for \(0\le\eta\le1\) the global rooted matched-low inequality of the parent proof becomes
\[
 \eta c_2+c_3/2\le\eta L_2+L_3+
          4 R\bigl(p+\eta(r-p)\bigr)\,[5/8-pM+\bar X-(1-p)\delta].
\]
All variables in this display are summed over the groups. The right bracket is nonnegative on the true chart, so the same monotone coefficient and density endpoint choices as in the existing signed builder remain valid. The native pair-graph columns store \(X_k/2\); the new builder therefore places the price \(-2R\) on each of its four group raw columns. It requires the physical component and pair-graph auxiliary blocks present in modes 33–36 and 40–41. The underlying square thinning proof and zero-mass conventions are unchanged.
