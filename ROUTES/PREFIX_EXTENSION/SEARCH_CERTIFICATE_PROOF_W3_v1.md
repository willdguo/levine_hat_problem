# W3 exact nine-seed certificate soundness proof

Status: self-audited paper proof of the proposed finite certificate method. This proves a conditional implication from a completed, reconciled run; it does not assert that the run has completed or that its residual is empty.

## Domain and score law

Use the literal ordered M1–M6,N3,N7,U seeds in the W3 early derivation at H={1,...,7}. Canonicalize only the class names by first token appearance. An extension keeps every seed equality and inequality and separates all fifteen complementary pairs. Other hyperplanes may be sharp.

For a pair with distinct endpoint classes u,v and chi_a(x)=(-1)^(a dot x), its score is

`(e_u+e_v)/2 + (e_v-e_u)chi_a(x)/2`.

Write I_a=1[e_u!=e_v]. If active, the signed term prefers exactly a dot x=e_u. Thus for any fully assigned frequency set S,

`max_x sum_(a in S) (e_v-e_u)chi_a(x)=sum_(a in S) I_a-2 delta_S(e)`,

where delta_S is the minimum number of violated active equations on all sixteen original rows. Each separated pair has E I_a=1/2 and E(e_u+e_v)=1. Linearity, without pair independence, yields

`A_S=3|S|/4-E delta_S`.

For all fifteen pairs, `A4=45/4-E delta`. Therefore the exact target is E delta>=9/16.

## Safe complement pairing and table law

For a current partition with u born classes, every one of its original 2^u assignments lies in exactly one pair {e,1-e} with representative e_0=0. At a fixed representative, each assigned frequency contributes ternary digit zero if inactive, one if active with e_tail=0, or two if active with e_tail=1. Unassigned frequencies have digit zero. The resulting code lies in [0,3^15).

For each code and each row x, let c_x be its mismatch cost and k the active-frequency count. Complementing all class bits keeps activity and reverses every active demand, hence gives mismatch cost k-c_x at the **same** row. Consequently

`min_x c_x + min_x(k-c_x)=min_x c_x+k-max_x c_x`.

The geometry table stores exactly this number by literal evaluation at x=0,...,15. Summing its entry over all 2^(u-1) representative assignments equals the full original-bit numerator D. The two summands need not be equal. No component bit has been discarded, no endpoint bit has been randomized again, and no local plane receives a new copy of a global bit.

At a class birth, the new independent coordinate doubles the representative cube. Before adding its new pair, copying the existing pattern into the second half is exact because the old pattern does not depend on that bit. Two class births require two such doublings. At each pair addition only its previously zero ternary digit is added; undoing the pair subtracts that exact contribution. Induction down the tree proves that every stored pattern is the code of its actual assigned prefix and actual bit representative. All possible current classes through 23 are admitted.

## Monotone pruning

For any legal descendant Q of P, retain the old class coordinates and adjoin only genuinely new independent bits. At each enlarged assignment and every row, Q's mismatch count is P's plus nonnegative new terms. Its minimum is therefore at least P's minimum. Averaging the newly adjoined coordinates leaves P's expectation unchanged. Hence

`L(Q)>=L(P)=D(P)/2^u`.

Every node satisfying `16D(P)>=9*2^u` certifies all its descendants, including equality. Every unsafe full leaf is retained. Since other sharp planes are neither tested for pruning nor removed, this implication has no dependence on a selected-sharp theorem or on the catalogue's completeness.

## Complete canonical branching

At a boundary with u classes, assign the next pair's first endpoint any label 0,...,u. Label u is a birth. If the first endpoint is old, the second can use any label 0,...,u except the first; if the first endpoint is fresh u, the second can use any old label 0,...,u-1 or the fresh label u+1. This gives exactly u(u-1),2u,1 children with zero,one,two new classes respectively.

Every full extension has a unique path: old seed classes have fixed names; every other final class is named at its first scanned token. At each token the final equivalence relation forces exactly the indicated old or fresh choice. Conversely every path defines a separated partition, and differing paths cannot become equal by a later merger because mergers never occur. The underlying extension conflict graph is K_r disjoint 8K_2, with no further conflicts.

Thus F_m(u,C), the number of remaining m-pair completions to class count C, has initial condition F_0(u,C)=1[u=C] and recurrence

`F_m(u,C)=u(u-1)F_(m-1)(u,C)+2uF_(m-1)(u+1,C)+F_(m-1)(u+2,C)`.

The independent chromatic count follows because a labelled q-coloring of K_r disjoint 8K_2 has `(q)_r[q(q-1)]^8` possibilities. Inclusion-exclusion restricts to surjective C-colorings, and division by C! removes color names. This yields the runner's exact alternating formula for F_8(r,C).

## Accounted descendants and residuals

The safe prefixes of a traversal form an antichain. Each charges exactly F_(8-j)(u,C) descendants of each final class count. No charged descendant can be charged at another safe prefix or at a terminal leaf because its unique path ends at the first safe node. Every retained unsafe depth-eight node charges exactly one. On complete traversal these disjoint sets exhaust the original domain, proving safe+unsafe=F_8(r,C) for each seed and each C, not merely in aggregate.

A capped run accounts only its finished safe subtrees and unsafe leaves. They remain pairwise disjoint and contained in the complete domain, so pending=F_8-safe-unsafe is its exact remaining count. That equation does not certify pending objects safe. A complete source status is accepted only if pending vanishes for all classes and seeds; a zero-unsafe theorem additionally requires every unsafe count zero.

For the restricted C>=10 run, a prefix with u+2(8-j)<10 has no relevant descendant and may be removed before evaluating its loss. Safe counts, unsafe counts and independent totals are all restricted to C>=10. This proves precisely that range and says nothing about lower classes. The original global C is unchanged by all later symmetry transports.

If unsafe leaves occur, comparing every full canonical tuple retains the minimum for each completed seed tree. Comparing those minima gives the smallest tuple across all completed trees. This is the true smallest residual only when every scoped seed tree completes. A direct original-score calculation and all fifteen local scores accompany any residual, allowing its target hypotheses to be checked. Counts or direct witness verification failing at any stage make the run inconclusive.

## Exact implication to the high-local branch

Suppose all nine unrestricted seed runs complete and have zero unsafe. Then each of their fixed-seed extension statements is proved independently of the W5 completeness theorem. To transport to an arbitrary hyperplane, extend a chosen GL(3,2) map to an ambient GL(4,2) map by an outside basis vector. Its transpose permutes all sixteen rows. Class renaming permutes the full fair-bit cube.

Each W5 local swap mask is an evaluation mask plus optionally the all-seven mask. Extend its evaluation functional to an ambient row translation, and if required reverse all fifteen global pairs. Their local restriction performs the required local action. Global reversal satisfies delta_reversed(e)=delta_original(1-e), so it preserves expected loss. This uses a single global transformation; it does not assert arbitrary XOR-zero reversal in rank four. The outside endpoint changes cause no restriction because every outside assignment was included in each fixed-seed theorem.

W5's separate completeness theorem says every nonsharp rank-three partition with score above five lies in one of the nine transported local orbits. Thus, **conditional on that inherited completeness statement at its actual audit status**, a none-sharp global partition with at least one above-five local restriction is covered. A completed C>=10 run gives the same implication only when the original global class count is at least ten.

The complementary branch has every local score at most five. Its elementary incidence bound is A4<=75/7, leaving a gap 3/112 above 171/16. Neither a nine-seed run nor a catalogue orbit statement covers that branch. Its resolution is a separate obligation, retained explicitly rather than folded into a successful finite-subdomain verdict.
