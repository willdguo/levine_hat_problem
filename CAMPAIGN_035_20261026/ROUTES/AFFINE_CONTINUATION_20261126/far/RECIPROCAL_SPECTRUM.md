# The Fourier spectrum on a containing exterior

Status on 2026-11-26. Analytic candidate, self-checked. The two archive inputs are the orbit decomposition in Lemma `r35-orbit-spectrum` and Theorem `r32-sharp-weight-two`, from the 2026-11-19 checkpoint at commit `51b697fce5d26401c8dc0ab347434a75cc94a484`. The proof below gives the spectral estimate directly. The use of the physical theorem is confined to the corollary.

Fix a maximum anchor \((a,e)\) of coefficient \(M\ge89/100\) in a finite noncolliding game. Let \(C\) be a containing exterior of the high pairs, of relative high density \(p>1/2\) and normal \(n\). The normal annihilates \(a\). Write \(E\subset C\) for the high pairs, \(B=\mathbb E_C1_EQ\) for their raw integral, \(d=1-M/2\), and \(S\) for the overall signed mean. On \(C\) one can integrate on the quotient by the anchor or on its full lift, as each high contributes its pair mean. Suppose \(S\ge251/400\).

Let \(G\) be the set of \(y\) where \(a\cdot r(y)=e\cdot y\). Its mass is \((1+M)/2\). When pairing \(y\) with \(y+e\), denote by \(\rho\) the probability of two rejections. The two-agreement probability is \(b=M+\rho\), and \(0\le\rho\le(1-M)/2\). Write \(w_v\) for the two-agreement mass at row difference \(v=r(y)+r(y+e)\), and \(\theta=w_n\).

**Claim.** Either \(\theta>1/2\), or
\[
 \theta\ge 8S-13/2+2M .
\]

For each high pair the assigned edges at its two lifts differ by \(e\). On averaging the lifts, rows outside \(G\) cancel. On a two-agreement orbit the remaining two terms cancel if \(x\cdot v=0\), since the assigned edge intersects \(e\) in one hat. Mixed orbits contribute at most one half. Thus for each high,
\[
 2Q_x\le 1-\rho-F(x),\qquad F(x)=\sum_v w_v(-1)^{v\cdot x}.
\]
Every \(v\) here annihilates \(a\). On the affine space \(C\), combine opposite copies of Walsh characters. The constant coefficient of \(F\) is \(w_0-\theta\), its total absolute coefficient sum is at most \(b\), and its nonconstant absolute coefficient sum is at most \(b-\theta-w_0\). In particular, for some Walsh polynomial \(P\) with zero constant term,
\[
 -F\le\theta+P,\qquad \|\widehat P\|_1\le b-\theta.
\]
For each nonconstant coefficient of \(F\) of magnitude \(c\), its signed term equals \(+c\) on half the exterior. This half contains a high point because \(p>1/2\). At that point \(2c-b\le F<1-\rho-2d=M-1-\rho\), so \(c<A:=M-1/2\).

We first check that \(b-\theta\le2A\). The proof of the preliminary bound
\[
 2B\le p+\max\{\theta,M/4+\theta/2\}
\]
is short. If the constant coefficient dominates \(b/2\) in magnitude, then \(F\) has a fixed sign, negative since there are highs, and \(\mathbb E_C(-F)_+\le\theta\). Otherwise every coefficient is at most \(b/2\) in magnitude. The coefficient ball with individual caps \(b/2\) and total cap \(b\) has vertices supported on at most two terms of magnitude \(b/2\). Distinct Walsh characters of equal magnitude have absolute sum of mean \(b/2\), also when one is constant. Convexity gives \(\mathbb E_C |F|\le b/2\), and \(\mathbb E_C(-F)_+\le b/4+\theta/2\). Integrating the high-point bound proves the preliminary estimate, using \(\rho p\ge\rho/4\). The kernel and exterior lows satisfy the pair cap \(d\), so \(2S\le (2-p)d+B\). Consequently with \(L=4S-4+2M+p(1-M)\) we have
\[
 \theta\ge\min(L,2L-M/2),\qquad L\ge 4S-7/2+3M/2.
\]
Both resulting affine lower bounds increase in \(S,M\). Their minimum at \(S=251/400,M=89/100\) is \(49/200\). Since \(b-2A=1-M+\rho\le3(1-M)/2\le33/200\), indeed \(b-\theta\le2A\).

