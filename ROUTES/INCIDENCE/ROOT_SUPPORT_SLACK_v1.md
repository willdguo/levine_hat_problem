# Root support-based incidence slack v1

Status: **self-audited**. This is a new analytic candidate mechanism, not an INCIDENCE worker input until an explicit later brief authorizes it. No computational run or claim promotion. The exact target remains unresolved.

For a fixed original class-bit state e, let D_e be its crossing-frequency set and f_e(x) its global selected score. Let r_e=max f_e-min f_e; on each planeH use f_H,e and its range r_H,e. Complementing all original class bits gives f_e+f_complement=15 and f_H,e+f_H,complement=7 at every row. Therefore for the shared-state incidence loss Delta,

    Delta(e)+Delta(complement e)=sum_H r_H,e -7 r_e.

If D_e is not contained in any affine set Q_z={a:a dot z=1}, choose global maximum/minimum rows x+,x- and put z=x++x-. Nonempty D_e makes the Fourier sum nonconstant by character orthogonality, so r_e>0 and z!=0. For everyH, r_H,e>=f_H,e(x+)-f_H,e(x-). Their differences sum to7r_e. For H_z=z-perp, that difference is zero, because all its frequency evaluations agree at the two rows. Moreover D_e intersects H_z by the assumed failure of affine containment. Its local Fourier polynomial has a nonzero coefficient and hence is nonconstant, so its integer-valued selected score has r_Hz,e>=1. Thus

    Delta(e)+Delta(complement e)>=1

whenever D_e is not contained in any Q_z. All other states retain nonnegative loss. Averaging under the complete original product law proves

    E Delta >= (1/2) Pr[D_e is not contained in any Q_z].                 (SS1)

This uses no orientation averaging beyond the exact paired original states. Containment may depend on the graph only; the lower bound holds for every actual orientation.

Let r_H be the binary graphic cut rank of the frequency-H subgraph, retaining all global class vertices, including locally isolated ones. The event D_e subset Q_z is exactly that e is constant on every component of that subgraph. It has probability2^(-r_Hz). Union bound and(SS1) consequently give the explicit universal sufficient bound

    E Delta >= (1/2) max(0,1-sum_H 2^(-r_H)).                            (SS2)

All graph ranks here concern actual induced edges, not independent local random choices. If all local scores are at most5 and sum_H2^(-r_H)<=5/8, then D>=15/32 and EDelta>=3/16, totaling21/32; these explicit hypotheses imply the target. Separately, if C<=5 and every local score<=5, integrality2^C A4 in Z plus7A4<=75 gives A4<=171/16 (at C5, floor(32*75/7)=342; smaller dyadic denominators also satisfy the bound).

The condition every local score<=5 is NOT known from the current local classification. W3 classified cycle-rank<=2 only at threshold161/32, while its beta1 envelope321/64 exceeds5. W4 classifies cycle-rank>=3 at threshold>5. Combining these without checking5<score<161/32 would be a threshold mismatch. These are conditional lemmas only.

Next decisive test: establish or refute a useful uniform lower bound for the probability in(SS1) over actual fifteen-frequency class graphs, or combine(SS2) with a proved complete local near-score classification. A suggested auxiliary threshold3/8 is unproved and is not a premise. It would provide EDelta>=3/16 but still require local score control. Exact smallest violating graphs, if any, would help refine the probability mechanism. No claim that this graph-only bound is equivalent to, or sufficient for, the full target has been made.
