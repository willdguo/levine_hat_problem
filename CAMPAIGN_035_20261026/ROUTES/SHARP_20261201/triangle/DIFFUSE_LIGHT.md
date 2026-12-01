# The repeated-triangle bound at 361/112

Let \(M=13/4\) and \(361/112\le\ell<M\). Suppose that every exterior above \(\ell\) has the common directed physical triangle quarters, old label classes and the two mixed-error estimates of ENTROPY_REPAIR.md, relative to \(M\). Then \(\mathbb E B\le\ell\). For the 48 secondary triangle classes with ceiling \(T=155/48\), their sharper full-error estimate gives the second price throughout this interval because \(3(T-361/112)/4=1/224<13(M-T)/32\). A global theorem additionally requires the complete physical catalogue at the desired cutoff and the other two family implications.

Write \(d=M-\ell\), \(e=3d/4\), \(k=13d/32\le k_*=39/3584\). Take the common classes and conditional upper-tail data of ENTROPY_REPAIR.md. On mixed quarter \(D_a\), the label \(j\in J_a\) has probability \(w_j=\Pr(D_a,g=j)\); the lost mixed mass is \(\eta\). The classes are disjoint, so \(w_j\) is the full good mixed mass of label \(j\). Put \(s=\min(e-\eta,k-\eta/4)\). The nonempty upper-family case has \(s>0\); otherwise there is no claim to check. Let \(R\) be the total light mass of labels with \(0<w_j\le s\).

**Concentrated case.** If \(R\le9/16\), use the hinge-entropy proof with \(mu+r\le R\le9/16\). Its exact worst-case budget is
\[
 \frac5{64}-6k_*-\frac9{16\cdot44}=\frac1{19712}>0.
\]
It follows that \(\E[(B-\ell)_+1_{A^c}]\le(d/3)\Pr(A)\). The subgroup deficit is at least \(\ell-3-13/64\ge9/448\), whereas \(d/3\le1/112\). This settles both the case with selected light labels and the simpler case where the upper family is contained in \(A\).

**Diffuse case.** Suppose \(R>9/16\). The good heavy mass is \(H=3/4-\eta-R<3/16-\eta\). Decompose each score into its monochrome part, its wrong-class mixed part, and its good mixed part. The half-range is subadditive. Compressing the equal three hats gives a true residual rule on the monochrome part, and the wrong-class part has half-range at most \(\eta\) pointwise. For the good part set \(v_{ij}=\E[X_i1_{D_a,g=j}]\) for \(j\in J_a\). Its score vector is \(vY\), so
\[
 w\le U/4+\eta+\frac1{\sqrt2}\bigg(\sum_{ij}v_{ij}^2\bigg)^{1/2}.
\]
Here every pair of distinct coordinate vectors has Euclidean distance \(\sqrt2\), and independence of the output signs gives \(\E\|vY\|_2^2=\sum_{ij}v_{ij}^2\). For an event \(A\) of probability \(w>0\), let its column be \(v=\E[X1_A]\). For a finite unit vector \(u\), independence of the fair inputs gives \(\E e^{t\langle u,X\rangle}\le e^{t^2/2}\). On the event, Jensen yields \(w\exp(t\langle u,v\rangle/w)\le e^{t^2/2}\). Minimizing in \(t\) and taking the supremum over \(u\) gives \(\|v\|_2^2\le2w^2\log(1/w)\). The zero-probability case follows directly, and the argument also bounds all finite projections of a countable column. Consequently it suffices to bound \(S=\sum_j w_j^2\log(1/w_j)\).

Use the natural logarithm and put \(f(t)=t\log(1/t)\). For heavy labels \(w_j\le H<3/16\), monotonicity gives \(f(w_j)\le f(3/16)<c=(3/16)(17/10)\). For light labels, \(f'(t)=\log(1/t)-1>3\) for \(0<t\le k_*\), and \(w_j\le s\le k_*-\eta/4\). Therefore
\[
 f(w_j)\le f(k_*)-3\eta/4 < b-3\eta/4,\qquad b=(23/5)k_* .
\]
Indeed \(e^4<81<3584/39\); the positive Taylor sums of \(\exp(17/10)\) through degree five and \(\exp(23/5)\) through degree eight exceed \(16/3\) and \(3584/39\), respectively. Thus
\[
\begin{aligned}
 S&\le c(3/4-\eta-R)+(b-3\eta/4)R\\
  &\le (3/16)c+(9/16)b-(c+27/64)\eta
    =25209/286720-(237/320)\eta.
\end{aligned}
\]
In the second line \(R>9/16\) and \(b<c\). Since \(25209/286720<9/100\) and \(237/320>3/5\), this is at most \((3/10-\eta)^2\). The square root has positive right side since \(\eta<e\le9/448\). Combining the estimates gives
\[
 w\le13/128+3/10=257/640 < (361/112)/8
\]
with gap \(3/2240\) at the left endpoint. In particular \(\mathbb E B\le\ell\) in both cases.