If \(b-\theta<A\), then \(\theta>b-A=1/2+\rho\). Otherwise put \(R=b-\theta-A\in[0,A]\). The supremum of \(\mathbb E_C1_E P\) over sets of mass \(p\) is convex as a function of the coefficients of \(P\). With total cap \(A+R\) and individual cap \(A\), a vertex has at most two nonzero magnitudes, a single \(A\), or \(A,R\), besides the zero vertex. Two distinct nonconstant Walsh characters on the affine space are independent fair signs. A single term is dominated by adding a second independent mean-zero signed term in the top-\(p\) integral, by convexity and sign symmetry. If necessary a dummy independent bit may be appended while retaining the original set's measure. Thus it suffices to integrate the largest \(p\) fraction of the four equiprobable values of \(\theta+A\chi_1+R\chi_2\). Its largest two values sum to \(2(\theta+A)\), and its third is \(\theta-A+R=b-2A\). The remaining values are all at most the third. This holds also for \(p=1\) and for equal or zero magnitudes. We obtain
\[
 2B\le p(1-\rho)+(\theta+A)/2+(p-1/2)(b-2A).
\]
Insert \(2B\ge4S-2(2-p)d\), \(A=M-1/2\), and \(b=M+\rho\). Rearrangement gives \(\theta\ge8S-13/2+2M+\rho\), which proves the claim and retains an optional extra term.

**Reciprocal physical consequence.** Suppose \(n\) is a physical pair, and the reverse test with direction \(e\) and physical edge \(n\) has strength \(m\ge89/100\). This test need not be an actual maximum. Then \(S\le4523/7200\), equivalently \(P\le40523/115200\).

It suffices to consider \(S\ge251/400>5/8\). On the full lifted \(C\), the relative mass of inputs where the actual assigned edge fails to cross \(e\) is at most \(1-m\), since each such input rejects the reverse test and \(C\) has global mass one half. For each such \(x\), the column character is unchanged by \(y\mapsto y+e\). On every two-agreement orbit of mass \(\theta\) the row character reverses, since \(x\cdot n=1\). Therefore \(q_x\le1-\theta\). On all other inputs in \(C\), Theorem `r32-sharp-weight-two` bounds the integral of the positive raw score by \(5/8\), since \(n,e\) are physical pairs and the strategies are noncolliding. The signed kernel mean is at most \(d\). Hence
\[
 2S\le d+5/8+(1-m)(1-\theta).
\]
For \(\theta>1/2\) the right side is at most \(247/200<2(251/400)\), which contradicts the standing assumption. Otherwise the spectral claim yields
\[
 2S\le 1-M/2+5/8+(1-m)(15/2-8S-2M).
\]
The last factor is nonnegative because it bounds \(1-\theta\). Replacing each of \(m,M\) by \(89/100\) increases the right side. Solving the resulting linear inequality gives the stated rational bound. The same calculation at \(m,M\ge223/250\) gives \(S<251/400\) under the standing assumption, and thus \(S\le251/400\) unconditionally in that subcase. A sparse high set is already covered at \(313/500\) by the archived sparse bound. The necessary existence of a strong reverse test on this particular pair is open.

