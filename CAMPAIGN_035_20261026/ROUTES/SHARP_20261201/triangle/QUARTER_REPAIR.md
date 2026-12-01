# Triangle repair from disjoint output classes

Retain the notation of ONE_BIT.md. This comparison allows arbitrary dependence on all outside hats. Assume the rule \(g\) on each mixed quarter \(D_a\) takes values in a prescribed physical class \(J_a\), the classes being disjoint. Fix a representative \(j_a\in J_a\). Write \(q_a=\Pr(g\ne j_a\mid D_a)\), \(Q=\sum_a q_a\), so the unconditional mixed mismatch is \(Q/4\).

**Theorem.** The unrestricted opponent has correlation at most \(3/8+U/16\) if either

* two of the \(q_a\) vanish and the remaining one is at most \(1/2\), or
* each \(q_a\le1/4\) and \(Q\le1/2\).

All error decisions and the monochromatic-head rule may inspect every hat. The second case allows unconditional physical mismatch \(1/8\). The disjoint-class hypothesis supplies independence of the three ratio fields in this calculation.

Let \(g_0\) output \(j_a\) on \(D_a\), and define its reciprocal \(f_0\) on mixed output heads by the transition \(z_i=+1,z_{i-1}=-1\), where \(z_i=Y_{j_i}\). Both reference rules keep the respective original continuations on their monochromatic branches. The published physical three-hat comparison gives \(W(f_0,g_0)\le B_0=3/8+U/16\) and \(W(f_0,g_0)-W(f_0,g)\ge Q/16\), since every mismatch is an outside choice for the three representatives. We bound the mixed gain of \(f\) against the actual \(g\) over the reciprocal response. On monochromatic output heads the two responses are identical by definition.

Condition the output signs on the ratios of every label in \(J_a\) to \(z_a\), leaving three independent fair representatives. Let \(E_a\subset D_a\) denote the inputs for which the chosen ratio equals \(-1\). Let \(t_a=\Pr(E_a\mid D_a)\), \(T=\sum_a t_a\), and \(v_{ak}=\mathbb E[1_{E_a}X_k\mid D_a]\). For any fixed representative signs the change from \(g_0\) to \(g\) alters the score of input hat \(k\) by \(-\sum_a z_av_{ak}/2\). A mixed winning head \(i\) previously beat both other heads by at least \(1/2\), and every outside hat by at least \(1/4\), even including the unmodified monochrome continuation. Since every pairwise score difference changes by at most \(T\le Q\le1/2\), a competing head gains nothing. The extra payoff from a competing outside hat is at most
\[
 \left[-\frac14+\frac12\sum_a z_a v_{ai}
                +\frac12\sup_{k\,\mathrm{outside}}\left(-\sum_a z_av_{ak}\right)\right]_+ .\tag{1}
\]
This bound applies pointwise in all signs. Conditional ratio fields outside the selected classes need not be revealed.

For the first case rotate the exceptional quarter to \(D_2\) and write \(t=t_2\), \(v_k=v_{2k}\). Then \(v_0=-t,v_2=t\), and \(v_1\) is the moment at the free head. Put \(b_+=\max(0,\sup_{k\,\mathrm{outside}}v_k)\), \(b_-=\max(0,\sup_{k\,\mathrm{outside}}(-v_k))\). The two outside signs yielding the positive and negative extremal moments are distinct whenever both are nonzero. Therefore
\[
 b_++b_-\le1/2,\qquad |v_1|+b_\pm\le1/2 .
\]
For two distinct free coordinates the assertion follows by integrating \(1_{E_2}(\pm X_k\pm X_\ell)\le(\pm X_k\pm X_\ell)_+\) conditional on \(D_2\). The upper expectation is \(1/2\). Each individual moment is also at most \(1/2\), so zeros and unattained suprema are covered.

On the two mixed signs with winning head \(1\), (1) vanishes. On two mixed signs with winning head \(0\), \(z_2 v_0=t\) and \(z_2=-1\); on the other two with winning head \(2\), \(z_2 v_2=t\) and \(z_2=1\). The eight equally likely signs thus give an average gain at most
\[
 \tfrac18\{(t+b_+-1/2)_++(t+b_--1/2)_+\}\le t/8.
\]
If both positive parts are nonzero their sum is at most \(2t-1/2\le t\). If at most one is nonzero use \(b_\pm\le1/2\). Since \(\mathbb E t=q_2/2\), the unilateral loss pays the gain.

