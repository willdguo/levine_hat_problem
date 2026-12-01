# Projecting Fano and maximizing-line comparisons onto the native sampler

26 November 2026. Candidate analytical cut family. The count subscripts below are high counts with formal multiplicities. Deficits and masses are **unnormalized** within their count classes.

Let \(E\subset C\) be the high set in the containing exterior, with relative density \(p>1/2\), and \(H=C+C\). For uniform independent \(u,v\in H\) and \(c\in C\), sample \(u,v,u+v\) in the kernel and \(c,c+u,c+v,c+u+v\) in the exterior. At count \(k\), write \(P_k,R_k,L_k,A_k\) for the probability, total kernel deficit, total exterior low deficit and total exterior high deficit, respectively, each multiplied by the indicator of that count and averaged. Write \(R_*,L_*,A_*\) for their sums over counts.

In the full Fano sampler with three independent uniform generators in \(B=H\cup C\), the maps of all three generators lie in \(H\) with probability \(1/8\). In this case all seven positions lie in \(H\), with each individually uniform and of expected deficit \(R_*/3\). Otherwise their \(H\)-coset bits give a nonzero formal linear functional. Conditional on a fixed such functional, a change of formal basis gives two independent uniform kernel generators and one independent uniform exterior generator. Thus the Fano count, high and low variables in the archived fourteen-coordinate ordering are exactly
\[
 P_k^{(7)}=\tfrac78P_k+\tfrac18 1_{k=0},\qquad
 A_k^{(7)}=\tfrac78A_k,\qquad
 L_k^{(7)}=\tfrac78(R_k+L_k)+\tfrac7{24}1_{k=0}R_*.
\]
This includes collapsed images of any of the sampled generators.

Fix a maximizing two-high line with exterior high endpoints \(b,c\), difference \(h=b+c\), total deficit \(\mathcal A\), and high-endpoint deficit sum \(U\). These scalars differ from the global \(A_k\). For uniform \(z\in H\), its four outside positions are \(z,z+h,b+z,c+z\). Write \(x_j,Y_j,K_j,O_j\) for the count masses and the corresponding high, kernel and exterior low deficits, \(0\le j\le2\). The archived outside-low variable is \(K_j+O_j\). Each of the two kernel positions is uniform in \(H\); likewise both exterior positions are uniform in \(C\). Consequently
\[
 \sum_jY_j=A_*/2,\qquad\sum_jK_j=2R_*/3,\qquad\sum_jO_j=L_*/2.
\]
The high overlap \(\tau=\Pr(b+z,c+z\in E)\) determines all three masses as \((1-2p+\tau,\,2p-2\tau,\,\tau)\). Always \(2p-1\le\tau\le p\) and \(p=\frac14\sum kP_k\).

When \(M\in[m,n]\), all individual signed scores are at least \(-4\), so \(Y_j\le j(4+n)x_j,\ K_j\le2(5-m/2)x_j,\ O_j\le(2-j)(5-m/2)x_j\), with nonnegative lower bounds. Moreover \(Y_2\ge Ux_2\), because any two exterior highs separated by this fixed \(h\) pay total deficit at least \(\mathcal A\) and the kernel deficit at \(h\) is unchanged. In particular \(O_2=Y_0=0\). The same formal-multiplicity convention as the marked-line sampler applies.

