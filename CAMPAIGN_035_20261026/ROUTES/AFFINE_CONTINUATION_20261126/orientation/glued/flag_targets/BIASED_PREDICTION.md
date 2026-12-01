# A general bias and bonus in the flag-prediction game

26 November 2026. Use the one-sided prediction payoff \(F_A\), baseline \(V\), and continuous overlap \(H=\mathbb E[a_Jb_I]\) defined in [Flag target theorem](FLAG_TARGET_THEOREM.md). For \(2/3\le p<1,\ q=1-p\), and
\[
 \lambda\ge\lambda_0=\frac q{2p-1},\qquad a_0=\frac p{2-p},
\]
the sharp dimension-free bound is
\[
 V+\lambda H\le (1+\lambda)a_0.
\]
The two control vectors are nonnegative, supported on locally available flags, and each has Euclidean norm at most one. Priority on corresponding labels realizes equality. This is a standalone availability game. Only \(p=3/4,\lambda=1/2\) was used to prove the physical triangle result.

As in the main proof, square-sampling controls bounds \(V+\lambda H\) by the average of two one-sided prediction payoffs. First set \(\lambda=\lambda_0\), so \(0<\lambda\le1\). For the game where Bob predicts Alice's target, keep the notation \(a=\max_i\Pr(I=i)\), \(h=\sup_j P_{ij}\) at a maximizing \(i\). The two entry estimates are now
\[
 F_A\le p^2+(1+\lambda)pq(1-a)+\lambda p L,
 \qquad L=a\quad\text{or}\quad \max(h,1-a).
\]
The condition for either bound to exceed \((1+\lambda)a_0\) is \(L>pq/(1+q)+pa\), after substituting \(\lambda_0\). The first choice gives \(a>a_0\ge1/2\), and the other then forces \(h>pq/(1+q)+pa>a_0>p^2\). This also ensures \(h>pa\), so Bessel gives an attaining \(j\).

On \(S_i=1\) the advantage of \((j,i)\) over a different active control \(k\) is at least
\[
 (1-\lambda)d+2\lambda h-\lambda p-pq>0,\qquad
 d=\Pr(I=i,T_j=1,T_\ell=0),
\]
since \((\lambda p+pq)/(2\lambda)=p^2\). For competitors retaining control \(i\), set \(D=p+\lambda(a+p^2)-(1+2\lambda)h\). If \(D\ge0\), the same secant bound on the tail mass gives
\[
 F_A\le p[(1+\lambda)h+p(p-h)+qD]+q(1+\lambda)p(1-a)
     =(1+\lambda)p^2(1+q^2)+pq(h-a)
     <(1+\lambda)a_0 .
\]
The last step uses \((1-q^4)p^2/(1-q^2)=p^2(1+q^2)\), \(p^2/(1-q^2)=a_0\), and \(q>0\). When \(D<0\), prioritize \((j,i)\) on \(S_i=1\) and \(i\) on \(T_j=1\) without loss. The supremum argument from the main proof yields \(F_*\le(1+\lambda)p^2/(1-q^2)\). This proves the bound at \(\lambda_0\).

For a bigger bonus observe that any one-sided prediction probability is at most \(a_0\) by itself. Put \(m_i=\sup_j P_{ij}\). Their decreasing rearrangement has prefix sums at most \(1-q^k\): approximation of each of \(k\) suprema by one flag gives disjoint events indexed by the \(k\) different targets, and their union requires at least one of these at most \(k\) flags to be available. Thus \(m_i\to0\). On a random available set the expected largest \(m_i\) is at most \(\sum_{i\ge1}p q^{i-1}m_i^\downarrow\). Summation by parts using the prefix bounds gives at most \(\sum_{i\ge1}(pq^{i-1})^2=a_0\). This bounds Bob's prediction payoff, since his control must be active. Interchange the two sides and apply the square-sampling argument again to get \(H\le a_0\). Adding \((\lambda-\lambda_0)H\) proves the claim.

**A local obstruction that the proof avoids.** The pure-name priority criterion at mass \(9/16\) does not hold directly for a soft control coefficient \(b_{ji}\) at \(p=3/4\). On \(S_i=S_k=1\), let Bob target \(j\) with controls \((4/5,3/5)\) on \(i,k\). On \(S_i=0,S_k=1\) target \(j\) with unit control \(k\). On an independent fraction \(3/5\) of \(S_i=1,S_k=0\), target \(j\) with unit control \(i\), and on every remaining flag array target a distinct label \(\ell\). Then \(b_{ji}=9/16,\ b_{jk}=21/40,\ Q_{ji}=27/40,\ Q_{jk}=3/4\). On \(T_j=1,T_\ell=0\), target \(i\)'s best possible score is \(153/160\), while target \(k\) gives \(81/80\), both including the bonus. This calculation refutes only that local repair; it is consistent with the global \(9/10\) bound just proved.
