# Reducing all repeated triangles at the target to a two-parameter inequality

Set \(L=16/5\), \(M=13/4\), and let \(U\) denote the unrestricted supremum of the correlation. A maximizing three-generator anchor has seven fixed directed physical witnesses. Write \(B(y)\) for the associated eight-position exterior sum, so \(\mathbb E B=8w\). Assume every exterior above \(L\) on this anchor is a repeated triangle from the sharp census. The analytic reduction and the rational interval certificate below prove a contraction of any excess over the target under the displayed local price hypotheses.

## Label weights and true physical conditioning

If the high set \(G=\{B>L\}\) is empty, the conclusion is immediate. Otherwise, the common directed mixed quarters \(D_i\) of the three physical heads have mass \(1/4\) each. Their three distinct old frequencies define disjoint label classes \(J_i\). For \(j\in J_i\) let \(w_j=\Pr(D_i,g=j)\). Let \(\eta=3/4-\sum_j w_j\). For any high word there is a choice of three target fourth signs with wrong-sign mass \(q\) on these correct-class events. The local prices used here are
\[
 q+\eta\le\tfrac34(M-B),\qquad q+\eta/4\le\tfrac{13}{32}(M-B).
\]
They imply \(0\le q<s=\min(3/80-\eta,13/640-\eta/4)\) and \(B-L\le(32/13)(s-q)\). For original triangles the November projected prices apply. For the 48 secondary triangles their new projected certificates are required at this cutoff. For the next 43 triangles the full error bound \(3(77/24-B)/4\) alone implies both displayed inequalities. All cited classes use the same physical quarters and projected targets: disagreement on one mixed physical word costs \(1/8>2(3/80)\), and an anchor containing the exceptional plane would have exterior at least \(8(1/2-2(3/80))>M\).

For a threshold \(D=D(\eta)\) with \(0<D\le1/8-\eta\), choose all labels of weight greater than \(s\), then the largest positive light weights until the residual weight \(r\le D\). Each class has selected mass since its mass is at least \(1/4-\eta>D\). Let \(A\) be the subgroup where the selected labels within each of the three classes have equal signs. It is invariant under each old anchor generator. Given \(A\), identifying the selected labels with their representative in each class gives an ordinary game on independent fair physical hats. When some light labels are selected, denote their number by \(m\) and their smallest weight by \(u\), so \(D-u<r\le D\) and \(0<u\le s\). Every unselected weight is at most \(u\). With no selected light use \(u=s\); then \(G\subseteq A\).

## The mean on the subgroup

Let \(Z=\sum_{j\text{ unselected}}w_j I_j\) for independent fair bits \(I_j\). The bits are the actual ratios of unselected signs to their own representative. For every admissible \(r,\eta\),
\[
 \mathbb E[B\mid A]\le 3+U/2-2(r+\eta)
       +4\mathbb E(Z-1/16)_+ +16\mathbb E(Z-1/16+\eta)_+. \tag{1}
\]
Here the correction cost is relative to the three genuine representative hats. Replace the selector on each mixed quarter by its representative, and let the reciprocal response choose a cyclic winning head on mixed representative signs. Both reference selectors retain the original corresponding monochromatic continuations. Their joint payoff is at most \(3/8+U/16\). The actual selector against the reciprocal response loses at least \((r+\eta)/4\), from the physical head-versus-outsider margin \(1/4\) and head-versus-head margin \(1/2\). This comparison is taken on the product space after the equality identifications, before conditioning on any sign ratios.

To bound the gain of a new response, write \(z_i\) for the representatives, condition on all ratios within each class and all absolute signs outside the classes. The three \(z_i\) remain independent. Temporarily correct the wrong-class events to their representative. Let \(t_i\) be the fraction of quarter \(i\) where the corrected sign is \(-z_i\), and put \(T=\sum_i t_i=4Z\). At a mixed word the correct-only change in any score contrast is at most \(T\). The other changes contribute at most \(4\eta\), so the winning head remains best among the heads by \(4r+4\eta\le1/2\). The reciprocal response is already unchanged on monochromatic words.

For an outside competitor, the correct-only score relative to the reciprocal head has an upper bound \(L_z\le T-1/4\). Its positive part averaged over the eight words, counting only the six mixed words, is at most
\[
 K(t)=\tfrac18[3(T-1/4)_+ +\sum_i(T-t_i-1/4)_+]
 \le\tfrac58(T-1/4)_+ .
\]
To see the first bound, in the pair of mixed words with the same winning head the only free head moment from the remaining quarter \(a\) has opposite multipliers and magnitude at most \(t_a\). Each outside moment sum has magnitude at most \(T\). Thus the sum of the two gains is at most the sum of the hinges at \(T-1/4-(t_a\pm v_a)/2\), where \(|v_a|\le t_a\). Its maximum in \(v_a\) occurs at an endpoint. For the second inequality use the convex chord from zero to \(T\) and \(\sum_i(T-t_i)=2T\); at \(T=0\) both sides vanish.

