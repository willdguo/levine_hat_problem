# Joint kernel deficit and missing-pair moments

Let \(h\) be uniform on the kernel and \(x\) uniform on the exterior. Put \(a_h=\Pr_x(x,x+h\in E)\) and \(m_h=\Pr_x(x,x+h\in E\text{ and their physical pair is missing})\). The pair predicate depends only on those two points and their kernel difference. Thus \(0\le m_h\le a_h\), even for a repeated image. Put \(D_h=d-s_h\), so \(0\le D_h\le K\) with \(K=5-m/2\) on an ordinary coefficient interval \([m,n]\), or \(K=3-m\) after pointwise orientation normalization.

Write \(F_k\) for the unnormalized expected number of missing unordered high pairs at count \(k\), and \(H\) for the unnormalized expected number of *disjoint* missing-pair pairs. Given \(h\), the two \(h\)-pairs of a random exterior square have independent uniform bases. There are two pairs in each of three difference directions. Consequently
\[
 \sum F_k=6\mathbb Em_h,\qquad F_4=6\mathbb E m_h a_h,\qquad H=3\mathbb E m_h^2.
\]
In particular \(H\) is obtained by pricing each four-high shape by its number of unordered disjoint pairs of nonedges. Every identity refers to the unconditioned sampler with formal multiplicity. Conditional independence of the two bases does not require the realized samples to be distinct.

For any direction weight \(d_h\ge0\), use the following five moments, all normalized with factor six:
\[
 (N,B,C,X,Y)=6\,\mathbb E_h d_h(1,a_h,a_h^2,m_h,m_ha_h).
\]
At \(d_h=D_h\), writing \(R_*=\sum R_k,\ T_j=\sum\binom kjR_k\), these equal
\[
 N=2R_*,\quad B=T_2-4\theta^2R_*,\quad C=2R_4,\quad
 X=30\sum_{k=2}^4 W_k,\quad Y=30W_4 .
\]
Here \(\theta=\Pr_C(E)\). The identities for \(N,B,C\) follow from the kernel-weighted count polynomial, and those for \(X,Y\) by conditioning on the missing pair and the independent opposite pair at difference \(h\). At the complementary weight \(d_h'=K-D_h\) each primed moment is \(K\) times its unit-weight moment minus its unprimed moment. The unit-weight moments are
\[
 (6,\ \textstyle\sum\binom k2P_k,\ 6P_4,\ \sum F_k,\ F_4).
\]
Equivalently replace \(R_k\) by \(3KP_k-R_k\) and \(30W_k\) by \(KF_k-30W_k\).

For any real \(b,c\), define
\[
 L(d;b,c)=2bY+2cX-b^2C-2bcB-c^2N.
\]
The expectation of \(6d_h(m_h-ba_h-c)^2\) is nonnegative, and \(m_h^2\le m_ha_h\). It follows that
\[
 L(D;b,c)\le Y,\qquad L(K-D;b,c)\le Y',\qquad
 L(D;b,c)+L(K-D;b',c')\le 2KH
\]
for arbitrary independent test prices \(b,c,b',c'\). The third inequality uses \(6\mathbb E D m_h^2+6\mathbb E(K-D)m_h^2=2KH\). It couples the weighted tagged deficits and the unweighted four-high graph shapes in one constraint. In particular putting \(b=0\) gives \(2cX-2c^2R_*\le Y\). The underlying checkpoint already treats the unweighted graph second moments and the first directional moments of the tagged kernel deficit. The displayed polarized comparison additionally uses their joint weights.

On \([p,q]\), the term \(8bc\,\theta^2R_*\) in \(L\) is priced from below. If \(bc\ge0\) use \(\theta^2R_*\ge (s/2)T_1-s^2 R_*\) at any rational \(s\), since \(T_1=4\theta R_*\). If \(bc<0\) use \(\theta^2R_*\le(p+q)T_1/4-pqR_*\). The same inequalities hold after replacing \(R\) by its nonnegative complement. The resulting rows may be added to the cross-group matrix, never to a single inner group. All terms use existing columns and the proposed cuts require no new LP variable.

## The endpoint mark uses the saved raw-deficit columns

There is a second direction distribution requiring no kernel deficit \(D_h\). Fix one graph relation (missing or present), let its probability on an ordered \(h\)-pair be \(g_h\le a_h\), and set
\[
 z_h=\mathbb E_b\frac{X_b+X_{b+h}}{2T_0}\,1_{\{\text{relation}\}},
 \qquad T_0=3n/2-1.
\]
Here \(X_b=M-Q_b\) on a high and zero on a low. Thus \(0\le z_h\le g_h\le a_h\). For the missing relation its two available moments are \(X_z=6\mathbb E z_h=30\sum U_k/T_0\) and \(Y_z=6\mathbb E z_ha_h=30U_4/T_0\); conditional on the first marked pair, the opposite pair is high with probability \(a_h\). For the all-high relation the two moments are \(\sum (k-1)X_k/(2T_0)\) and \(3X_4/(2T_0)\), since every high endpoint is used \(k-1\) times in all high pairs. Subtract the missing contributions to obtain the present relation. For the complementary endpoint weight \(g_h-z_h\), the moments are the unweighted shape counts \(6\mathbb Eg_h,6\mathbb E g_h a_h\) minus those of \(z_h\).

For either mark \(z\) define
\[
 L(z;b,c)=2bY_z+2cX_z-6b^2P_4
             -2bc\sum_j\binom j2P_j-6c^2.
\]
This is a lower bound for \(6\mathbb E z_h^2\) by the same square argument. It satisfies
\[
 L(z;b,c)\le Y_z,\quad L(g-z;b',c')\le Y_{g-z},\qquad
 L(z;b,c)+L(g-z;b',c')\le 2H_g.
\]
The last right side is twice the expected number of disjoint pairs of relation edges, since \(6\mathbb E g_h^2=2H_g\). In fact \(z_h^2+(g_h-z_h)^2\le g_h^2\) pointwise. These are global cross-group inequalities using only unweighted shape counts and the saved raw endpoint/tagged endpoint columns. They have no unknown polynomial coefficient in the true density.
