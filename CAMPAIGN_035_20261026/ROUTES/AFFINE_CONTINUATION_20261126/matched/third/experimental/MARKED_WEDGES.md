# Raw-deficit-weighted wedge bound

On the exterior let \(p=\Pr(E)>1/2\), \(T_0=3n/2-1\) for a coefficient interval with upper endpoint \(n\). Use \(w_x=(M-Q_x)/T_0\) on numerical highs and zero elsewhere, so \(0\le w_x\le1_E(x)\). For either the present or the missing physical relation define \(d_x=\Pr_z(x,z\text{ are high and have this relation})\), with the neighbor \(z\) uniform on the exterior. In particular \(d_x=0\) on a low. Two distinct formal neighbors of an exterior root are independent and uniform conditional on the root. Thus on the four sampled positions
\[
\begin{aligned}
  12\mathbb E d_x^2&=\text{expected number of wedges in the relation graph},\\
  12\mathbb E d_x &= 2\,\text{expected number of its edges},\\
  12\mathbb E w_x&=3\sum_k X_k/T_0.
\end{aligned}
\]
A wedge is an unordered pair of edges sharing a specified center. There are twelve possible formal wedges; a noninjective sample still counts each formal wedge. If \(U_k\) is the native tagged raw endpoint deficit column, then
\[
  12\mathbb E(w_xd_x)=
  \begin{cases}
      60\sum_k U_k/T_0,&\text{missing relation},\\
      [\sum_k(k-1) X_k-60\sum_k U_k]/T_0,&\text{present relation}.
  \end{cases}
\]
Each available high appears in \(k-1\) of the high pairs at count \(k\), proving the subtraction. The native raw high column is \(X_k/2\).

For arbitrary rational \(b,c\), the nonnegative expectation of
\(
    w_x(d_x-b)^2+(1_E(x)-w_x)(d_x-c)^2
\)
gives
\[
 \mathbb E d_x^2 \ \ge\ 2(b-c)\mathbb E(w_xd_x)
       +(c^2-b^2)\mathbb E w_x+2c\mathbb E d_x-c^2p.
\]
These are global linear rows in the existing shape masses and the raw endpoint columns. Choosing \(b=c\) recovers the unweighted wedge test in the checkpoint. Independent prices condition on the actual high deficit and its complement. In particular the best two-price right side is \((\mathbb E wd)^2/\mathbb Ew+(\mathbb E d-\mathbb E wd)^2/(p-\mathbb Ew)\) when both denominators are positive. The displayed linear inequalities apply without division even if one mass vanishes.

The endpoint relation also holds on loops: formal high vertices may have identical images, but the relation predicate still depends only on the two actual images and the associated kernel direction. Pair and triple marginals in the square have the independent sampling law. No conditional-on-inner version is asserted.

For an exact calibration of the extra condition, take the full exterior as the high set and use a balanced nonconstant affine bit on it. Join unlike bits. A sampled square is monochromatic with probability \(1/4\) and induces a four-cycle with probability \(3/4\); the three independent affine evaluations determine the fourth. Its unweighted edge and wedge counts give \(\mathbb Ed=1/2\) and \(\mathbb Ed^2=1/4\), precisely saturating the ordinary wedge bound. If an abstract graph-count relaxation puts all four high marks equal to one on a four-cycle and zero on a monochromatic square, its recorded \(\mathbb Ew\) and \(\mathbb E(wd)\) would instead be \(3/4\) and \(1/2\). With \(b=2/3,c=0\), the new comparison demands \(1/4\ge1/3\). This local-mark assignment depends on the rest of the sampled square and cannot be a genuine exterior mark. It illustrates the lost compatibility; it is not presented as a feasible strategy or as a witness satisfying every other native constraint.
