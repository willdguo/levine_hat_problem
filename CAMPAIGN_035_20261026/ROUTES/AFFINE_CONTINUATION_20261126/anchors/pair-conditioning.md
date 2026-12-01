# Conditioning on two physical pairs

Let \(u=4P(f,g)-1\) and \(U=4V_2-1\). Work first with a finite
strategy having distinct outputs at antipodal inputs on each side. Write
\[
A=(X_{f(Y)}-X_{f(-Y)})/2,\qquad B=(Y_{g(X)}-Y_{g(-X)})/2 .
\]
Then \(u=\mathbb E AB\). Let \(r(Y)\) and \(\gamma(X)\) be the
unordered pairs occurring in \(A,B\), respectively. Fix a pair \(d\)
of distinct \(X\)-hats and a pair \(e\) of distinct \(Y\)-hats.
Denote by \(D,E\) the events that the signs on \(d,e\) differ.
Let
\[
p_-=\Pr(r(Y)=d\mid E),\quad p_+=\Pr(r(Y)=d\mid E^c),\qquad
q_-=\Pr(\gamma(X)=e\mid D),\quad q_+=\Pr(\gamma(X)=e\mid D^c).
\]

**Proposition.** In this notation
\[
u\le \frac38-\frac{\max(p_-,q_-)}8+
                 \frac{U}{4}(1-p_+q_+).
\tag{1}
\]
The estimate holds for measurable noncolliding strategies on countable
stacks as well.

**Proof.** Each of the four cells of \((D,E)\) has probability \(1/4\).
On \(D\cap E\), the conditional mean of \(|A|\) is
\((1+p_-)/2\). Indeed a physical edge other than \(d\) has fair parity
conditionally on either value of the parity of \(d\), because the two
weight-two vectors are distinct and linearly independent over
\(\mathbb F_2\). The analogous mean of \(|B|\) is \((1+q_-)/2\).
Since \(AB\le\min(|A|,|B|)\), the smaller of these two means is an
upper bound. On \(D^c\cap E\) the same calculation for \(|A|\) gives
\((1-p_-)/2\). On \(D\cap E^c\) the calculation for \(|B|\) gives
\((1-q_-)/2\).

Condition on \(D^c\cap E^c\), and identify the two equal hats on each
side. The remaining hats are independent fair signs in both stacks,
and the two original rules induce measurable rules \(f_0,g_0\) after
this identification. Their choices collide with their antipodes on
events of probabilities \(p_+,q_+\), respectively. In fact under
the original noncollision hypothesis a newly collapsed edge must equal
the identified pair. In the collapsed game pass on these events and
otherwise use the induced rules. Both acceptance events are invariant
under complementing their respective stack. Consequently independent
sign reversals show that the correlation contribution on accepting
both inputs is exactly the conditional mean of \(AB\), because an
oriented difference vanishes on a collision.

Run independent copies of the collapsed game in successive blocks,
with each player using the first block on which their own rule accepts.
When both accept in the same block their total contribution, while
both were still searching, is the conditional mean just found. A first
acceptance by just one player gives zero expected correlation. To see
this, condition on the earlier block and the accepting player's chosen
coordinate. The sign selected by the later player is in a fresh block
of their own stack and has mean zero conditional also on the observations
used by the later player. Both pass with probability \(p_+q_+\). Thus
the conditional contribution is at most \(U(1-p_+q_+)\) by summing
the geometric series. If either acceptance probability is zero, the
conditional contribution is zero directly; both sides of this inequality
are then nonnegative. The product of countably many countable stacks
may be relabelled as one countable stack. Summing the four bounds and
dividing by four proves (1).

In particular the published checkpoint \(U\le3257/8000\) gives
\[
\max(p_-,q_-)+\frac{3257}{4000}p_+q_+\ \ge\ \frac{2457}{4000}
\quad\Longrightarrow\quad P(f,g)\le\frac7{20}.
\]
Replacing the right side in the premise by \(2237/4000\) gives
\(P(f,g)\le2251/6400\). These are actual-strategy criteria.
Existence of such a pair \(d,e\) for every strategy is unproved.

**Proof status.** Candidate established by the derivation above on
November 26, 2026; independent review pending. The upper bound in the
equal/equal cell uses the independent-continuation principle also
proved in the November 19 checkpoint. The other three cells and the
combination in (1) are a different argument from anchor compatibility.
