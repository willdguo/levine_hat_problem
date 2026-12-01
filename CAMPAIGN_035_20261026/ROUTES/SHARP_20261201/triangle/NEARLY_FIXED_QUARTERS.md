# Two nearly fixed quarters

Use the three physical cyclic quarters \(D_a\), with unrestricted monochrome behavior. Fix two distinct representatives \(j_0,j_1\), and suppose \(g\) differs from their prescribed values on \(D_0,D_1\) on total **unconditional** input mass \(\delta\le1/640\). The erroneous choices on those quarters may be arbitrary. On \(D_2\), assume that \(g\) takes values in a class disjoint from \(\{j_0,j_1\}\), with all but at most one of its conditional label masses at most \(13/160\). The unrestricted opponent's correlation is at most \(\max\{2/5,3/8+U/16\}=3/8+U/16\), using \(U\ge2/5\).

Write \(g'\) for the selector made exactly fixed on the first two quarters, unchanged elsewhere. For any two selectors disagreeing on mass \(\delta\), their mean half-ranges satisfy \(w(g)\le w(g')+\delta\). For fixed \(Y=y\), every error contributes at most \(|y_{g(X)}-y_{g'(X)}|\) to any directed score difference in half-range units. On averaging over \(y\) this absolute difference has mean one at each erroneous \(X\), since the two physical labels are distinct and their signs independent. The comparison remains valid on every legitimate product quotient after identifying label bins, with errors measured on that quotient.

Let \(p\) be the exceptional third-quarter mass, or zero if all its masses are small.

* If \(0\le p\le17/32\), the proof of `TWO_FIXED_QUARTERS.md` gives \(w(g')\le(11+2\sqrt{(1+p)/2})/32\). Indeed its column bound gives \(\mathbb E\rho^2\le p+(1-p)/2\) for every \(p\). At \(17/32\) the upper is \(51/128=2/5-1/640\). Canonicalizing therefore costs at most the available slack.
* If \(17/32\le p\le3/4\), put \(q=1-p\), so \(1/4\le q\le15/32\). The first case of `QUARTER_REPAIR.md` has an extra margin here. Conditional on the third-bin ratios, let \(t\in[0,q]\) be the mismatched fraction on \(D_2\), and \(b_+,b_-\) the positive and negative outside-moment extrema of that mismatch set. Its calculation bounds the mixed response gain by
\[
 \frac18\{(t+b_+-1/2)_++(t+b_--1/2)_+\}.
\]
In addition to \(b_++b_-\le1/2\), both \(b_\pm\le t\) because they are moments of an event of mass \(t\). The braces are at most \((2t-1/2)_+\): with one active term use \(b_\pm\le t\); with two use \(b_++b_-\le1/2\). Also \(\mathbb Et=q/2\). The convex chord on \([0,q]\) bounds the expected gain by \((2q-1/2)_+/16\). The unilateral loss is at least \(q/16\), so
\[
 w(g')\le 3/8+U/16-\tfrac1{16}\min(q,1/2-q)
         \le 3/8+U/16-1/512 .
\]
This pays \(\delta\le1/640\).
* If \(3/4\le p\le1\), the selector \(g\) itself has physical mixed mismatch from the reciprocal representatives at most \(\delta+(1-p)/4\le41/640<5/64\). The one-sided repair applies directly.

The same proof gives the following anchor statement. Suppose the common directed quarters always choose their prescribed disjoint bins, upper words \(B>16/5\) have wrong-lift mass strictly less than \(13/640\), and the unconditional within-quarter mass of labels of weights at most \(13/640\) in two of the three quarters totals at most \(1/640\). Condition on agreement of the signs of all labels of weight greater than \(13/640\) within each bin. This is an anchor-invariant subgroup containing all upper words. Both nearly fixed bins have at least one heavy label. On its quotient the first two bins admit representatives with combined mismatch at most \(1/640\), and the third bin's heavy labels merge to at most one atom of conditional mass exceeding \(13/160\). This includes the case of an empty heavy set in the third bin. The preceding theorem applies on the quotient, giving
\[
 \mathbb E B\le16/5+(U-2/5)_+/2 .
\]
The small-atom bound is used only in the first case. The middle case also uses the disjointness of the third bin from the two fixed representatives. The last case needs only three distinct representatives and the stated total physical mismatch.

One can also allow wrong old restrictions. Suppose the total mass \(\eta\) of all wrong-class mixed inputs, **plus** the combined good light mass of the two designated quarters, is at most \(1/640\). Use the same subgroup defined by the heavy good labels; the price still forces them all to match their class targets on every upper word. On the quotient make the first two quarters fully fixed. Correct any wrong-class choice in the third quarter to its merged heavy representative if present, or to one chosen third-bin good label if none is heavy. Every class has a good label since \(\eta<1/4\). The resulting \(g'\) differs from \(g\) on total mass at most \(1/640\) and all but at most one of its third-quarter atoms have conditional mass at most \(13/160\). The first two cases above compare \(w(g')\) to \(w(g)\) using just this total discrepancy. The last case bounds the actual total physical mismatch by that discrepancy plus \((1-p)/4\). Thus the anchor bound holds with this error budget as well.
