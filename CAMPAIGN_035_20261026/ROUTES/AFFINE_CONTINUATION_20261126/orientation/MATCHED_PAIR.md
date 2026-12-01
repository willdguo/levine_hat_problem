# A signed bound from the two endpoint colors of an anchor

**Status.** Direct derivation for the finite game after removing antipodal ties. This is a conditional estimate. Its use to prove the unrestricted sharp bound is open.

Use the November 19 physical chart. Put \(G=\{y:(-1)^{a\cdot r(y)}=Y_iY_j\}\) for the chosen anchor \((a,e)\), \(e=\{i,j\}\), \(g=\Pr(G)=(1+M)/2\), and \(d=1-M/2\). Define \(H_h=\{Y_i=Y_j,\ r(y)\subseteq\{v:a_v=h\}\}\) for \(h=0,1\). The two sets are disjoint subsets of \(G\). Write \(\alpha_h=\Pr(H_h)\). For a third label \(k\notin\{i,j\}\), put
\[
 c_k=\min_{h=0,1}\Pr(H_h,\ Y_k=-Y_i).
\]
For any pair \(x,x+a\) with matched actual Bob edges \(\{i,k\},\{j,k\}\), its mean signed and raw scores obey
\[
 Q^{\rm s}\le\min\{Q,\ 2g-Q-4c_k\}\le g-2c_k .
\]

**Proof.** In the order in which the first assigned edge is \(\{i,k\}\), the formula for the matched raw score is \(Q=\mathbb E_y1_G(-1)^{x\cdot r(y)}Y_iY_k\). The two lift signs agree on \(G\) and cancel elsewhere. Consequently \(\epsilon=(g-Q)/2\) is the probability of disagreement with the target sign on \(G\). On each \(H_h\cap\{Y_k=-Y_i\}\), disagreement means that the \(X\)-signs on \(r(y)\) coincide. Denote by \(m_h\) the mass in this set for which they differ. Then \(m_h\ge c_k-\epsilon\) for each \(h\).

On the mass counted by \(m_h\), both players' differences \(A,B\) are nonzero at both lifts. The oriented difference \(A\) at \(x+a\) is \((-1)^h\) times the one at \(x\). The ratio between the two oriented \(B\)'s is a fixed sign: at both lifts it is, up to the respective fixed edge orientations, the sign at the common third endpoint. Hence for one choice of \(h\) the products \(AB\) at the two lifts are opposite on the entire corresponding event. This gives \(n_x+n_{x+a}\ge\min(m_0,m_1)\). As \(Q^{\rm s}=Q-4(n_x+n_{x+a})\), substitution gives the first minimum. Averaging its two entries gives the final bound. The proof also works with the initial order of the two edges reversed.

**High-label distribution.** Suppose the highs lie in a containing exterior \(C\), with relative density \(p\). Use \(w_k=\Pr_C(\text{high pair with third }k)\), \(\nu=\sum_k w_k^2\), \(\beta=\min(\alpha_0,\alpha_1)\), and \(L=\sum_{h=0,1}\alpha_h(1/2-\alpha_h)\). All highs are physically matched. Each outside low and every kernel pair has signed mean at most \(d\). Then
\[
 2S\le(2-p)d+pg-2\sum_k w_kc_k
 \le 2-M+p(M-1/2-\beta)+\sqrt{L\nu}.
\]
To see the last bound put \(z_{h,k}=\mathbb E[1_{H_h}Y_iY_k]\); then \(2c_k=\min_h(\alpha_h-z_{h,k})\). Conditional on \(Y_i=Y_j\), the functions \(Y_iY_k\) over the third labels are centered orthonormal. Bessel applied after subtracting the conditional mean of \(1_{H_h}\) gives \(\sum_k z_{h,k}^2\le\alpha_h(1/2-\alpha_h)\). Bound \(\max_h z_{h,k}\le(\sum_h z_{h,k}^2)^{1/2}\) and use Cauchy–Schwarz in \(k\).

**One numerical consequence.** If \(M\ge17/20,\ \beta\ge6/25\), and \(\nu\le1/2500\), this proves \(S\le251/400\) in the containing-exterior case with \(p>1/2\). Suppose otherwise. The checkpoint's paid-high inequality, dropping the nonnegative kernel deficit, gives \(p<87/50-M\). Here \(M-1/2-\beta\ge0\) since \(\beta\le1/4\). Since \(L\le1/8\), the preceding display yields
\[
 2S\le 2-M+(87/50-M)(M-37/50)+1/\sqrt{20000}.
\]
The derivative of the nonconstant terms is \(37/25-2M<0\). At \(M=17/20\) their sum including \(2-M\) is \(12479/10000\). Finally \(1/\sqrt{20000}<71/10000\), as follows by squaring, so \(2S<251/200\), a contradiction.

**Remaining gap.** Neither balanced endpoint colors nor diffuse third-label mass is universal. A singleton side of the cut already permits \(\beta=0\). Changing the cut by any union of connected components of the row-edge graph preserves its physical coefficient. The matched-pair assignments and \(w_k\) can change with that cut, so optimizing the two terms independently would require a separate argument.