On an omitted wrong-class event in quarter \(a\), the true sign is either a signed \(z_b\) with \(b\ne a\), or a fixed outside sign. It mismatches \(z_a\) on at most four mixed words out of eight. For fixed ratios, let \(\eta(z)\) be the wrong-class input mass with mismatched signs at \(z\). We have \(0\le\eta(z)\le\eta\) and \(\mathbb E_z[1_{\rm mixed}\eta(z)]\le\eta/2\). Its addition raises the contrast by at most \(4\eta(z)\). Since the gain of a positive part under a nonnegative increment is nondecreasing in its base, the additional response gain is at most
\[
 \tfrac12[(T-1/4+4\eta)_+-(T-1/4)_+].
\]
Indeed the increment at base \(T-1/4\) is a convex function of \(\eta(z)\) vanishing at zero; apply the chord to \(\eta\), treating \(\eta=0\) separately. Combining with \(K(t)\), taking expectations, and multiplying by eight proves (1). This uses the same three representative hats on both occurrences of a sign, even for an output label that is right on one quarter and wrong on another. [Independent move comparison](../deficit/tri_sharp/MOVE_AUDIT.md)

Put \(h(b,v)=(b+\sqrt{b^2+v})/2\). Since \(\mathbb EZ=r/2\) and \(\operatorname{Var}Z\le ur/4\), Cauchy on the absolute value gives \(\mathbb E(Z-b)_+\le h(r/2-b,ur/4)\). The certified subgroup discount in units of \(B\) is therefore at least
\[
 J(r,\eta,u)=2(r+\eta)
    -16h(r/2-1/16+\eta,ur/4)-4h(r/2-1/16,ur/4).
\]

## Paying for the upper tail outside the subgroup

For \(m\ge1\) put \(R_*=mu+r\). We first give a dichotomy on the original product space. Define \(f(v)=v(1+\log(1/(4v)))\) and \(g(v)=vf(v)\), extended at zero by continuity. A correct quarter fixes two physical input signs. Bessel's exponential-moment estimate for the other independent coordinates gives \(\|v_j\|^2/2\le g(w_j)\) for the moment column of its physical label event. Subadditivity of the half-range, the mean-square bound on the correct mixed columns, and compression on a monochrome input yield
\[
 w\le U/4+\eta+\sqrt{\sum_j g(w_j)} .
\]
The latter sum is at most \(R_* f(u)+(3/4-\eta-R_*)/4\). Indeed \(f\) increases up to \(1/4\) on the weight interval, \(g(w)\le w f(u)\) at every unselected weight, and \(g(w)\le g(u)+(w-u)/4\) for a selected light weight. The last bound follows from \(g'(w)=w(1+2\log(1/(4w)))<1/4\) for \(w\le13/640\). For a heavy weight simply use \(f(w)\le1/4\). Thus either \(w\le U/4+3/10\) or
\[
 R_*<R(\eta,u)=\frac{(3/4-\eta)/4-(3/10-\eta)^2}{1/4-f(u)}. \tag{2}
\]

For any \(a>0\), take \(\lambda=a\log(2)/u\). At fixed target signs, high words have all heavy signs correct. Their excess is bounded by \((32s/13)(1-Q/s)_+\), where \(Q\) is the total light mismatch. The hinge is bounded pointwise by \(e^{\lambda(s-Q)-1}/(\lambda s)\). The tilted moment of each selected light is at most \((1+2^{-a})/2\). For the remaining weights use the chord of \(v\mapsto\log((1+e^{-\lambda v})/2)\) between zero and \(u\). The eight possible target triples and independent heavy-sign matches have the same factor in \(\Pr(A)\). Using (2), we obtain
\[
 \frac{\mathbb E[(B-L)_+1_{A^c}]}{\Pr(A)}
 \le P(r,\eta,u,a)=\frac{32u}{13 e a\log 2}\,
 2^{[as+R(\eta,u)\log_2(1+2^{-a})-r]/u}. \tag{3}
\]

We verify by explicit choices of \(D(\eta)\) and \(a\) that \(J\ge P\) on \(D-u\le r\le D\), and that \(J\ge0\) for \(u=s,0\le r\le D\) when no light was selected. These are continuum inequalities. At fixed \(u,\eta,a\), the difference \(J-P\) is concave in \(r\): for \(c=-1/16\) or \(c=\eta-1/16\), the square root of \(r^2/4+(c+u/4)r+c^2\) has nonnegative second derivative since \(c^2-(c+u/4)^2\ge0\). The exponential is convex. Thus only the two endpoints are needed at each \(u,\eta\). The analogous check on \([0,D]\) uses \(J(0,\eta,s)=2\eta\ge0\). The finite certificate with outward bounds includes the limits \(u\downarrow0\) and \(s\downarrow0\); sampling alone does not prove the comparison.

The integer verifier covers 512 closed intervals for the wrong-class mass and subdivides their light-weight intervals into 4,129 boxes. In each box one price works for both residual endpoints. It uses rational upper bounds for the logarithms, integer powers for the fractional powers of two, and integer square roots rounded outward. The box starting at zero uses a nonpositive numerator before dividing by its positive upper endpoint. This treats arbitrarily small positive weights. The subgroup calculation was independently derived and the interval verifier was replayed from its frozen source. [Continuum verifier](sharp_balance_verify.py)

Averaging (1) and (3) under the stated local prices now gives
\[
   w\le 2/5+(U-2/5)/16
    \quad\text{or}\quad w\le 3/10+U/4 .
\]
Here \(U\ge2/5\) follows from the explicit cyclic strategy, and in the first alternative we used \(\Pr(A)\le1\). Either alternative supplies a strict contraction of a putative excess above the conjectured optimum. Other anchor families require their own estimates.
