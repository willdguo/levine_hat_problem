# Minority-dependent target decisions from their conditional moments

Suppose that each nonzero antipodal choice names an edge inside one of a fixed family of physical triangles on its own stack, with independent uniform four-state symbols in each family. Targets and inner choices may both depend on the full opposite stack. Ties may be assigned any triangle and completed to a nonzero edge there when bounding unsigned activity. In what follows the target and the actually excluded minority index refer to this completed experiment; its activity majorizes the physical correlation.

Condition on one player's observed flags and chosen target index. For each active observed triangle let \(y_j\) be its ternary minority and \(\mu_j\) its conditional law. Assume on each stack, almost surely on the corresponding fibers, that
\[
 \mathrm{TV}(\mu_j,\mathrm{Unif}\{1,2,3\})\le\tau,\qquad
 \operatorname{Var}\!\left(\sum_{j,k} w_{jk}1_{\{y_j=k\}}\right)
         \le \frac{1+\tau}{3}\sum_{j,k} w_{jk}^2
\]
for every finitely supported real array on the active coordinates. All variances in this display are conditional on the flags and the target. In particular, when \(\tau=0\), individual uniformity and pairwise conditional independence suffice; joint independence is unnecessary.

At \(\tau=0\) the physical win probability is at most \(7/20\). For \(0\le\tau\le1/8192\), with \(U=4V_2-1\), the same pair obeys the exact Bellman comparison
\[
                       4P-1\le3/8+U/16.
\]
This is an obstruction at the unrestricted supremum even when the target label can be a deterministic function of a checksum of many minority positions, and therefore need not be close to a deterministic flag-only target.

**Conditional activity.** On such a fiber let \(p_l\) be the distribution of Alice's excluded minority index and set
\[
 C_{j,lk}=\Pr(l,y_j=k)-p_l\mu_j(k).
\]
The stacked \(l\)-th rows over active \(j\)'s are covariances of the indicator of \(l\) with the coordinate indicators. Cauchy–Schwarz tested against \(w\) gives squared row norm at most \((1+\tau)p_l(1-p_l)/3\). Consequently \(\sum_j\|C_j\|_{\rm F}^2\le2(1+\tau)/9\), including countably many coordinates by truncation. Define \(D_i\), the omitted-index law \(q_k\), and the active minority law \(\nu_i\) for Bob in the same manner. Given both flags and both targets, the opposite observed stacks remain conditionally independent. This conditioning is separate on the two stacks.

If both targets \(i,j\) are active, the unsigned chance of winning is
\[
 (1-p\cdot\nu_i)(1-q\cdot\mu_j)
 +\langle C_j,D_i^\top\rangle_{\rm F}
 +\sum_{l,k}\nu_i(l)C_{j,lk}q_k
 +\sum_{k,l}\mu_j(k)D_{i,kl}p_l .
\]
This follows by expanding the chance that both exclusions match, after subtracting the two individual exclusion probabilities. The first product is at most \(4/9+4\tau/3+\tau^2\). For the third term set \(z_l=\sum_k C_{j,lk}q_k\); it sums to zero over \(l\), and each \(z_l=\operatorname{Cov}(1_{\{l\}}, q_{y_j})\) lies in \([-1/4,1/4]\) by Cauchy–Schwarz for two variables in \([0,1]\). Thus \(\sum_l\nu_i(l)z_l\le\tau/2\). The fourth term has the same bound.

Construct an auxiliary flag game in which, given the flags, each player privately samples the target from precisely the above conditional target law. Use controls \(a_j=\|C_j\|_{\rm F}/\sqrt{2(1+\tau)/9}\) on the sampled fiber and zero on inactive flags, and define \(b_i\) likewise. These controls have squared norms at most one. The joint distribution of flags and targets is exactly the original one. Writing \(V=\Pr(S_I=T_J=1)\), \(H=\mathbb E[a_Jb_I]\), and \(W\) for the completed unsigned activity, the preceding paragraph gives
\[
 \tfrac94 W\le V+\tfrac12 H+\Delta,\qquad
 \Delta=\tfrac{23}4\tau+\tfrac94\tau^2.
\]
Here the control inflation costs at most \(\tau/2\) since \(H\le1\), and the other errors are charged with probability at most one. The [flag-target theorem](FLAG_TARGET_THEOREM.md) bounds \(V+H/2\le9/10\). This proves the result for \(\tau=0\).

**Localization despite target dependence.** If \(4P-1\le2/5\), the Bellman bound follows from \(U\ge2/5\). Otherwise \(W>2/5\), so one of the two discrete prediction comparisons in the flag-target proof has deficit \(\epsilon\le\Delta\) from \(9/10\). For \(\tau\le1/8192\) one has \(\Delta<3/3584\). The [positive-gap priority repair](PHYSICAL_NEIGHBORHOOD.md) therefore yields indices \(i,j\) with total mixed target mismatch \(\Pr(S_i=1,J\ne j)+\Pr(T_j=1,I\ne i)\le70\Delta<1/16\). The repair proof allows independently sampled targets conditional on the two flag arrays: equation (4) conditions only on Bob's flags and actions; all of Alice's probabilities are integrated into its column table. The subsequent conditional gain on \(T_j=1\) holds for each alternative target separately. The selected indices are genuine because dummy independent added flags have joint mass \(pa<h\) with the heavy target.

The same mismatch probabilities hold for the original physical targets, since their joint law with the flags was preserved. Reset any physical tied antipodal choices to a fixed label in the corresponding extracted head; these changes preserve both directed differences. Apart from the mismatches just bounded, every original nonzero edge uses two labels in its extracted triangle on the opposite mixed-head event. The [small-escape renewal theorem](../../../renewal/SMALL_ESCAPE_RENEWAL.md) proves the conclusion. No bound is inferred here when the conditional minority moment hypotheses fail.