Take any verified upper inequality in the fourteen Fano variables and the twelve auxiliary variables above. To eliminate a high coefficient \(b_jY_j\), subtract any fixed price \(\theta\) from \(b_j\) and put \(\theta A_*/2\) into the native inequality. If \(b_j-\theta\ge0\), lower-bound its residual using zero, or \(U_{\rm lo}x_2\) at count two. If \(b_j-\theta<0\), lower-bound it using the upper cap on \(Y_j\). Eliminate \(K_j,O_j\) independently by this same signed procedure with exact totals and their own caps. This only decreases the left side of the upper inequality. After addition of these residual prices the mass contribution is \(\sum b'_j x_j=b'_0+2p(b'_1-b'_0)+\tau(b'_0-2b'_1+b'_2)\). Substitute \(p=\sum kP_k/4\). Either use the appropriate endpoint of \([2p-1,p]\) for the remaining \(\tau\)-coefficient (choosing the smaller contribution), or cancel it by a nonnegative combination with a row of opposite coefficient for the **same** maximizing line. The latter recovers all pairwise Fourier–Motzkin consequences in this last unknown, before rounding.

For example, the fixed-difference bank of the pinned \(\texttt{r29_flat_fixed_difference.py}\) bounds \(tY_j+\gamma K_j+O_j\) below by \(B_jx_j\), with \(2M^2\ge1,\ S>5/8\) and type 17 as in its stated domain. The native comparison uses the kernel price \(2\gamma R_*/3\) exactly. Taking only the count-two term gives \(B_2(2p-1)\le tA_*/2+2\gamma R_*/3\) when \(B_2\ge0\), with no exterior-low deficit on the right. The three count prices \(t_j\) can differ, and positive residual high prices at count two also retain the floor on \(U\). Bounds from distinct \((\mathcal A,U)\) boxes must be verified on each corresponding box before any common unconditional conclusion.

The root's three additional rows for \(k=2,3,4\) are \(\binom k2 \mathcal A_{\rm lo}P_k\le(k-1)A_k+\max(1,k-2)R_k\). Sum the two-high-line deficit comparison over each high pair of the four formal exterior positions. Each high occurs in \(k-1\) pairs; for \(k=2,3,4\) the multiplicities per formal nonzero kernel difference are bounded by \(1,1,2\), respectively. If a formal high pair has coincident actual images, it is the corresponding repeated line \((b,b,0)\) under the source's definition allowing repeated generators. The projected Fano and fixed-line comparisons are global, since their marginal identities use unconditioned uniform directions. Their application on individual inner groups would require additional conditioning proofs.

Unlike the random-sampler projection, these last three high-pair rows are obtained **pointwise** on each native square. They may therefore also be imposed locally in every native group. The following two optional graph rows have the same pointwise justification. For a high point \(b\) write \(A_b=M-s_b\) and \(X_b=M-Q_b\), so \(0\le X_b\le A_b\). A missing physical pair has
\[
 X_b+X_c+D_{b+c}\ge M-\tfrac12
\]
by the pinned pair-graph comparison. If \(W,U\) respectively count the summed kernel deficits and summed raw endpoint deficits already spent on missing pairs, the present pairs have total signed-plus-kernel deficit at most
\[
 (k-1)\sum_{b\ {\rm high}}A_b+\max(1,k-2)\sum_{h\ {\rm inner}}D_h-U-W.
\]
Each present pair costs at least \(a=\mathcal A_{\rm lo}\). Consequently this display is at least \(a\) times the number of present pairs. The local columns for \(U,W\) in the native pair-graph model are scaled by \(1/60,1/30\).

More generally choose nonnegative pair weights \(z_{bc}\) with weight at most one at each exterior endpoint and at most \(\rho\) at each of the three formal difference directions. Summing the pair inequalities yields the pointwise comparison
\[
 \sum_b A_b+\rho\sum_h D_h\ \ge\
 a\sum_{bc\ {\rm present}}z_{bc}
 +\max(a,m-\tfrac12)\sum_{bc\ {\rm missing}}z_{bc}.
\]
One may maximize the right side over any verified family of packings separately for each of the seventeen canonical shapes. Every permutation of the four exterior positions permutes their three perfect-matching difference classes, so the common direction budget is invariant. The archive already uses quarter-integral packing on missing edges in the native square, and uses both edge prices in the separate marked-line chart. Here both prices and the selected \(\mathcal A\) band enter a single native conditional square. The [local implementation](graph_rows.py) enumerates quarter-integral packs and also uses the uniform fractional pack with weight \(\min(1/(k-1),\rho/\max(1,k-2))\) on every pair. It verifies the native shape and unsigned-column normalizations before using their positional encodings.
