# Sharp activity for flag-only targets with unrestricted minority lookahead

26 November 2026. Let each stack offer finitely or countably many triangle blocks with independent uniform states in \(\{0,1,2,3\}\): zero is the monochromatic state and the other three are the possible minority locations. This includes a triangle cactus by the relative-sign representation. Each selector chooses its **output triangle** from all opposite availability flags, and may then choose its **edge inside that triangle** using all opposite minority information. Independent private randomness is allowed. Then the probability that both selected edges are cut is at most \(2/5\). The first-mixed strategy attains \(2/5\) on an infinite family. Since the oriented correlation is at most this activity, the actual win probability in this class is at most \(7/20\), attained with opposing cyclic orientations.

### The continuous relaxation

Write \(T_j,S_i\) for the two arrays of independent Bernoulli-\(p\) flags, \(p=3/4,\ q=1/4\). Alice's target is \(I=I(T)\) in the \(X\)-array, Bob's is \(J=J(S)\) in the \(Y\)-array, and \(V=\Pr(S_I=T_J=1)\). For any flag realizations let \(a_j(T),b_i(S)\) be nonnegative, supported on available local flags, with \(\sum_j a_j^2,\sum_i b_i^2\le1\). We prove
\[
 F:=V+\tfrac12\mathbb E[a_J(T)b_I(S)]\le9/10. \tag{1}
\]
Finite families may be padded by unused independent flags. In particular an active control can always be chosen almost surely in the following comparison. Conditioning on independent private seeds permits deterministic targets, with extra independent seeds for randomized controls if needed.

For completeness, conditional on Alice's flags and target, let \(K\in\{1,2,3\}\) be the index excluded by her chosen edge. At each active observed triangle \(j\) with uniform minority \(Y_j\), put
\[
 C_{j,lk}=\Pr(K=l,Y_j=k)-\Pr(K=l)/3 .
\]
Set \(C_j=0\) on inactive flags. The centered one-coordinate ternary-function spaces are orthogonal by conditional independence. The squared norm of the projection of \(1_{\{K=l\}}\) onto the \(j\)-th such space is \(3\sum_k C_{j,lk}^2\). Bessel and summation in \(l\) give \(3\sum_j\|C_j\|_{\rm F}^2\le1-\sum_l\Pr(K=l)^2\le2/3\). This includes countable arrays by finite truncation. Bob has the transposed counterpart \(D_i\). Given both flag arrays and both targets active, the chance of two cuts is \(4/9+\sum_{lk}C_{J,lk}D_{I,kl}\): expand the chance that both exclusions coincide with the target minorities, using independence of the two observed minority arrays and the zero row and column sums of the centered matrices. On an inactive target the payoff is zero. Taking \(a_j=\|C_j\|_{\rm F}/\sqrt{2/9}\) and \(b_i=\|D_i\|_{\rm F}/\sqrt{2/9}\) proves \((9/4)\Pr(\text{two cuts})\le F\).

### A discrete one-sided prediction comparison

Set
\[
 P_{ij}=\Pr(I=i,T_j=1),\qquad Q_{ji}=\Pr(J=j,S_i=1),
\quad a_{ij}=\mathbb E[1_{\{I=i\}}a_j],\quad b_{ji}=\mathbb E[1_{\{J=j\}}b_i].
\]
Let \(R_{ij}=\mathbb E[1_{\{I=i\}}a_j^2]\), \(L_{ji}=\mathbb E[1_{\{J=j\}}b_i^2]\). Cauchy–Schwarz and arithmetic–geometric mean imply
\[
 2a_{ij}b_{ji}\le 2\sqrt{P_{ij}R_{ij}Q_{ji}L_{ji}}
 \le P_{ij}L_{ji}+Q_{ji}R_{ij}. \tag{2}
\]
Given \(S\), let Bob choose an active control \(C\) with probabilities at least \(b_i(S)^2\), placing any unused probability on an active index. This realizes \(\Pr(J=j,C=i)\ge L_{ji}\). Independently do the analogous construction for Alice. Thus \(F\) is bounded by the average of payoffs in two games with roles exchanged. In one of these games Alice names only \(I\) and Bob names \(J,C\), with \(S_C=1\). Its payoff is
\[
 F_A=\mathbb E[T_J(S_I+\tfrac12 1_{\{I=C\}})]. \tag{3}
\]
Indeed its bonus is \(\frac12\sum_{ij}P_{ij}\Pr(J=j,C=i)\), and the two such bonuses dominate the one in (1) by (2). All sums have nonnegative terms. It suffices to prove \(F_A\le9/10\).

### A large target and an active predicting label

