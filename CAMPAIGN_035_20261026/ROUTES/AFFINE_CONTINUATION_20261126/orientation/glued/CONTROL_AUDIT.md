# Review of the rendezvous and single-control arguments

**Conclusion.** The two proofs give the stated upper bounds. I checked
the following details separately from the author.

For the availability game the diffuse estimate uses the centered label
indicators in Bessel's inequality. Their squared norms sum to
\(1-\sum_i\alpha_i^2\) and \(1-\sum_j\beta_j^2\) on the two sides.
The countable nonnegative joint expansion may therefore be rearranged:
the centered product is absolutely summable by Cauchy--Schwarz, and each
linear cross term is absolutely bounded by the product of marginal sums.
Top-\(k\) label masses sum to at most \(1-q^k\), since all their distinct
control flags are off with probability at least \(q^k\). This proves
the squared-mass upper bound \(147/320\) under the stated single-name cap.

Conditional on the heavy target being locally selectable, targeting it
gains at least \(b-p^2\) or \(b+b'-p\) in positive-only contributions
against a different target, and loses at most \(pq\) in negative-only
contributions. The kink at \(b'=pq\) minimizes the lower bound
including the agreement bonus. Its value at \(b=p^2=9/16\) is zero,
so equality at the threshold is allowed. With the same target only
the agreement probability changes. The two enforcing replacements are
measurable, use only local observations, and may be made successively.
On double failure of the chosen flags the other coordinates retain their
product laws. A choice targeting a dead index should be replaced by
**any fixed remaining target index**: that player's original contribution
and possible agreement were zero. No knowledge of whether the replacement
is active on the opposite stack is necessary. The mixed availability
cases are zero under the enforced priorities. Thus the supremum
recurrence works without an attaining strategy. Shared randomization,
if allowed, can first be fixed when it is independent of both arrays.

For glued triangles, in each component the independent root sign and
relative coordinates on two edges per triangle generate the original
finite product law. This extends to a countable cactus by its finite
marginals. A genuinely shared articulation sign may be used for
orientation. It is not an additional unrestricted input for deciding the
unordered edge: after choosing the flags and admissible metadata, the
joint law of the mixed-triangle minority positions must remain the stated
independent ternary law. Mere pairwise independence from each minority
separately would not be sufficient. With these hypotheses, in the
differing-name case either the \(X\) target's minority is absent from
Bob's control or the \(Y\) target's minority is absent from Alice's.
Integrating the absent minor first gives the factor \(2/3\) independently
of the other activity event, then the other factor \(2/3\).
The common-mixed-triple lower strategy has common-index probability
\(3/5\), zero oriented product on a disagreement of stopping indices,
and conditional correlation \(2/3\) at a common stop. Global sign
reversal on either stack preserves the earlier flag history, so the
common hat of a hub introduces no extra bias.

I saw the earlier disjoint-triangle reductions and contributed other
affine research in this campaign. I did not write the two arguments
reviewed here. This is a separate mathematical review with prior
context, not a proof-blind or external audit.
