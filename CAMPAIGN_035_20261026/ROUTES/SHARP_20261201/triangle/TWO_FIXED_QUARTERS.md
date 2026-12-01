# Two fixed mixed quarters and an arbitrary third quarter

Use the three disjoint cyclic quarters of the common triangle, indexed by \(a=0,1,2\), with \(D_a=\{X_a=1,X_{a+1}=-1\}\). Indices on the three physical head hats are cyclic. Suppose \(g\) has distinct fixed output hats on \(D_0,D_1\) and on \(D_2\) chooses in a disjoint output class. The choice on \(D_2\) can depend on all input hats. Write \(p_j=\Pr(g=j\mid D_2)\).

**Lemma.** If all but at most one of the \(p_j\) are at most \(13/160\), and the exceptional mass is at most \(1/2\), then
\[
 w\le (11+\sqrt{3})/32<2/5 .
\]
If any \(p_j\ge1/2\), the first case of [quarter repair](QUARTER_REPAIR.md) gives \(w\le3/8+U/16\). In each assertion the monochromatic input branch is arbitrary.

**Four-pattern estimate.** Condition on the output signs of the third class. On \(D_2\) let \(h=Y_{g(X)}\), and take the following expectations under the conditional input product measure:
\[
 t=\mathbb E h,\qquad v=\mathbb E X_1h,\qquad
 P=\max(0,\sup_{k\text{ outside}}\mathbb E X_k h),\quad
 N=\max(0,\sup_{k\text{ outside}}-\mathbb E X_k h).
\]
The free head coordinate is \(X_1\). The four nonnegative numbers \(|t|,|v|,P,N\) have every pair summing to at most one. For two distinct free coordinates this follows by integrating the absolute value of their appropriately signed sum, whose conditional mean is one. With a constant and a free coordinate the same calculation holds. Positive and negative outside extrema, when nonzero, use distinct coordinates. Zero or limiting extrema satisfy the assertion by approximation.

The fixed hats in the first two quarters have independent fair output signs \(x,y\). For each such choice, four times the mixed scores on the three heads form the vector
\[
 H=(x-t,\ y-x+v,\ t-y).
\]
The outside mixed scores in the same units lie between \(-N\) and \(P\). Monochrome scores are common to the three heads. Conditional on monochrome, two distinct outside coordinates, or an outside coordinate and the common head sign, have mean absolute difference one. Thus any monochrome contrast between these coordinates is at most one in the same units, for every output word and continuation. It follows that the conditional expected half-range is at most \(F/32\), where
\[
 F=\sum_{x,y=\pm1}\max\{\max H-\min H,\ \max H+N+1,\ P-\min H+1,\ P+N+1\}.
\]
Set \(\rho=\max(|t|,P,N)\). We have \(F\le11+2\rho\). To check this, fix the signs of \(t,v\) and order the four magnitudes. On that cone \(F-2\rho\) is convex. In decreasing order the magnitudes lie in the simplex \(z_1\ge z_2\ge z_3\ge z_4\ge0,\ z_1+z_2\le1\). Its vertices are zero, the unit first vector, and the vectors with the first two, three, or four entries equal to \(1/2\) and all remaining entries zero. Indeed in the successive differences \(z_i-z_{i+1}\), with \(z_5=0\), this simplex has a single weighted-sum constraint. The finite calculation in [the verifier](two_fixed_quarters.py) substitutes all coordinate orders and both signs directly into the displayed four summands.

**Average over the third class.** For each label, take its vector of moments on \(D_2\) against the constant and all outside coordinates, denoted by \(u_j\). These test functions are orthonormal. Bessel gives \(\|u_j\|^2\le p_j\). Also
\[
 \|u_j\|^2\le p_j^2(1+2\log(1/p_j)) .
\]
For the latter inequality apply Jensen on the label event to the exponential of any unit linear form in the outside signs, whose unconditional moment generating function under \(D_2\) is bounded by \(e^{s^2/2}\). Optimizing in \(s\) bounds the squared norm of the outside moments by \(2p_j^2\log(1/p_j)\). The constant moment contributes \(p_j^2\). Finite projections suffice in both arguments. Zero masses can be omitted.

Independence of the third-class output signs gives \(\mathbb E\rho^2\le\sum_j\|u_j\|^2\). Choose the exceptional label of mass \(p\), writing \(p=0\) if all labels are small. For \(0<u\le13/160\), the increasing function \(u(1+2\log(1/u))\) is less than \(1/2\) at its right endpoint, as checked by the verifier. Therefore \(\mathbb E\rho^2\le p+(1-p)/2\le3/4\). Averaging the four-pattern estimate proves the lemma.

**Sharp triangle branch covered.** Use this on an anchor for which all extensions with \(B>16/5\) have the common cyclic quarters, all three quarters choose the prescribed disjoint physical label classes, and the two local price bounds give wrong lift mass \(q<13/640\) on each such extension. If two quarters contain only labels of unconditional within-quarter weight greater than \(13/640\), every high word belongs to the subgroup where all those heavy signs agree within each of the three classes. This subgroup is invariant under the anchor generators. On it the two quarters have fixed physical representatives. In the third quarter identification creates at most one mass above \(13/160\), since the unconditional weights are four times smaller than the conditional masses. Subgroups with no selected third-class label simply leave that class unchanged. If the resulting largest mass is at most \(1/2\) the lemma gives conditional \(w<2/5\). Otherwise quarter repair gives conditional \(w\le3/8+U/16\). On the subgroup complement \(B\le16/5\) pointwise. This proves \(\mathbb E B\le16/5+(U-2/5)_+/2\) for such an anchor. The additional mass and within-class hypotheses are genuine restrictions at the sharp cutoff.