**If the reverse test also maximizes.** Let \(\Theta=\Pr_y[r(y)+r(y+e)=n]\), allowing arbitrary forward-agreement states. The cancellation bound at a reverse rejection actually gives \(q_x\le1-\Theta\). Suppose \((e,n)\) is a reverse maximum anchor and its own highs lie in a containing exterior of relative density \(p'>1/2\). Every reverse high is a matched pair of lifts, so its two physical rows differ by \(n\), the reverse anchor edge. The unconditional density of these pairs is \(p'/2\). Therefore \(\Theta\ge\max(\theta,p'/2)\), with no identification of the reverse exterior's normal. It follows that \(S\le251/400\) if \(M,m\ge89/100\) and \(p'\ge7/11\), since under the contrary assumption
\[
 2S\le 1-89/200+5/8+(11/100)(1-7/22)=251/200.
\]
If, in addition, the forward direction is \(a=n\) and the reverse containing normal is \(e\), the same argument with the players exchanged also applies when \(p\ge7/11\). For densities below \(7/11\) on both sides this counting refinement alone does not reach \(251/400\).

**A rank-two prescription on half the exterior.** Retain the reciprocal physical assumptions \(M,m\ge89/100\), let \(p\le7/11\), and suppose \(S>251/400\). There is a codimension-two affine subspace of the full \(x\)-cube, invariant under adding \(a\), on which the actual column edge agrees with an affine map of rank at most two on a fraction exceeding \(5173/6600\). Every edge in the image of that map crosses \(e\), and those edges use at most two different third hats.

Indeed the rejection bound gives \(\theta<7/22\). The spectral lower bound gives \(\theta>5.02-6.5+2M+\rho\); hence \(M<989/1100\), and \(b-\theta<1.48-M\le59/100\). Also \(b-\theta>89/100-7/22>1/3\). If every nonconstant coefficient had magnitude at most \(A_0=1/3\), the preceding top-\(p\) argument would apply with \(A_0\) in place of \(A\), since \(b-\theta<2A_0\). It gives
\[
 \theta\ge 8S-8+5M+2p-4pM+(4p-3)A_0+\rho.
\]
The right side increases in \(M\) and decreases in \(p\) on this domain. At \(S=251/400,M=89/100,p=7/11,\rho=0\), it is \(43/132>7/22\). Some nonconstant term of \(F\) therefore has magnitude \(c>1/3\). On the half of \(C\) where this signed term is positive, \(F\ge2c-b\) and highs have \(Q\le(1+M)/2-c\). Lows have \(Q\le d\). Thus the mean signed score on this half is at most \(4067/6600\), using \(M<989/1100\) for highs and \(M\ge89/100\) for lows. On the complementary half \(D\) its mean is strictly greater than
\[
 4(251/400)-2(1-89/200)-4067/6600=5173/6600.
\]
Both halves are \(a\)-invariant because \(F\) is on the pair quotient. The same lower bound holds for the raw mean over the full lift of \(D\).

Identify that lift with an affine binary coordinate space. For each \(y\), the word \(F_y(x)=(-1)^{y\cdot\gamma(x)}\) is approximated by the affine character \((-1)^{r(y)\cdot x}\). The average over \(y\) of the nearest affine-character error is at most half of one minus the raw mean on \(D\), strictly below \(1/8\). Lemma `affine-rounding` from `absolute-chart.tex` applies to the multiplicative family \(F_y\) and gives unique nearest affine characters \(C_y\), multiplicative in \(y\). Their coordinate evaluations are therefore \(C_y(x)=(-1)^{y\cdot L(x)}\) for an affine vector map \(L\) on \(D\). Walsh orthogonality gives \(\Pr_D[\gamma\ne L]/2=\mathbb E_y d(F_y,C_y)\), so \(\Pr_D[\gamma=L]>5173/6600\). In particular, the uniform affine image of \(L\) is physical with density above \(3/4\). The affine weight-two count in `absolute-chart.tex` bounds that density by \(\binom{h+1}{2}/2^h\le3/4\) in dimension \(h\ge3\). Hence \(h\le2\) and every image vector has weight two.

The relative high density in \(D\) is greater than \(1/2\): otherwise its mean raw pair score would be at most \((d+M)/2=1/2+M/4\le3/4\). The fraction of high lifts is also greater than \(1/2\). The union of the two error sets for \(x,x+a\) has measure below \(1/2\) since each has measure below \(1/4\). Thus some high pair agrees with \(L\) at both lifts. As this high pair is matched, \(L(x+a)=L(x)+e\) there, and by affinity this holds everywhere on \(D\). Every edge in the image has both itself and its sum with \(e\) physical, so it intersects \(e\) in exactly one hat. The image has at most four elements and is partitioned into pairs differing by \(e\), giving the stated limit on third hats. The argument does not yet extend prescribed labels from \(D\) to the full exterior.
