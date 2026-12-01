# A weighted inequality for arbitrary strategies

Assume the sharp physical triple-component theorem proved by the marked scalar induction. For any actual strategies \(f,g\), fix arbitrary vertex-disjoint triples on each stack, not required to cover or contain all the true edges. Choose an even measurable retention event on Alice's observed stack on which both of her selected antipodal endpoints lie in one of her output triples. Choose such an event independently as a rule on Bob's observed stack for his output triples. Denote these events by \(A(Y),B(X)\) and their masses by \(p,q\). Then even for unrestricted graphs
\[
 \mathbb E\big[ A_f(X,Y) B_g(X,Y)1_{A(Y)}1_{B(X)} \big]
 \le \frac25\,(p+q-pq),
\]
where \(A_f,B_g\) are the two oriented selected-sign differences.

**Proof.** At positive acceptance masses, place independent copies of the two stacks, inputs and retained triples in successive blocks. Each player accepts their first block satisfying their own retention condition, returning the prescribed label in that block. The stopping block is unchanged by antipodal negation, so the entire resulting edge graph on either side is a disjoint union of subgraphs of output triples. On an event on which both players are still searching, conditional subsequent blocks have the original law. The expected correlation from the same-block term is the numerator by independent sign reversal, since the retention events are even. A first acceptance by just one player contributes zero after integration over the continuing player's fresh target sign. The chance of both passing a block is \((1-p)(1-q)\). The total correlation cannot exceed \(2/5\) by the triangle theorem, proving the inequality after summing the series. If either mass vanishes the left side is zero. The null no-stop events can be assigned arbitrary fixed legal labels.

For a maximizing pair above \(2/5\) in selected-sign correlation, the deleted contribution for every such pair of triple packings must therefore be at least \(u-2/5+(2/5)(1-p)(1-q)\). This condition does not imply a universal upper by itself; controlling the contribution of edges outside the chosen packings is the missing step.

## Arbitrary discarded edges with small output cells

Let \(r=1-p,\ s=1-q\), and bound the probabilities of individual discarded labels by \(\eta_f,\eta_g\) on the respective sides. For \(0<\eta_f,\eta_g\le1/e\) write \(L_i=\eta_i\log(1/\eta_i)\). A consequence for the original game is
\[
 u\le \tfrac25(1-rs)
 + \min\{\sqrt{r L_f}+\sqrt{(1-r)s L_g},\
          \sqrt{s L_g}+\sqrt{(1-s)r L_f}\}.
\]
A term with zero discarded mass is taken to vanish. Thus the sharp upper \(2/5\) also holds for arbitrary discarded graphs whenever that minimum is at most \(2rs/5\). The discarded cells need not form small graph components.

To verify the error terms, the first-moment matrix of a selector masked on an even event \(D\) has entries \(\mathbb E[Y_j1_{\{f=i\}\cap D}]\). Pairing with the transpose of the other masked first-moment matrix gives the retained oriented payoff, by independent sign reversals. A set of mass \(a>0\) with first-moment vector \(v\) satisfies \(\|v\|_2^2\le 2a^2\log(1/a)\): for any unit finite Rademacher form \(Z\), Jensen and its moment generating function give \(\lambda\mathbb E[Z\mid \text{set}]\le\lambda^2/2+\log(1/a)\); optimize \(\lambda>0\) and the direction. Also \(\|v\|_2^2\le a/2\) since \(\mathbb E1_{\rm set}Z\le\sqrt{a\,\mathbb E(Z_+)^2}=\sqrt{a/2}\). The zero-mass case is immediate and finite coordinate truncations suffice. Since \(a\log(1/a)\) increases through \(1/e\), the discarded matrix of \(f\) has squared norm at most \(2r L_f\), and its retained matrix has squared norm at most \((1-r)/2\). Apply Frobenius Cauchy–Schwarz to the discarded Alice term against all Bob inputs, and to the retained Alice term against the discarded Bob inputs. The retained–retained term is controlled by the triangle packing theorem; interchanging the two sides gives the second bound.
