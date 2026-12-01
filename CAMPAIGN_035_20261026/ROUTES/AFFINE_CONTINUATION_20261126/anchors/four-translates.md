# Four translates from a proper coloring

Continue with the antipodal edge and signed-score notation of
anchor-compatibility.md. Let \(G_r\) be the graph of physical edges
used by \(r\) and \(G_\gamma\) its counterpart for \(\gamma\).
For countable outputs take the support under the original law (zero mass
edges are irrelevant). Write \(u=4P-1=\mathbb E AB\) and \(S=4u-1\).

**Theorem 1.** If \(G_r\) is 4-colorable and \(G_\gamma\) is free of
simple 4-cycles, then \(J\le5/8\). In particular \(P\le45/128\).
Either player may take either role.

**Proof.** Assign the \(X\)-hats colors \(c_i\in\mathbb F_2^2\) from a
proper coloring. For \(z\in\mathbb F_2^2\), translate the input \(x\)
by \(h(z)\), where \(h(z)_i=z\cdot c_i\). Each translate has the original
law even on a countable cube. For any realized row \(r(y)=\{i,j\}\)
the four signs \((-1)^{(x+h(z))\cdot r(y)}\) are balanced, because
\(c_i+c_j\ne0\). This holds even if some full shifts coincide.

Fix \(x\) and put \(e_z=\gamma(x+h(z))\), \(\xi_z=(-1)^{y\cdot e_z}\).
The maximum correlation of a four-sign word \(\xi\) with a balanced
word is \(0,1/2,1,1/2,0\) when its number of positive entries runs
from zero to four. Equivalently this maximum equals
\[
 \frac18\left(5-\sum_{z<z'}\xi_z\xi_{z'}+\prod_z\xi_z\right).
\]
After averaging over \(Y\), the sum becomes \(D(x)\), the number of
unordered pairs of identical assigned edges among the four positions.
The product contributes the indicator \(I(x)\) that the four incidence
vectors sum to zero. If \(D(x)=0\) and \(I(x)=1\), four distinct
edges form a simple even-degree graph. Every component of such a graph
is a union of cycles. With only four edges, and at least three edges per
cycle, the graph must be a single 4-cycle. This is excluded. If
\(D(x)>0\), then \(I(x)\le1\le D(x)\). Finally the sample of the
four translates has mean \(J\) after averaging in \(x\), proving
\(J\le5/8\). Without the cycle restriction the argument still yields
\(8J\le5+\mathbb E[I-D]\).

The calculation also gives an inequality for unrestricted physical graphs.
Give \(G_r\) an arbitrary four-coloring, with edge mass \(\delta\) having
identical endpoint colors. A constant sign word can do better than the
balanced-word bound only when all four \(\xi_z\) coincide; the improvement
on that event is at most one. If deleting edge mass \(\eta\) removes all
simple 4-cycles of \(G_\gamma\), the event \(I=1,D=0\) requires at least
one of the four sampled edges to lie in the deletion set. Its probability
is at most \(4\eta\), since each translate of \(X\) is uniform. Hence
\[
 J\le 5/8+\delta+\eta/2 .
\]
One may retain the sharper term
\(\Pr[r(Y)\text{ has equal endpoint colors and all }\xi_z\text{ coincide}]\)
in place of \(\delta\).

**Theorem 2.** Suppose \(G_r\) is 3-colorable and every connected
component of \(G_\gamma\) has at most three vertices. Use the three
nonzero colors above. Let \(\mathcal C(x)\) be the event that three of the
four oriented edges of the rule \(g\) at \(x+h(z)\) form a directed
3-cycle, and the fourth lies in another component. Then
\[
 u\le\frac38+\frac{\Pr(\mathcal C)}{32}.
\]
Consequently a strategy with \(P>7/20\) has
\(\Pr(\mathcal C)>4/5\) for every such coloring.

**Proof.** For fixed \(x,y\), the four values \(A(x+h(z),y)\) have
exactly one \(+1\) and one \(-1\). Indeed they are the half-difference
of two signed, distinct nonconstant characters on \(\mathbb F_2^2\).
These characters are independent. The sum of the four products is at
most the range of the four values \(B(x+h(z),y)\).

Fix \(x\) and regard the four oriented \(B\)-edges as directed arrows
between \(Y\)-hats. Let \(p_0\) be the probability that none of the
arrows has \(B=+1\). Under global sign reversal the four \(B\)'s
change sign, so their expected range is at most \(2(1-p_0)\). The
events in different physical components are independent. For one
arrow the probability of no positive value is \(3/4\). For two arrows
it is at least \(1/2\) by a union bound. In any single component it
is at least \(1/4\), by making all hats there equal. For three arrows
in a component it is at least \(3/8\) unless they form a cyclically
oriented triangle. Indeed the underlying directed graph on three
vertices then fails to be strongly connected: a strongly connected
graph using just three arrows on three vertices must have indegree and
outdegree one at every vertex, hence must be a directed 3-cycle. Outside
that case a sink or source in the condensation graph gives at least one
additional nonconstant binary labeling with no positive arrow.
If there are only two involved vertices, equality of those two already
has probability \(1/2\).

For the five partitions of four arrows into nonempty physical
components, these bounds give respectively
\[
\begin{array}{c|ccccc}
\text{part sizes}&4&3+1&2+2&2+1+1&1+1+1+1\\ \hline
p_0\text{ lower bound outside }\mathcal C
 &1/4&9/32&1/4&9/32&81/256 .
\end{array}
\]
On \(\mathcal C\), the inside triangle must be monochromatic for all its
arrows to avoid \(+1\), while the independent fourth arrow avoids it with
probability \(3/4\). Thus \(p_0=3/16\) on \(\mathcal C\). Dividing the
expected-range bound by four gives \(3/8\) outside \(\mathcal C\) and
\(13/32\) on it. Averaging proves the theorem.

Both statements were derived November 26, 2026. They give no
unrestricted bound at their displayed constants.

## Sharp lower calibration within disjoint triangles

Partition both stacks into triples, ordered cyclically. Each player uses
the first nonmonochromatic observed triple. Alice chooses the unique
index \(i\) at which \(Y_i=+1,Y_{i+1}=-1\); Bob chooses the unique
\(j\) at which \(X_j=+1,X_{j-1}=-1\), with offsets modulo three in the
respective triple. Give either player a fixed fallback on the null
event of never stopping. The two players use opposite cyclic directions.
On a fixed mixed antipodal class of \(Y\), Alice's oriented edge has
two endpoints. On a mixed class of \(X\), Bob's oriented edge also
has two. The mixed/mixed conditional sign product can be checked
using the literal six sign triples
\[
       (+--),(-+-),(--+),(-++),(+-+),(++-).
\]
In that order, Alice's one-based choices are \(1,2,3,3,1,2\) and Bob's
are \(1,2,3,2,3,1\). Substituting the two lists, the 36 products of
selected signs sum to 24. A mixed/monochromatic pair has zero
correlation because the continuing player chooses a fresh hat of
mean zero on their own stack, and the sign in the monochromatic head
of the other stack is fixed conditional on that head. Two monochromatic
heads restart on independent tails. Thus the correlation solves
\[
u=(3/4)^2(24/36)+(1/4)^2u,
\]
giving \(u=2/5\) and \(P=7/20\). Both physical graphs are disjoint
unions of triangles. This check certifies the lower calibration of the
restricted class only.
