# Paying for a positive share of the input means

26 November 2026. Candidate theorem. Write \(P_X,P_Y\) for the within-triple centering projections on any fixed disjoint triple partitions, \(C_X=I-P_X\), \(C_Y=I-P_Y\), and \(F=\mathbb E[e_{f(Y)}Y^{\mathsf T}]\) for an arbitrary actual selector. There is a dimension-independent \(\gamma>0\) such that
\[
 \boxed{\ \|(P_X+\tfrac12 C_X)F(P_Y+\gamma C_Y)\|_{\rm F}^2\le \tfrac25.\ } \tag{1}
\]
In particular the coefficients on the four squared norms in order \(PP,CP,PC,CC\) are \(1,1/4,\gamma^2,\gamma^2/4\). This gives no numerical improvement to the unrestricted game. The small constant proved here is not claimed optimal.

The premises are the sharp marked scalar proof and its finite-box margin in [scalar equality and stability](../scalar/EQUALITY_AND_STABILITY.md), and the output merger in [Projection audit](PROJECTION_AUDIT.md). Write \(K=\sqrt{32/45}\). The input perturbation is not applied separately to the scalar inequality; such a scalar strengthening is false.

### 1. Quadratic scalar rigidity

For a unit-variance zero-sum-triple Rademacher sum with coefficient vector \(w\), let \(d(w)\) be \(K\) minus its marked objective from the scalar induction. There exists \(c>0\) such that one may choose a unit geometric scalar template \(g\) satisfying
\[
 \|w-g\|^2\le d(w)/c \le (K-\mathbb E|w\cdot Y|)/c . \tag{2}
\]
For finite \(w\) pad arbitrarily many unused input triples. The templates have triples \(q_k(1,1,-2)/\sqrt{32/5}\), \(q_k=4^{-k}\), with independent block signs and within-block permutations, and zero elsewhere.

To prove (2), the directly covered diffuse/middle ranges have uniform positive marked deficit by their strict numerical bounds. The nonsharp residual boxes in the large-coefficient certificate also have a uniform positive margin. In its notation the residual standard deviation as a proportion of the total is \(r=s/N\). For \(r\) bounded below, replacing the rational upper rounding \(k_{\rm up}>K\) in the verified numerator by the true value gains at least \(r(k_{\rm up}-K)/4\) after normalization. For \(r\) close to zero, the head alone has unnormalized absolute mean one and a vanishing mark at the full threshold, since \(hN>2\). The marked objective is \(1+\lambda\) Lipschitz, so its normalized value is at most \(\sqrt{2/3}+(1+\lambda)r<K\) for sufficiently small fixed \(r\). These two alternatives give a fixed margin \(\delta_0>0\) on all nonsharp cases, including zero tail. Thus there one may choose any template at squared distance at most four.

