# Physical audit of the selected-subgroup move bound

Let the sign-agreement subgroup identify some nonempty selected subset in each of the three distinct prescribed output-frequency classes. The resulting input and output stacks are still independent products. On the triangle mixed quarters let \(r\) be the total correct-class mass outside the selected representatives, and \(\eta\) the total wrong-class mass. Assume \(r+\eta\le1/8\). For \(Z=\sum_j w_j I_j\) where the residual correct masses are weighted by independent fair bits, we have the following comparison on this subgroup:
\[
 8w_A\le 3+U/2-2(r+\eta)
      +4\,\mathbb E(Z-1/16)_+
      +16\,\mathbb E(Z-1/16+\eta)_+.
\]

Use the canonical reciprocal selectors with the original continuations on monochrome. Their joint payoff is at most \(3/8+U/16\). Against the canonical response each correct-class residual choice costs at least \(1/4\) since its label is outside the three representatives. Each wrong-class choice costs at least \(1/4\), with a stronger \(1/2\) cost if another representative is used. A competitor using either other head on a mixed output word cannot improve: its original gap is \(1/2\), while the perturbation to a score difference is at most \(4(r+\eta)\). All comparisons below need only bound the advantage of an outside coordinate over the canonical head.

Temporarily send precisely the wrong-class choices back to their proper representatives. Retain every correct choice and the actual monochrome continuation. Expose all label-to-representative sign ratios within each class and all unclassified label signs. There remain three independent fair reference signs \(z_a\). If \(t_a\) is four times the correct-class mismatch weight in quarter \(a\) in this ratio field, then \(T=\sum_a t_a=4Z\). The direct quarter comparison from QUARTER_REPAIR.md bounds the mean positive outside gain by
\[
  \frac18\left[3(T-1/4)_+ +\sum_a (T-t_a-1/4)_+\right]
  \le \frac58(T-1/4)_+ .
\]
For the last inequality maximize a sum of convex hinges at fixed \(\sum t_a=T\). Before taking positive parts, every word's outside gain is bounded by \(T-1/4\), since the original outside gap is at least \(1/4\) and the temporary perturbation is at most \(4Z\) in any difference.

Restore the original choices on the wrong-class inputs. A given such choice is in another prescribed class \(b\ne a\), or in no prescribed class. After the exposures its observed sign is \(cz_b\) or a constant \(c\), respectively. Thus its mismatch with the canonical output \(z_a\) is possible on exactly four of the eight reference-sign words, at most four of the six mixed words. This remains true if a label also has correct mass in a different quarter. Write \(\eta(z)\) for the total actual wrong-class mass whose sign differs. The mean of \(\eta(z)1_{\rm mixed}\) over the eight words is at most \(\eta/2\). The additional gain at any mixed word is at most
\[
 H(\eta(z)),\qquad H(v)=(T-1/4+4v)_+-(T-1/4)_+ ,
\]
since the hinge increment is increasing in its base and the new score-difference perturbation is at most \(4\eta(z)\). Convexity on \(0\le v\le\eta\) gives \(H(v)\le vH(\eta)/\eta\) when \(\eta>0\); there is no increment when \(\eta=0\). The expected additional gain is at most \(H(\eta)/2\) conditionally on the exposed ratios. This argument does not assume independence of the wrong lifts from \(Z\).

The original opponent is its own canonical reference on monochrome words, so no change there enters the gain. Multiply the mean bound by eight, combine \(5(T-1/4)_++4H(\eta)\), and substitute \(T=4Z\). This proves the stated coefficients. The common subgroup consists of equalities only in the same old-frequency class; all generators preserve it. Consequently \(8w_A=\mathbb E[B\mid A]\) for the original triangle anchor.
