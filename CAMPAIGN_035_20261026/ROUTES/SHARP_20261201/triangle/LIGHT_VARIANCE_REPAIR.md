# A variance repair on the partially identified triangle

Under the common triangle hypotheses of DIFFUSE_LIGHT.md the conditional conclusion \(\mathbb E B\le\ell\) extends to \(103/32\le\ell<M\). The improvement comes from accounting for the actual signs of unselected light labels inside the equality subgroup. This note does not classify the nontriangle forms above this smaller cutoff.

Let \(d=M-\ell\le1/32\), \(k=13d/32\le K=13/1024\), \(e=3d/4\le3/128\), and \(s\le\min(e-\eta,k-\eta/4)\) as before. In the concentrated branch \(R\le1/2\), retain every heavy label and, if necessary, the largest light labels until \(m=r+\eta\le3/32\). Every class has a representative. Conditional on the event \(A\) of equality within each selected bin, the three representative signs \(z_a\) and all unselected signs are independent. Let \(g_0\) return the representative on \(D_a\), and let \(f_0\) be the reciprocal physical response on mixed \(z\), leaving both continuations intact. As in ENTROPY_REPAIR.md, \(W(f_0,g_0)-W(f_0,g)\ge m/4\). In this signed game conditional on \(A\), \(m\) is the true mixed mismatch because every unselected hat remains distinct and every wrong-class selection differs from its proper representative.

At a fixed mixed output word the reciprocal response has score margin at least \(1/4\) against \(g_0\). Switching to \(g\) can improve a competitor's score difference over that reference only on mixed input points where the actual selected output sign differs from the representative's. At such a point the difference of the two possible response scores changes by at most four. Thus the extra response payoff over \(f_0\) is bounded by \((4(\eta+Q)-1/4)_+\), where \(Q\) sums the mismatched unselected good weights. For each good light label the target is the sign of its own class representative, so conditional on any fixed \(z\) these are independent fair mismatch bits. In particular the law of \(Q\) is the same on all six mixed words, even though the corrupted \(\eta\) points may use identical hats. Thus the unconditional gain is at most \(3J\) where
\[
             J=\mathbb E(\eta+Q-1/16)_+.
\]
Let \(b=(m+\eta)/2-1/16\), the mean of the variable inside the hinge. Its variance is at most \(sr/4\). Cauchy--Schwarz gives \(J\le(b+\sqrt{b^2+sr/4})/2\). Here \(m/6-b>0\), using \(m\le3/32\) and \(\eta<3/128\). Also
\[
 s/4+\eta/6\le K/4+e/6\le1/128,qquad
 1/48-5m/36\ge1/128 .
\]
Hence \(sr/4\le m(1/48-5m/36-\eta/6)=(m/6-b)^2-b^2\). Squaring proves \(J\le m/12\), including \(m=0\). The unilateral loss therefore pays the gain on \(A\), yielding the same conditional Bellman ceiling \(\mathbb E[B\mid A]\le3+U/2\). This improves the permitted residual mass for this particular subgroup to \(3/32\).

For \(R\le1/2\) apply the concentrated hinge proof with \(D=3/32-\eta\). Its Markov budget has margin \(3/32-6K-1/88=35/5632>0\); thus \(\mathbb E[(B-\ell)_+1_{A^c}]\le(d/3)\Pr(A)\). The deficit on \(A\) covers this with margin at least \(103/32-3-13/64-1/96=1/192\).

For \(R>1/2\) use the conditional quarter first-moment estimate of QUARTER_CONDITIONAL_ENTROPY.md. Here \(f(t)=t[1+\log(1/(4t))]\le1/4\), while on light labels \(f(w_j)\le4K-7\eta/10\) since \(14/5<\log(256/13)<3\) and \(w_j\le K-\eta/4\). The inequalities on the natural logarithm can be checked with the exponential series. For example, the degree-eight Taylor sum of \(\exp(3)\) exceeds \(256/13\); \(\exp(14/5)\le(11/4)^3/\exp(1/5)<(11/4)^3/(6/5)<256/13\). The heavy and light sum thus satisfies
\[
 S\le \tfrac14(3/4-\eta-R)+(4K-7\eta/10)R
  \le 1/16+2K-(3/5)\eta\le(3/10-\eta)^2.
\]
Since \(w\le U/4+\eta+\sqrt S\), the conclusion is \(w\le13/128+3/10<\ell/8\); the margin at \(103/32\) is \(1/1280\).