In a sharp box choose the normalized head \(w_h=(a,1-a,-1)/N\), relabeling and changing the block sign as needed. Let \(r_0=1/4\), \(g_h=\sqrt{1-r_0^2}(1,1,-2)/\sqrt6\). For positive residual define \(w'\) to be its unit normalization. The established sharp-branch calculation retains the tail's marked deficit:
\[
 d(w)\ge K-1/N-Kr/4+(r/4)d(w').
\]
Direct substitution gives \(K\langle w_h,g_h\rangle=1/N\) and therefore
\[
 K-1/N-Kr/4=\tfrac K2\big(\|w_h-g_h\|^2+(r-r_0)^2\big).
\]
The squared distance to the template formed from this head and a unit tail template \(g'\) is exactly
\[
 \|w_h-g_h\|^2+(r-r_0)^2+rr_0\|w'-g'\|^2.
\]
The coefficient \(rr_0=r/4\) is the same in both recursions. Induction on the finite number of nonzero blocks gives (2) with \(c=\min(K/2,\delta_0/4)\). Finite test arrays suffice for (1).

### 2. A scalar gradient bound at a fixed template

Write \(a_s=\mathbb E[Ys(Y)]\) for a measurable sign function, viewed as an \(\ell^2\) vector by Bessel. For a unit geometric scalar template \(g\), put \(s_g=\operatorname{sign}(g\cdot Y)\) and \(a_g=a_{s_g}\). Almost surely the first mixed template triple is at a finite level \(j\). Its own contribution has absolute magnitude at least \(2q_j/\sqrt{32/5}\), and the entire following tail has magnitude at most \((4/3)q_j/\sqrt{32/5}\). Hence
\[
 |g\cdot Y|\ge b_0q_j,\qquad b_0=\frac2{3\sqrt{32/5}}.
\]
For any \(s\) the deficit \(K-\langle a_s,g\rangle\) is consequently at least \(2b_0\sum_jq_j^2\theta_j\), where \(\theta_j\) is the probability, conditional on reaching level \(j\), of being mixed there and disagreeing with \(s_g\).

Under the reach-only law the \(j\) earlier triples collapse to independent fair common signs and all other coordinates are still independent. On a mismatch event of conditional mass \(\theta\), the signed difference has magnitude two. Its first-moment row in these independent coordinates has norm at most \(2\theta\sqrt{2\log(2/\theta)}\le4\theta^{3/4}\) by conditional exponential moments of a unit Rademacher form. At zero mass the bound is zero. Restoring the three copies of each collapsed coordinate multiplies row norm by at most \(\sqrt3\). Thus with \(t^2=\sum_j q_j^2\theta_j\) the total row distance is bounded by \(4\sqrt3\sum_jq_j\theta_j^{3/4}\le4\sqrt3(10/3)t\). For the last inequality, on \(q_j\ge t\) use \(q_j\theta_j^{3/4}\le t^{3/2}q_j^{-1/2}\), whose sum is at most \(2t\); on \(q_j<t\) sum the geometric tail to obtain \(4t/3\). This also covers \(t=0\). In particular
\[
 \|a_s-a_g\|^2\le \Lambda(K-\langle a_s,g\rangle),\qquad
 \Lambda=48(10/3)^2/(2b_0). \tag{3}
\]
If \(s\) maximizes \(\langle a_s,w\rangle\) at any test vector \(w\) (choose the sign of \(w\cdot Y\), with arbitrary zero convention), then \(\langle a_s-a_g,w\rangle\ge0\). Combining with (3) yields
\[
 \|a_s-a_g\|\le\Lambda\|w-g\|. \tag{4}
\]

On an input block where \(g\) has triple \(q_j\sigma(1,1,-2)/\sqrt{32/5}\), its raw gradient on that triple is \(q_j\sigma(1/4,1/4,-3/4)\), with the same coordinate permutation as the template. On the six mixed states this follows by checking the sign of the nonzero head value. When the current head is monochromatic the remaining tail has independent symmetric sign, and earlier stopping contributes zero on this block. Thus its input-mean gradient is \(-q_j\sigma\mathbf1/12\), independent of which of the three positions carries the large scalar coefficient.

### 3. Aligning the three difference templates

Let \(v_1+v_2+v_3=0\) be centered-input coefficient arrays, normalized by \(\sum_l\|v_l\|^2=3\). Define \(D=3K-\sum_l\mathbb E|v_l\cdot Y|\ge0\). We can find three templates \(\bar g_l\) on common input levels such that

* at every level the three triples have common sign and their three large coordinates occupy distinct positions, so \(\bar g_1+\bar g_2+\bar g_3=0\);
* \(\sum_l\|v_l-\bar g_l\|^2\le B_0D\) for an absolute finite \(B_0\).

Indeed \(\sum_l(\|v_l\|-1)^2\le2D/K\). If \(D\le K/8\), every norm is at least \(1/2\). Apply (2) to each normalized row and use \(\max_l\|v_l\|\le\sqrt3\). The selected unit templates \(g_l\) satisfy
\[
 V:=\sum_l\|v_l-g_l\|^2\le(2\sqrt3/c+4/K)D.
\]
In particular \(r=g_1+g_2+g_3\) has \(\|r\|^2\le3V\).

At a level \(k\) all three triples have Euclidean length \(a_k=\sqrt{15/16}\,4^{-k}\); directions are the vertices of a regular hexagon. If the three occurrences are assigned to several input blocks, there is a block containing exactly one occurrence of that level. Its total residual has length at least \(a_k/2\). To verify this, if the other two blocks' contributions at this input have smaller scale, their total length is at most \(a_k/2\). One larger and one smaller scale, or two different larger scales, cannot cancel to within \(a_k/2\) of the distinguished vector since the scale ratio is at least four. Two equal larger contributions either cancel exactly or sum to a vector at least as long as one of them, by the hexagon geometry. Zero contributions obey the same estimates. If instead all three occurrences lie together but fail to sum to zero, their sum has length at least \(a_k\), since the six directions generate a triangular lattice of minimum nonzero length \(a_k\). A zero sum of three equal hexagon vectors requires three directions \(120^\circ\) apart, precisely the common-sign patterns with distinct large coordinates.

Charge each misaligned level to an input block as above. A block contains at most three different levels, so \(\sum_{\rm bad}a_k^2\le12\|r\|^2\). Move all occurrences on these levels to fresh input triples, giving them the required three orientations, and leave all good levels in place. Arbitrarily many unused triples may be appended to the underlying cube: they do not change the original test. The summed squared movement of the three templates is \(6\sum_{\rm bad} a_k^2\le216V\). Hence \(\sum_l\|v_l-\bar g_l\|^2\le434V\). For \(D>K/8\) use any three coherent templates: their summed squared distance is at most \(12\le96D/K\). One may therefore take \(B_0=\max\{434(2\sqrt3/c+4/K),96/K\}\).

### 4. Cancellation of the coarse gradients

For any three input-mean vectors \(h_l=C_Yh_l\) with sum zero, the calculation in Section 2 yields
\[
 \sum_l\langle a_{\bar g_l},h_l\rangle=0.
\]
The input-mean gradients of the coherent templates are the same on every block. Take \(s_l=\operatorname{sign}((v_l+h_l)\cdot Y)\). By the maximizing property and (4),
\[
\begin{aligned}
 \sum_l\big(\mathbb E|(v_l+h_l)\cdot Y|-\mathbb E|v_l\cdot Y|\big)
 &\le \sum_l\langle a_{s_l}-a_{\bar g_l},h_l\rangle\\
 &\le \Lambda\sqrt{B_0D}\,\|h\|+\Lambda\|h\|^2 ,
\end{aligned}
\]
where \(\|h\|^2=\sum_l\|h_l\|^2\). Completing the square in \(\sqrt D\) gives
\[
 \sum_l\mathbb E|(v_l+h_l)\cdot Y|\le3K+B_1\|h\|^2,\qquad
 B_1=\Lambda+\Lambda^2 B_0/4. \tag{5}
\]

For a general centered three-row output test of Frobenius norm one, its three unweighted cyclic row differences are \(v_l+b_l\) with \(v_l=P_Yv_l,\ b_l=C_Yb_l\), and both three families sum to zero. Their summed squared norms are \(3s^2\) and \(3(1-s^2)\), respectively. If \(s\ge1/2\), apply (5) to \(v_l/s\) and \(h_l=\gamma b_l/s\), then multiply by \(s\). The result is at most \(3Ks+3B_1\gamma^2(1-s^2)/s\le3K\) whenever \(\gamma^2\le K/(3B_1)\), since \(s/(1+s)\ge1/3\). If \(s\le1/2\), the scalar fine estimate and Cauchy–Schwarz bound the sum by \(3Ks+3\gamma\sqrt{1-s^2}\le3K\) for \(\gamma\le K/2\), including \(s=0\). Therefore
\[
 \gamma=\min\bigl\{K/2,\sqrt{K/(3B_1)}\bigr\}>0
\]
suffices. Half of the last sum is the expected three-coordinate range under the weighted input projection.

Finally apply the output-mean merger of [Projection audit](PROJECTION_AUDIT.md) to any finite test \(Q\), pointwise at \((P_Y+\gamma C_Y)Y\). Its random three-row test always sums to zero across rows, and its expected squared Frobenius norm is unchanged. Homogeneity and (5)'s consequence therefore bound the merged expected range by \(3K\|Q\|_{\rm F}/2\). The antipodal range argument and Hilbert–Schmidt duality now prove (1); finite whole-triple truncations suffice for countably many hats. The cancellation in Section 4 requires all three signed differences. A single sharp scalar row generally has a nonzero coarse gradient.

**Explicit rational coefficient.** One may take \(\gamma=10^{-13}\), with squared input-mean price \(10^{-26}\). For clarity, here are conservative arithmetic choices in (2). The exact diffuse receipt is below \(21/25\). In the middle calculation \(K-21081851/25000000\) is greater than \((K^2-(21081851/25000000)^2)/2>2\cdot10^{-9}\). On residual large-head boxes with \(r\le1/160\), the normalized marked objective is at most \(\sqrt{2/3}+(8/5)/160<827/1000\). On all other residual boxes the dyadic upper value used by the verifier is \(k_{\rm up}=231797403841/274877906944\) and
\[
 k_{\rm up}-K>
 \frac{k_{\rm up}^2-K^2}{2}
 =\frac{4985520485293}{6800207735332289107722240}>640\cdot10^{-15}.
\]
The normalized gain \(r(k_{\rm up}-K)/4\) is thus at least \(10^{-15}\) for \(r\ge1/160\). One may use \(\delta_0=10^{-15}\), \(c=10^{-15}/4\). Since \(b_0>1/4\), this gives \(\Lambda<1100,\ B_0<8\cdot10^{18},\ B_1<3\cdot10^{24}\). In particular \(3B_1(10^{-13})^2<9/100<K\), as required. These numerical choices quantify the inequality for all arrays rather than restricting its hypotheses.
