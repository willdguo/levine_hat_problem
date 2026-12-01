# A physical mismatch radius of \(25/304\)

On either player's three mixed head hats take the reciprocal cyclic references of the physical triangle comparison. Preserve both actual continuations on their monochromatic heads. If one selector has unconditional mixed mismatch mass \(m\le25/304\), the game correlation is at most \(3/8+U/16\) against an unrestricted opponent. The previous radius in the entropy comparison was \(5/64\).

Write \(g_0(\alpha)=a\) for the unique transition \(\alpha_a=1,\alpha_{a+1}=-1\) of a mixed input word, and \(f_0(y)=i\) for the reciprocal transition \(y_i=1,y_{i-1}=-1\) on the three representative outputs. There are six mixed words on each side. For the rule \(g\) write \(h\) for the wrong-head part of its mismatch \(m\). The reference comparison gives
\[
 W(f_0,g_0)\le3/8+U/16,\qquad
 W(f_0,g_0)-W(f_0,g)\ge(m+h)/4 .
\]
Indeed the reference scores on a mixed head are \(1/2,0,-1/2\); the monochrome contributions to all three head scores agree, and the monochrome score difference of a head and an outsider has magnitude at most \(1/4\). We bound the opponent's gain over \(f_0\) by the second quantity.

On mixed \(y\) the reference winner \(i\) still beats every other head, because changing \(g_0\) to \(g\) changes any score difference by at most \(4m<1/2\). For each mixed \(\alpha\) put
\[
 p_\alpha(y)=\Pr_X\{X_{\rm head}=\alpha,\ y_{g(X)}\ne y_{g_0(\alpha)}\}.
\]
On this event \(E\), for every outside input hat \(k\),
\[
 |\mathbb E[X_k1_E]|\le\min(p_\alpha,1/8-p_\alpha).
\]
The first bound follows from \(|X_k|=1\), and the second follows by applying it to the complement in the same head word, on which \(X_k\) has total mean zero. Say \(\alpha\) is good for mixed \(y\) when \(\alpha_i y_{g_0(\alpha)}=1\). The change in the outsider's score relative to \(i\) on this head word is
\[
 2\alpha_i y_{g_0(\alpha)}p_\alpha-2y_{g_0(\alpha)}\mathbb E[X_k1_E].
\]
For a good word it is at most \(4\min(p_\alpha,1/16)\); for a nongood word it is nonpositive. Subtract the original outsider margin \(1/4\). The optimal gain on this \(y\) is at most
\[
 4\left(\sum_{\alpha\text{ good}}\min(p_\alpha(y),1/16)-1/16\right)_+ .\tag{1}
\]
On monochrome \(y\) there is no gain because the reference keeps the actual choice.

Let \(m_\alpha,h_\alpha\) denote the error and its wrong-head part in head word \(\alpha\). For an error choosing an outsider, the probability that \(y\) is mixed, its old source word is good, and the actual output sign differs is \(5/16\). In fact five of the six mixed opposite head words are good and the outside sign differs independently with probability \(1/2\). For a wrong head, the probability is at most \(1/2\) from the required sign difference alone. Fixing any one word \(\alpha\), (1) is at most four times the sum over the good words other than \(\alpha\), since this word contributes at most \(1/16\). The expected gain is therefore bounded by
\[
 \frac54(m-m_\alpha)+\frac34(h-h_\alpha).
\]
If \(5m_\alpha+3h_\alpha\ge4m+2h\) for any word, this pays the desired \((m+h)/4\).

Assume consequently \(5m_\alpha+3h_\alpha\le4m+2h\) for all six words and \(m>0\). Drop the cap inside (1) as an upper bound. Write the individual masses by source word and erroneous physical output, normalized to total one by dividing by \(m\). The uncapped expected positive part minus \((m+h)/4\) is convex in these normalized masses. They obey a simplex constraint and six linear inequalities. At most one of the latter can be tight, because the total of their unnormalized left sides is \(5m+3h<2(4m+2h)\). Each vertex therefore has at most two positive masses. Concentrating all the mass on one head word violates its inequality, even if its errors use more than one output; hence every vertex is supported on exactly two distinct input head words, each with one erroneous output. Relabel these words so the first has the tight inequality. If their wrong-head indicators are \(a,b\in\{0,1\}\), the normalized masses are
\[
 p=\frac{4+2b}{5+a+2b},\qquad 1-p .
\]
This vertex argument applies immediately to finite rules. A countable set of error outputs can be approximated by merging the tail of outside labels into one outside label. The masses and head-type inequalities are preserved and the change in the uncapped expected hinge is at most four times the merged mass.

For the two atoms write \(v(y),w(y)\) for the indicators of a mixed output that is good for that source word and has an erroneous sign. Two outside outputs may coincide. Alongside the three actual head labels, two additional fair labels suffice to cover every case. The exact vertex test is the 32-word average
\[
 \mathbb E_y\big(4m(pv(y)+(1-p)w(y))-1/4\big)_+
    -\frac m4\big(1+pa+(1-p)b\big).
\]
At \(m=25/304\), its maxima in the four cases \((a,b)=(1,1),(1,0),(0,1),(0,0)\) are respectively
\[
 -1/608,\qquad -53/3648,\qquad-15/8512,\qquad0.
\]
[mixed_repair.py](mixed_repair.py) verifies these values by the cyclic definitions on all 480 choices of two distinct source words and their two erroneous labels. The displayed expression vanishes at \(m=0\) and is convex in \(m\), proving it is nonpositive throughout the stated interval. Combining with the unilateral reference loss proves the Bellman comparison.

## Consequence for the common repeated-triangle branch

The [diffuse-light comparison](../triangle/DIFFUSE_LIGHT.md) extends to \(\ell=825/256\) under the same quarter and local-price hypotheses. Put \(d=13/4-\ell=7/256\) and \(k_*=13d/32=91/8192\). In the concentrated case the discarded mass budget is now \(25/304-\eta\), by the theorem above; with light mass \(R\le9/16\) the hinge-entropy margin is
\[
 25/304-6k_*-9/(16\cdot44)=2399/856064>0.
\]
Thus the mean upper-tail excess outside the sign-agreement subgroup remains at most \((d/3)\Pr(A)\), and the deficit on the subgroup pays it since \(\ell-3-13/64-d/3=1/96\).

For \(R>9/16\) use the same light and heavy moment estimates, with \(c=(3/16)(17/10)\) and \(b=(23/5)k_*\). The derivative \(f'(t)>3\) for \(t\le k_*\) follows from \(e^4<81<8192/91\). The previous upper logarithm comparison applies as \(8192/91<3584/39\). The new constant gap in the squared estimate is
\[
 9/100-[(3/16)c+(9/16)b]=4887/3276800>0 .
\]
The subtracted linear coefficient in \(\eta\) is still \(237/320>3/5\). It follows that \(w\le257/640<\ell/8\), with difference \(13/10240\). For secondary triangle classes of raw ceiling \(T=155/48\), the local projected price follows from the full mixed error exactly as before, since \((13/32)(13/4-T)-(3/4)(T-\ell)=11/3072>0\). This gives \(\mathbb EB\le825/256\) for the common repeated-triangle branch under its physical catalogue assumptions.
