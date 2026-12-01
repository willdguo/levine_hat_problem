# The count law weighted by the kernel deficit

The pinned November 19 verifier already uses the global kernel-weighted first- and third-moment identities, first-moment interval bounds, the secant, and five tangent inequalities in `experiments/r25_dense_deficit_verify.py`, function `lp`, lines 68–80. The square generating function below supplies a proof of those existing rows. The additions implemented here are coefficientwise Bernstein bounds over the same density parameter, a finer nine-knot tangent grid, the complementary direction weights, and conditional first-moment rows inside each fixed inner group. Any numerical improvement must be attributed to the added constraints or to certificate optimization, rather than to the global law itself.

In the dense finite chart let \(H\) be the kernel, \(C\) its nonzero coset, and \(p=\Pr_C(E)\). Sample \(v,w\) independently and uniformly from \(H\), and \(b\) independently and uniformly from \(C\). Let \(k\) count the high images among \(b,b+v,b+w,b+v+w\), including multiplicity. Write \(D_h=d-s_h\ge0\) on \(H\), \(R=D_v+D_w+D_{v+w}\), and \(R_j=\mathbb E[R1_{k=j}]\). These are the five global kernel-deficit variables of the native eastern LP. Define
\[
 a_h=\Pr_{b\in C}(b,b+h\in E),\qquad
 P_h(z)=1-2p+a_h+2(p-a_h)z+a_hz^2 .
\]

**Proposition.** For all real \(z\),
\[
             \sum_{j=0}^4 R_j z^j=3\mathbb E_{h\in H}D_h P_h(z)^2 .     \tag{1}
\]
For fixed \(h=v\), the two independently uniform exterior base points \(b\) and \(b+w\) each generate an \(h\)-pair. Their separate high counts have generating polynomial \(P_h\), since both point marginals equal \(p\) and their joint high probability is \(a_h\). Thus \(\mathbb E[z^k\mid v=h]=P_h^2\). Interchanging \(v,w\) gives the same result for \(w=h\). For \(v+w=h\) use \(b,b+v\) as the two base points: conditional on \(v+w=h\), the remaining \(v\) is uniform, so these bases again are independent uniform in \(C\). Multiplying each conditional identity by \(D_h\) and adding gives (1), also at \(h=0\), with no division by a possibly zero deficit.

Let \(R_*=\sum_jR_j\), \(T_i=\sum_j\binom ji R_j\). Expanding \(P_h(1+t)=1+2pt+a_ht^2\) gives
\[
\begin{aligned}
 T_1&=4pR_*,\quad
 T_2=4p^2R_*+6\mathbb E D_h a_h,\\
 T_3&=12p\mathbb E D_h a_h,qquad R_4=3\mathbb E D_h a_h^2 .
\end{aligned}
\]
In particular \(T_3-2pT_2+8p^3R_*=0\). Put \(B=(T_2-4p^2R_*)/2\). Since \(2p-1\le a_h\le p\), we also have
\[
 (2p-1)R_*\le B\le pR_*,
\qquad R_4\ge2zB-z^2 R_*\quad(z\in\mathbb R),
\qquad R_4\le(3p-1)B-p(2p-1)R_* .
\]
These are the expectations, with weight \(3D_h\), of the interval bounds, the square \((a_h-z)^2\), and \((a_h-(2p-1))(p-a_h)\). All hold when \(R_*=0\). No high-only fact is used on a low literal. The argument applies to arbitrary subsets \(E\), irrespective of any physical matching theorem. More generally the same proof works for any nonnegative per-direction kernel weight in place of \(D_h\). In particular \(3(d+4)\Pr(k=j)-R_j\) is another such measure because \(s_h\ge-4\).

The full polynomial identity is unconditional: conditioning on the entire inner restriction can correlate the two sampled directions. Only \(T_1=4pR_*\) holds on every event determined by the full inner generators, since \(R\) then is fixed and \(\mathbb E_b k=4p\) at every fixed inner restriction. A numerical use of the higher count identities must keep them in the global rows.

The separate builder `kernel_count_rows.py` supplies rounded-down global and grouped coefficients for these inequalities on a closed density interval. It uses Bernstein coefficients of polynomials of degree at most three on the given interval to lower-bound each coefficient separately. All native variables priced this way are nonnegative. The construction uses no numerical assumptions or historical duals.

Calling `augment_native(system,p,q,m)` with the coefficient lower endpoint additionally tests all rows on the complementary measures \(3(5-m/2)P_j-R_j\). This is valid because \(D_h\le d+4\le5-m/2\) on the whole coefficient interval. It enforces consistency of the ordinary and deficit-weighted count laws even when the latter has very small mass.
