# Pricing the signed outside mean without losing its boundary

Write \(D_j=H_j'+L_j'\) for the unnormalized deficit of an individual
outside translate with \(j\) highs; \(H_j',L_j'\) in this paragraph
denote its conditional totals, prior to averaging over translates.
Its four signed scores sum to \(jM+(4-j)d-D_j\). Instead of bounding
the baseline and \(D_j\) on separate intervals, price
\[
 R_j=\frac{D_j-[\,jM+(4-j)d-5/2\,]}{\epsilon}.
\]
For any affine lower support \(c_0+c_1 M+c_2A+c_3U\) of \(D_j\),
subtract the same baseline before taking the endpoint extrema:
its ordinary-scale constant coefficient falls by \(3/2-j\) and its
coefficient of \(M\) falls by \(3j/2-2\). Divide by \(\epsilon\)
as in ENDPOINT.md. The original zero lower bound on \(D_j\) is also
shifted. At low \(M\) a regular maximum-total-line flag has \(R_j\ge0\)
from the pinned \(5/8\) outside-mean comparison, even if the two
unshifted terms would have incurred opposite endpoint losses.

The five exceptional maximum-total-line orbits have 5, 12 and 24
marked representatives of outside counts 0, 1 and 2. For these
representatives use the signed inequalities of the ordinary
two-high maximizer (r31_weighted_flags.py at price zero in its line
selection criterion). In the maximum-total regime add the seven
all-line upper bounds \(\sum_{\mathrm{line}}s\le2M+d-A\), and
\(s_i\le2M+d-A-5/4\) for every position. The latter follows by
averaging all lines through \(i\) under \(S>5/8\). These rows are
used only for \(M\le3/4\) or when \(A\le M-d\), the sufficient
conditions for the chosen two-high line also to maximize the total.
The latter holds because a line with at most one high has total at
most \(M+2d\) and there is no high triple.

For clarity, write these linear constraints as \(Bq+Cs\le b\).
For a nonnegative saved multiplier \(y\) and an objective \(v\) on
the outside signed scores, the following bounds \(v^\top s\):
\[
 y^\top b+
 \mathbb E_{\text{syndrome}}\max_{\text{Walsh word }q}(-y^\top Bq)
 +\sum_i\max\{(v-y^\top C)_i,-2(v-y^\top C)_i\}.
\]
The syndrome is uniform in the pinned cut space and its Walsh
translations exhaust the conditional possibilities. The last term
uses \(s_i\in[-2,1]\) after the pointwise orientation replacement in
BOUNDED_SLABS.md. Subtracting this upper bound from the appropriate
low/high baseline gives a rational affine lower support. The program
checks the local weights and recomputes the physical maximum for
each one. The 539 different affine planes at the sampled prices
come from 41 marked choices and involve only these finite local
inequalities. The LP solves used to *find* the vectors are not used
in proof replay.

Let \(\rho_j\) be the weakest bound on \(R_j\) over all admissible
flags, and \(Q_j\) the outside count probabilities. The score satisfies
\(4(5/8-S)/\epsilon\ge\sum_j\rho_jQ_j\). Minimizing over
\(\sum Q_j=1,\ 4w_{\min}\le\sum jQ_j\le4w_{\max}\) is a three-point
polygon calculation. It suffices to test all pairs of counts at
the two bounding means and at the possible internal mean one.
Consequently a nonnegative lower bound directly excludes the box.
More generally the sum of known relative prices on any subset of
the counts, plus the actual deficit variables and baseline upper prices
on the remaining counts, must be negative under \(S>5/8\). The LP
relaxes this to a weak upper bound of zero.

**Numerical conditioning and exactness.** On a bounded physical slab,
the routine can split the true density \(w\) on a closed binary grid
instead of forming it from independent endpoints of \(z,\epsilon\).
The known Fano factorial moments bound each \(P_j\) by
\(\min_{1\le k\le\min(j,3)} c_k w_{\max}^k/\binom jk\) with
\((c_1,c_2,c_3)=(7,21,28)\). The mark caps from orientation give
corresponding variable bounds for each conditional deficit total.
For discovery, center \(P_0\) and \(Q_0\) using the union bounds
\(P_0\ge1-7w_{\max}\), \(Q_0\ge1-4w_{\max}\); also
\(Q_2\ge4w_{\min}-1\). Right sides and both candidate objectives
are shifted by exactly these same constants. Coordinate and inequality
rescaling in floating point only proposes nonnegative rational prices.
The final comparisons use the original rationals after exact centering
and the resulting valid componentwise bounds.