Choose a label \(i\) of maximal target mass \(a=\Pr(I=i)\); the maximum exists for a countable probability distribution. Put \(h=\sup_j P_{ij}\). Conditional on a fixed \(S\), Bob's score for target \(\ell\) and active control \(k\) is
\[
 \sum_{u:S_u=1}P_{u\ell}+\tfrac12 P_{k\ell}. \tag{4}
\]
The first term is at most \(p\) since the column sum is \(p\). On \(S_i=0\) it is also at most \(\sum_{u\ne i:S_u=1}\Pr(I=u)\), whose conditional mean is \(p(1-a)\); the same bound applies to the unweighted prediction probability on that event. On \(S_i=1\) the prediction probability is at most \(a\), and at most \(\max(h,1-a)\). Consequently
\[
 F_A\le p^2+\tfrac32pq(1-a)+\tfrac12p a=27/32+3a/32,
\]
and one may replace the last \(a\) before the numerical evaluation by \(\max(h,1-a)\). If \(F_A>9/10\), then \(a>3/5\) and \(\max(h,1-a)>3/20+3a/4\), whence \(h>3/20+3a/4>3/5\). There is a maximizing \(j\) with \(P_{ij}=h\): Bessel applied to the standardized centered independent flags gives \(\sum_j(P_{ij}-pa)^2\le pq\,a(1-a)\). A supremum strictly greater than \(pa\) is attained.

Assume now \(S_i=1\). Compare the candidate \((j,i)\) to an arbitrary \((\ell,k)\) with \(k\ne i\) active. Put \(d=\Pr(I=i,T_j=1,T_\ell=0)\). If \(\ell\ne j\), the first-term advantage in (4) is at least \(d-pq\), retaining the indicated positive event and bounding the negative term by \(\Pr(T_j=0,T_\ell=1)\); for \(\ell=j\) the same lower bound holds because \(d=0\). Also \(P_{k\ell}\le p-P_{i\ell}\le p-h+d\). Thus the advantage including the bonus is at least
\[
 d-pq+\tfrac12(2h-p-d)\ge h-9/16>0 .
\]
Only competitors retaining control \(i\) can beat \((j,i)\).

For \(\ell\ne j\), \(P_{i\ell}\le h\) and \(P_{i\ell}+h\le a+p^2\), since the two events are contained in \(\{I=i\}\) and their intersection is contained in \(\{T_j=T_\ell=1\}\). Such a competitor therefore scores at most \(C_0=p+\frac12\min(h,a+p^2-h)\). The candidate's score at \(S_i=1\) is \(3h/2+Z\) where \(Z=\sum_{u\ne i:S_u=1} P_{uj}\). We have \(0\le Z\le p-h\) and \(\mathbb E[Z\mid S_i=1]=p(p-h)\).

Set \(D=p+(a+p^2)/2-2h\). If \(D\ge0\), convexity gives
\[
 \mathbb E[F_A\mid S_i=1]\le \tfrac32 h+p(p-h)+qD, \tag{5}
\]
where the conditional notation denotes the one-stage payoff expectation. To verify (5), use the secant of \(z\mapsto\max(3h/2+z,C_0)\) on \([0,p-h]\). At the lower endpoint it is at most \(3h/2+D\), at the upper endpoint it equals \(p+h/2\), and the interpolation weights are \(q,p\). If \(p-h=0\) the same bound follows directly. On \(S_i=0\) the earlier conditional upper is \(3p(1-a)/2\). Combining yields
\[
 F_A\le\frac{459}{512}+\frac{3}{16}(h-a)\le\frac{459}{512}<\frac9{10},
\]
a contradiction. Thus for a pair beating \(9/10\) we must have \(D<0\). In that case \(C_0<3h/2\), so \((j,i)\) is an optimal response at **every** \(S\) with \(S_i=1\).

### Priority and the exact supremum

Replace Bob's choice on \(S_i=1\) by \((j,i)\), retaining it otherwise. On a \(T\) with \(T_j=1\), Alice can now choose \(I=i\) and attain the conditional upper \(3p/2\): every \(S_i=1\) contributes \(3/2\), and any fixed alternative \(k\) has both its target-success probability and its prediction probability at most \(\Pr(S_k=1)=p\). Make this change on \(T_j=1\).

If both distinguished flags are active, the payoff is \(3/2\). With exactly one active it is zero: the cross-target is dead, and either Bob's chosen target is dead or his mandatory active control cannot equal Alice's dead target. If both flags are inactive, all remaining flags are independent with the original distribution. A choice targeting a known dead index may be replaced by any other index without lowering (3); Bob's control was already obliged to be active. Thus, writing \(F_*\) for the supremum of (3), any pair beating \(9/10\) can be replaced without loss by one of value at most
\[
 \tfrac32p^2+q^2 F_* .
\]
If \(F_*>9/10\), take a sequence approaching it from above \(9/10\); the displayed bound gives \(F_*\le(3/2)p^2/(1-q^2)=9/10\), a contradiction. The first-common-priority construction realizes this value. This proves (3)'s upper endpoint on both choices of predicting side, then (1) and the triangle activity theorem.

For the physical lower bound, on the first mixed observed triangle name its corresponding target and use opposing cyclic transition rules. Both stopping indices agree with probability \(\sum_{k\ge0}(p q^k)^2=p^2/(1-q^2)=3/5\); on a common mixed triangle the two oriented half-differences have product one on six of the nine pairs of minority states and zero otherwise, with the opposing orientation conventions. Different first mixed indices force a monochromatic target. Therefore \(u=2/5,\ P=7/20\). The prescribed targets depend only on flags. This proof does not control a target index that depends on minority locations.
