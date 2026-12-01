# A first-moment test and the limits of single-chart information

For a correctly classified mixed rule, write \(\pi_{sj}=\Pr(g=j\mid X_{\mathrm{head}}=s)\) at each of the six mixed words and \(C_{ij}=\mathbb E[X_i1_{M_X^c}1_{g=j}]\) for outside \(i\). Conditional label probabilities fix the mixed head scores, so only these *aggregate* outside first moments need to match in a mixture of ONE_BIT.md templates.

Here is a finite linear feasibility test. Allow a dummy coordinate for rules using no outside sign. Seek nonnegative \(\lambda_i,K_{is\pm j}\) with
\[
 \sum_i\lambda_i=1,\qquad \sum_j K_{is\pm j}=\lambda_i,\qquad
 \tfrac12\sum_i(K_{is+j}+K_{is-j})=\pi_{sj},\qquad
 \tfrac1{16}\sum_s(K_{is+j}-K_{is-j})=C_{ij}.
\]
The last identity ranges only over genuine outside coordinates. All inadmissible class entries vanish. For a dummy coordinate require equal plus and minus rows. Draw the active coordinate \(i\) with probabilities \(\lambda_i\), and, given it, sample each word's two outputs from the normalized indicated rows, omitting zero-mass cases. This produces a probability mixture of deterministic one-bit mixed templates. Conversely such a mixture gives the stated arrays by taking its joint masses. Every head score and outside score agrees after averaging, including after attaching the same arbitrary monochrome continuation. Convexity of the response range gives \(w\le3/8+U/16\). Finite cylinder approximation is sufficient for finite-selector applications.

These constraints are genuinely additional. As an example, on one full quarter let the rule choose between two private physical labels according to the majority of three fresh input signs, and use class-disjoint labels on the other quarters. For a label \(j\) winning on positive majority, \(\pi_{sj}=1/2\) for both words in that quarter and \(C_{ij}=1/16\) for each of the three physical bits. Indeed the conditional correlation of each bit with majority is \(1/2\). Any feasible array must satisfy
\[
 \sum_i |C_{ij}|\le\tfrac1{16}\sum_s\sum_i(K_{is+j}+K_{is-j})
                  =\tfrac18\sum_s\pi_{sj}=1/8 .
\]
Here the left side is \(3/16\). The same issue persists if this is done in multiple quarters. A single such binary split is already covered by the direct quarter repair.

More generally, fix any one prescribed formal anchor and one of its four-dimensional extensions. Give every output label fresh clones bearing exactly its four specified signs at the generators. Let the selector return the chosen original or any of its clones as a function of arbitrary outside inputs. On every word of the prescribed formal four-dimensional space the selected physical sign agrees pointwise with its former value. Thus all coordinate scores, every response range, and all mixed frequency errors within this chart are unchanged, even though the within-class first moments can change as in the majority example. Adding independent output labels enlarges the group over which anchor maximality is tested, so this example concerns the data of that one chart. Any deduction of a general moment representation from maximizing-anchor hypotheses would have to use comparisons across different charts or exteriors.