For the second case let \(a=i+1\), the quarter where head \(i\) is free, and \(u_a=v_{a,i}\). The other two quarters contribute \(t_i+t_{i-1}=T-t_a\) to the middle sum in (1), by the reciprocal transition signs. The outside sum is at most \(T\). For each \(i\) there are two mixed words with the indicated winning head and opposite signs \(z_a\). Since \(|u_a|\le t_a\), convexity of the positive part gives the conditional eight-word average bound
\[
 K(t)=\frac18\left[3(T-1/4)_++
                     \sum_a(T-t_a-1/4)_+\right].
\]
Indeed for one pair of words, the two hinges before averaging are bounded by \((T-1/4-(t_a-u_a)/2)_++(T-1/4-(t_a+u_a)/2)_+\), whose maximum over \(|u_a|\le t_a\) occurs at an endpoint. Each \(t_a\in[0,q_a]\) and has mean \(q_a/2\). Their distributions are independent since the three output classes are disjoint. Apply the convex chord bound in one variable at a time to obtain \(\mathbb E K(t)\le\mathbb E K(q_0 Z_0,q_1 Z_1,q_2 Z_2)\) for independent fair bits \(Z_a\). The upper bound minus \(Q/16\) is convex in \(q\). The polytope \(0\le q_a\le1/4,\ Q\le1/2\) has the seven vertices with zero, one or two coordinates equal to \(1/4\) and all others zero. Indeed multiplying the coordinates by four gives a cube truncated at coordinate sum two, with no fractional vertices. At the first two kinds the expected hinge is zero; at the third it equals \(1/32=Q/16\), because both nonzero bits must be one, when \(K(t)=1/8\). This proves the comparison.

## Dispersed labels with small mixed outside moments

A different criterion applies even when no class has a dominant physical label. Correct a class-error event of total mixed mass \(\eta\) by a choice in the prescribed class, leaving the monochrome continuation unchanged. Let \(\pi_{a,+},\pi_{a,-}\) be the corrected distributions on the two individual head words in \(D_a\), and put
\[
 q=\frac14\sum_a\left(1-\max_j\frac{\pi_{a,+}(j)+\pi_{a,-}(j)}{2}\right).
\]
Choose those maximizing representatives. The actual one-sided mixed mismatch is at most \(q+\eta\). When this is at most \(5/64\), SIX_MOMENT_TEST.md supplies the Bellman comparison.

For the other case let \(C_{ij}=\mathbb E[X_i1_{M_X^c}1_{g_{\rm corr}=j}]\) for outside \(i\), and let \(D=\mathbb E_Y\max(0,\sup_{i\,\mathrm{outside}}\sum_j C_{ij}Y_j)\). Sample instead a template with one label per mixed head word, having the indicated \(\pi\)'s and keeping the actual monochrome continuation. The averaged template score has the same head scores and zero mixed outside scores. Comparing expected maxima, the corrected rule gains at most \(D\). One also has \(D\le(\tfrac12\sum_{ij}C_{ij}^2)^{1/2}\) by symmetry of each score and the sum of squared positive parts.

Couple the two label marginals in a quarter so they disagree with probability \(\min(1,2q_a)\), where \(q_a=1-\max_j(\pi_{a,+}(j)+\pi_{a,-}(j))/2\). To verify the coupling, the complete bipartite transport network with the diagonal forbidden has only singleton row-set capacity restrictions: two distinct rows together see all columns. Its maximum off-diagonal flow is therefore \(1-\max(0,\max_j[\pi_{a,+}(j)+\pi_{a,-}(j)-1])\). Complete any residual flow on the full bipartite graph, attaining the stated optimum. Finite supports suffice, and countable laws follow by finite approximation. Across the three quarters couple the split events to have union probability \(\min(1,8q)\), for example by placing consecutive arcs of the required lengths on a uniform circle, then drawing the within-quarter label pair from its conditional law. No independence across the six template word choices is required for convexity.

For a six-word template with \(k\ge1\) split quarters the three conditional mismatch bounds in ONE_BIT.md show a loss of at least \(7/160\) relative to \(B_0\). Indeed the \(k\) sign disagreements are independent fair bits, and relative to \(2/5\) the losses with one, two or three disagreements are \(7/80,1/40,3/20\), respectively. Their averages for \(k=1,2,3\) are \(7/160,1/20,39/640\). Comparing first to the corrected rule and then to this template mix gives
\[
 w\le B_0-\frac7{160}\min(1,8q)+\eta+D.
\]
Thus the Bellman comparison holds for every \(q\) whenever
\[
           0\le\eta\le35/1728,\qquad D\le7/256-27\eta/20 .
\]
For if \(q+\eta>5/64\), the template loss is at least \((7/160)(5/8-8\eta)\ge\eta+D\). This covers in particular the pinned upper-tail estimate \(\eta<3/200\) if the corrected mixed rule is invariant under simultaneous reversal of the tail hats at each fixed head. Under that symmetry \(C=0\), including for arbitrary dependence on tail ratios. Without control of the mixed outside moments the upper-tail class-error estimate alone does not apply this conclusion.
