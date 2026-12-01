# Simultaneous equal-hat restrictions

This extends the two-pair conditioning argument to arbitrary two fixed finite families of equalities. It gives a necessary condition on near optimizers and an upper bound in a restricted case. The new numerical replay does not depend on it.

Write \(u=\mathbb E AB=4P-1\) and \(U=4V_2-1\). Take two fixed forests of equality constraints on the respective physical hats. Let \(D\) and \(E\) be the events that all corresponding \(X\)-equalities and all \(Y\)-equalities hold, with probabilities \(h\) and \(j\). Assume the two forests have positive rank, so the complements and both events have positive probability. These are independent events, with \(h=2^{-\mathrm{rank}_X}\) and \(j=2^{-\mathrm{rank}_Y}\). Write \(K_X,K_Y\) for the physical edges whose endpoints are identified by the respective forests. Define
\[
p=\Pr(r(Y)\in K_X\mid E^c),\quad p_+=\Pr(r(Y)\in K_X\mid E),
\quad q=\Pr(\gamma(X)\in K_Y\mid D^c),\quad q_+=\Pr(\gamma(X)\in K_Y\mid D).
\]
For noncolliding strategies,
\[
u\le \frac{1-hj}{2}
   -\frac12\max\{h(1-j)p,(1-h)jq\}
   +hj\,U(1-p_+q_+).
\]

**Proof.** For a fixed physical \(X\)-edge its conditional crossing probability on \(D\) is zero if it is in \(K_X\), and otherwise \(1/2\), from independence of the signs of the equivalence classes. Hence on \(D^c\) it is respectively \(1/[2(1-h)]\) and \(1/2\). The same calculation applies to \(Y\) and \(E\).

On \(D^c\times E^c\) the two marginal conditional activities are \(1/2+hp/[2(1-h)]\) and \(1/2+jq/[2(1-j)]\). The smaller of the two bounds conditional \(\mathbb E AB\). On \(D\times E^c\) the first activity has mean \((1-p)/2\); on \(D^c\times E\) the second activity has mean \((1-q)/2\). Multiply each bound by its cell probability. Their sum is \((1-hj)/2-\max(h(1-j)p,(1-h)jq)/2\).

On \(D\times E\), identify the equal physical hats. The two resulting stacks consist of independent fair signs. Each player's two antipodal outputs now coincide on an even event of respective mass \(p_+\) or \(q_+\), because the old actual edges were nonzero. Pass on those events. The conditional oriented payoff vanishes unless both accept. Since the acceptance tests are antipodally even, independent sign reversal shows that the accepted contribution is also the expected product of selected signs with both acceptance indicators. Repeat the construction on independent blocks, with each player stopping at their first acceptance. A single acceptance first gives mean product zero by the fresh fair sign of the player continuing. Both pass with probability \(p_+q_+\). When each acceptance probability is positive, the repeated strategy consequently has correlation equal to the accepted contribution divided by \(1-p_+q_+\). This is at most \(U\). If either player never accepts then the contribution is zero, so the same inequality holds. Multiplying by \(hj\) completes the bound.

For ranks one on both sides, this is the pair-conditioning lemma. If both restrictions identify a physical triple, or both instead identify two disjoint pairs, \(h=j=1/4\), and one obtains
\[
 u\le 15/32-3\max(p,q)/32+U(1-p_+q_+)/16 .
\]
In particular a hypothetical maximizing pair with \(U>2/5\) must satisfy \(15\max(p,q)+4p_+q_+<15\) for every pair of rank-two restrictions. Indeed otherwise substitution of \(u=U\) in the preceding bound gives \(U\le(15/2-3\max(p,q)/2)/(15+p_+q_+)\le2/5\) under the contrary inequality.
