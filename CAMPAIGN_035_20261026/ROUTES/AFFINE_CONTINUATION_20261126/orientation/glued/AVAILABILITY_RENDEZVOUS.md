# A biased availability game with an agreement reward

**Theorem.** Put \(p=3/4,\ q=1/4,\ \lambda=1/2\). Two players observe independent arrays \(T=(T_j)\), \(S=(S_i)\) of Bernoulli-\(p\) flags on countably infinite label sets. Alice names a correspondence \((I_A,J_A)\), and Bob names \((I_B,J_B)\). The first coordinate indexes \(S\), the second \(T\). Require \(T_{J_A}=S_{I_B}=1\). The names are arbitrary measurable functions of each player's own observation and may be randomized independently of the flags. Then
\[
 F:=\Pr(S_{I_A}=T_{J_B}=1)+\lambda\,\Pr((I_A,J_A)=(I_B,J_B))\le 9/10 .
\]
Equality is attained by ordering corresponding pairs of distinct labels and choosing the first locally available pair.

**Diffuse names.** Write \(a_{ij},b_{ij}\) for the two name distributions and \(C=\sum a_{ij}b_{ij}\). Let \(\alpha_i=\sum_j a_{ij}\), \(\beta_j=\sum_i b_{ij}\). Use
\[
 A_{ij}=\mathbb E[1_{\{I_A=i\}}(T_j-p)],\quad
 B_{ji}=\mathbb E[1_{\{J_B=j\}}(S_i-p)] .
\]
The probability of both target flags being active equals \(p^2+\sum A_{ij}B_{ji}\) by independence and the zero column sums. One justification for countably many labels is to expand the nonnegative sum of \(\Pr(I_A=i,T_j=1)\Pr(J_B=j,S_i=1)\), then use absolute convergence: the marginal cross terms have sums of absolute values at most two each using \(|A_{ij}|\le\alpha_i,\ |B_{ji}|\le\beta_j\), and the last product is summable by Bessel and Cauchy–Schwarz. The normalized centered flags are orthonormal, so
\[
 \|A\|_{\rm F}^2\le pq(1-\|\alpha\|_2^2),\qquad
 \|B\|_{\rm F}^2\le pq(1-\|\beta\|_2^2).
\]
As \(C\le\|a\|_2\|b\|_2\le\|\alpha\|_2\|\beta\|_2\), one obtains \(F\le p+(\lambda-pq)C=3/4+5C/16\). Indeed \(\sqrt{(1-x^2)(1-y^2)}\le1-xy\).

For a list of \(k\) names the sum of their masses on either side is at most \(1-q^k\): at most \(k\) distinct locally required flags are involved. If every single name of that player has mass \(\le9/16\), the decreasing rearrangement is weakly majorized by
\[
 (9/16,\ 3/8,\ p q^2,\ p q^3,\dots).
\]
The first two entries sum to \(1-q^2\). To bound the sum of squares by that of this sequence, compare sums of positive parts above any threshold by the prefix inequalities, then integrate over the threshold. The upper bound equals
\((9/16)^2+(3/8)^2+q^4p^2/(1-q^2)=147/320<12/25\).
If both players satisfy this cap, then \(C\le147/320\) and \(F<9/10\).

**A heavy name forces priority.** Suppose Bob names \((i,j)\) with probability \(b\ge p^2=9/16\). At any fixed \(T\) with \(T_j=1\), Alice can choose that same name as a best response. Against another legal name \((k,\ell)\) with \(k=i\), the target payoff is identical and the agreement payoff is largest at \((i,j)\), since \(b>1/2\). If \(k\ne i\), put \(b'=\Pr(\text{Bob names }(k,\ell))\). The difference of target probabilities between the proposed name and the competitor is at least
\[
 \Pr(\text{Bob names }(i,j),\,S_k=0)-\Pr(S_k=1,S_i=0).
\]
The second term is \(pq\). The first is at least \(b-p^2\). It is also at least \(b+b'-p\), because the disjoint events “Bob names \((i,j)\) and \(S_k=1\)” and “Bob names \((k,\ell)\)” both imply \(S_k=1\). Including the agreement bonus, the payoff difference is therefore at least
\[
 \lambda(b-b')+\max(b-p^2,b+b'-p)-pq.
\]
For \(0<\lambda<1\), the minimum in \(b'\) of this piecewise-linear expression occurs at \(b'=p-p^2=pq\). Its value is \((1+\lambda)b-p-\lambda pq\ge0\) at the stated constants. On \(T_j=0\) leave Alice's choice unchanged. Alice now uses \((i,j)\) with probability exactly \(p\), so one may enforce the same priority on Bob by the symmetric argument.

Take the supremum \(F_*\) of the payoff. If it exceeded \(9/10\), every sufficiently near-optimal pair would have a heavy name on at least one side, by the diffuse calculation. After the two changes its payoff is at most \(p^2(1+\lambda)+q^2 F_*\). The mixed availability cases give zero. When both flags vanish, the remaining flags are again independent Bernoulli-\(p\); neither inactive index can be used as a control. A name targeting a dead index can also be replaced by any fixed remaining target index without lowering reward: the old target is certainly inactive and Bob (respectively Alice) cannot agree to use that dead index as control. Hence the residual is bounded by the same supremum. Taking limits gives \(F_*\le p^2(1+\lambda)/(1-q^2)=9/10\), contradiction. The priority construction realizes its geometric series directly. The proof also covers independent private randomness by conditioning on seeds. For finite collections pad with ignored flags if an observed side can have no active flag.
