# PREFIX_EXTENSION independent W1 deliverable v1

Status: **self-audited**, 2026-09-11. This is an immutable substantive proof-only deliverable, not a target proof, promotion, independent audit, or route closure. Its exact inputs are recorded in `SEARCH_INPUT_MANIFEST_W1_v1.md`; the initial derivation is in `SEARCH_EARLY_PROOF_W1_v1.md`. No mathematical execution, child agent, other-route material, source archive, or web source was used. No rank-three gap theorem or prior mathematical result is needed for the new proofs below. Cross-family review has not run.

## 1. Results and scope

The results proved here go beyond the supplied first-pair rank lift, raw branching recurrence, and two-pair compatibility identity:

1. An explicit family of three-class nonsharp seeds has loss exactly 1/2, below the target loss 9/16, and admits **four** outside pairs with zero loss increase. The resulting prefix has exactly two completed hyperplanes, both nonsharp, and has a fully specified completion with all fifteen restrictions nonsharp.
2. For that four-pair prefix, **every legal assignment of the fifth pair** increases loss by at least 1/8, including arbitrary use of original and fresh classes. Its complete one-pair lookahead is exactly 5/8. Thus its entire extension subtree satisfies the desired score bound, without enumerating the remaining pairs.
3. For an arbitrary seed and arbitrary legal endpoints on all eight outside frequencies, an exact extension formula needs only the seed excess-loss levels zero through three plus one saturated level four, together with eight-row outside vote counts. A slightly finer cap at five also preserves the exact minimizing rows.
4. For any prefix, all legal children at the next pair have explicit expected-loss increments computed from the old-bit forced-parity events. Fresh bits can be marginalized analytically, without replacing any old shared bits. This yields a complete finite one-pair certificate from one old-bit table.
5. Seed minimizers alone do not determine subsequent minimizing sets or the loss after four outside pairs. A concrete legal bit-slice construction proves this failure, and identifies the missing excess-loss information.

These statements do not cover all nonsharp seeds or all early endpoint patterns. The remaining global target is unresolved.

## 2. Conventions and score identity, derived directly

Fix a three-dimensional frequency subspace H of F_2^4. A seed partitions its fourteen labelled tokens into arbitrary original classes. Every class keeps its original independent fair bit; a fresh class adds one independent bit and never merges existing classes. At every assigned frequency f, its two endpoint classes u_f,v_f are distinct. Write

    I_f = 1[e_(u_f) != e_(v_f)],   r_f = e_(u_f).

The loss at a row x is the number of active assigned frequencies with x(f) != r_f. Every row is included. For a completed frequency set S, denote the minimum loss by delta_S and its expectation by L(S).

For one pair, with chi_f(x)=(-1)^(x(f)), its score contribution is

    (e_u+e_v)/2 + (e_v-e_u) chi_f(x)/2.

An active pair contributes its preferred sign unless its equation is violated. Hence the maximum signed sum is the number of active pairs minus twice the minimum loss. Each separated pair is active with probability 1/2, without requiring independence between pairs. Therefore

    A_S = 3|S|/4 - L(S).

In particular a seed has A_3=21/4-L(seed), while a complete rank-four partition has A_4=45/4-L(full). The target is L(full)>=9/16. Adding pair penalties cannot decrease their minimum at any fixed enlarged class-bit assignment; averaging over fresh bits preserves the old expectation. Thus every prefix loss is a valid lower bound for every extension.

Choose an outside frequency a. Write the sixteen rows uniquely as (y,t), where y is a functional on H and t=x(a). Then x(a+h)=t+y(h) for h in H. This is just a choice of basis for the original linear rows; it omits no row, including zero, and does not change any token's constant term.

## 3. The explicit nonsharp seed family

Let p,q be any two independent nonzero frequencies in H, put K=span{p,q}, and let z be the unique nonzero functional on H that annihilates K. Choose three distinct original class identities A,B,C. Assign

    (u_f,v_f) = (A,B) for f=p,q;
    (u_f,v_f) = (A,C) for every other nonzero f in H.

Thus A is the class of all seven b=0 tokens, B contains the two b=1 tokens at p,q, and C contains the other five b=1 tokens. This specifies a separated partition without any symmetry quotient.

When e_A=0, every active equation demands zero, and the zero functional has loss zero. When e_A=1, the four possibilities are:

| e_B | e_C | Active seed frequencies | Minimum loss | A minimizing functional |
|---:|---:|---|---:|---|
| 0 | 0 | all seven | 3 | z |
| 0 | 1 | p,q | 0 | any y with y(p)=y(q)=1 |
| 1 | 0 | the other five | 1 | z |
| 1 | 1 | none | 0 | zero |

For the lower bounds, each nonzero functional on a three-dimensional binary space is one at exactly four frequencies; the zero functional is one at none. For the five-frequency case, z's four ones avoid p,q, so it attains the largest possible four satisfied demands. For the seven-frequency case every nonzero functional attains four. The two independent equations in the two-frequency case can both be met. This proves every entry.

Consequently

    L(seed) = (3+1)/8 = 1/2,
    A_3(seed) = 21/4-1/2 = 19/4 != 81/16.

The seed is therefore nonsharp by the fixed score criterion, with no use of the external rank-three gap theorem. Its loss is still 1/16 short of the target.

### Exact two-pair obstruction with arbitrary repeated endpoint identities

Put h=p+q. For every original seed-bit assignment, some seed minimizer satisfies y(h)=0: zero works when e_A=0 or no frequency is active; the two-frequency witnesses satisfy y(p)+y(q)=0; z works in the other two cases.

Assign outside frequencies a,a+h the same ordered pair (U,V) of distinct class identities. U,V may be original or legally born fresh classes. If the pairs are active, their two demands are equal. At a seed minimizer with y(h)=0, choosing t meets both; otherwise both pairs are inactive. Thus their addition has exactly zero pointwise loss increment after adjoining the fresh bits. This refutes uniform strictly positive two-pair growth even below the target threshold, for every member of the stated seed family and every such repeated legal pair.

## 4. Four zero-growth pairs, with genuine none-sharp feasibility

Assign all four outside frequencies in the affine plane a+K the same ordered endpoint pair (A,C). Call the resulting eleven-frequency prefix P. The order of these four pairs is immaterial; for a four-pair lookahead statement the outside scan must put this affine plane first.

If e_A=e_C, all four added pairs are inactive. If e_A=0,e_C=1, a seed minimizer y=0 meets every seed demand and, with t=0, every outside demand. If e_A=1,e_C=0, the table in Section 3 gives a seed minimizer z regardless of e_B; with t=1 it meets all four outside demands because z annihilates K. Therefore

    delta_P(e)=delta_seed(e) for every original bit assignment,
    L(P)=1/2.

In particular all shorter prefixes of these four outside pairs also have loss 1/2. This is a four-pair zero-growth obstruction, not just the already known first-pair phenomenon.

Exactly two rank-three hyperplanes have all their frequencies assigned at P: H and J=span(K,a). Indeed any other three-dimensional subspace H' intersects H in a two-dimensional subspace K', and its four outside frequencies form a coset of K'. If all four lie in the assigned four-element set a+K, these cosets are equal, forcing K'=K and H'=J. The restriction to J has the same pattern as the seed: (A,B) at p,q and (A,C) at its other five frequencies. Its loss is also 1/2, so both completed restrictions are nonsharp.

This prefix is not merely formally unexcluded. A none-sharp completion exists: assign (A,C) to every remaining outside frequency. In that complete three-class partition, only p,q have endpoints (A,B). A rank-three restriction contains s in {0,1,2} of p,q. Its exact loss is respectively

    s=0: 3/4;   s=1: 5/8;   s=2: 1/2.

For s=0, only the (A,C) pair occurs, and the sole positive-loss bit case is e_A=1,e_C=0, with loss 3. For s=1, the positive-loss cases with e_A=1 are all seven active, of loss 3, and the six-frequency complement of the special frequency active, of loss 2; a nonzero functional annihilating that special frequency has four ones in the complement. For s=2, Section 3 applies. All three scores differ from 81/16. Absent class B in an s=0 restriction is simply deleted, or equivalently its two global-bit lifts cancel against the denominator; it is not split or replicated.

For clarity this completion is not a target counterexample. Its full loss is (7+5)/8=3/2 and its full score is 39/4. The rank-four nonzero functionals have eight ones; a nonzero functional annihilating p,q puts all eight in their thirteen-frequency complement. These give the two positive-loss cases 7 and 5.

## 5. A complete fifth-pair certificate for the four-pair prefix

Let b be any outside frequency not in a+K, so b=a+h_0 with h_0 outside K. Assign its ordered endpoints to any legal pair of distinct existing or fresh class identities (U,V). The following exact identity holds after adjoining the necessary fresh bits:

    delta_(P union {b})-delta_P
      = 1[e_A != e_C] 1[e_U=1,e_V=0].                 (1)

Here every symbol denotes its actual shared original/new class bit.

To prove (1), first suppose e_A=e_C. All four earlier outside pairs are inactive. A seed minimizer has two free lifts in t, so the new b demand, if active, can be met without increasing seed loss.

Now suppose e_A!=e_C. The prefix P has a unique minimizing original rank-four row, and this row evaluates b to zero:

- If e_A=0,e_C=1, the active seed frequencies are all seven or their five-frequency complement, according to e_B. They span H and all demand zero, so their only zero-loss seed functional is y=0. The four active outside pairs require t=0. Thus x(b)=0.
- If e_A=1,e_C=0,e_B=1, the five active seed frequencies have the unique minimizer z. A minimizing nonzero functional must have all four of its ones outside p,q, hence must annihilate both. The outside pairs require t=1.
- If e_A=1,e_C=0,e_B=0, every nonzero seed functional has minimum loss 3. Meeting all four outside demands forces y to annihilate K, so z is the only seed minimizer that can remain a prefix minimizer. Again t=1.

In the last two cases z(h_0)=1, so x(b)=t+z(h_0)=0. Because row costs are integers, adding one pair increases the minimum by exactly one precisely when that pair is active and demands one at this unique minimizer. If it is inactive or demands zero, the minimum is unchanged. This proves (1), including all sixteen rows.

There are exactly thirteen canonical pair choices at this prefix: six ordered distinct old-old choices, six choices involving exactly one fresh class, and one fresh-fresh choice. Equation (1) evaluates all of them without enumerating bit assignments:

| Endpoint pattern | Expected increment |
|---|---:|
| (A,C) or (C,A) | 1/4 |
| Either orientation of an old pair involving B | 1/8 |
| Any old class and one fresh class, in either order | 1/8 |
| Two distinct fresh classes | 1/8 |

For example (U,V)=(A,B) requires (e_A,e_B,e_C)=(1,0,0), of probability 1/8. With an old A or C and one fresh endpoint, fixing its required old bit and e_A!=e_C has probability 1/4, and the required fresh bit contributes 1/2. With old B or two fresh endpoints, their required values contribute probability 1/4 independently of e_A!=e_C, which has probability 1/2. The (A,C) and (C,A) choices already imply e_A!=e_C and have probability 1/4.

Therefore the exact complete one-pair lookahead from P is

    min_(legal children Q) L(Q) = 1/2+1/8 = 5/8.

Every descendant has loss at least 5/8 by pointwise monotonicity. The entire extension subtree below P therefore has

    A_4 <= 45/4-5/8 = 85/8 < 171/16.

This is a complete bounded prefix certificate for the stated family. It retains all thirteen legal choices and every old/new class identity. It is valid even without imposing any sharpness restriction on the future descendants.

## 6. Exact arbitrary-seed compression by excess levels and outside votes

Now let the seed be completely arbitrary, with r original classes; sharpness is irrelevant to this identity. At a fixed assignment of all C current original/new class bits, write its eight seed row costs as

    F_e(y),  m_e=min_y F_e(y),  g_e(y)=F_e(y)-m_e.

Let T be the h labels of the currently assigned outside frequencies a+h. For each active outside pair define its requested value of the fourth row coordinate as

    v_h(y)=r_(a+h)+y(h).

Let n_0(y),n_1(y) count the active requests for zero and one, and put p_T(y)=min(n_0(y),n_1(y)). Inactive pairs contribute no request. Minimizing over the two values of t gives the exact identity

    delta_(seed union (a+T))(e)
      = m_e + min_y [g_e(y)+p_T(y)].                  (2)

This formula minimizes over the same sixteen original rows, two above every y. It handles arbitrary sharing among all outside and seed endpoints; no pair activities are assumed independent.

If k=|T|, then 0<=p_T(y)<=floor(k/2). Choosing any seed minimizer shows that the minimum in (2) is at most floor(k/2). Therefore replacing g by min(g,floor(k/2)) preserves the value of that minimum: a changed entry becomes at least the known upper bound, while a seed minimizer supplies a value no larger than that upper bound.

For a state intended to survive all eight outside pairs, retain **the fixed cap four from the start**. The safe static value state is

    m_e and gbar_e(y)=min(g_e(y),4), for all eight y,
    together with the actual class identities and outside vote counts.

The cap cannot first be set to floor(k/2) at a short prefix and later enlarged: information already discarded at a smaller cap cannot in general be recovered. New outside pairs simply increment the appropriate n_0 or n_1 at every y where they are active. This gives an exact update of (2) throughout the extension using the fixed cap four.

For the **exact minimizing-row set**, use instead min(g,5). Values greater than four cannot minimize (2), whose minimum is at most four. This keeps all possibly minimizing excess levels 0,1,2,3,4 distinct and puts larger levels behind the sentinel five. For each minimizing y, retain the minimizing t: t=0 when n_1<n_0, t=1 when n_0<n_1, and both when the counts are equal. Capping at four preserves the value but can introduce spurious minimizing rows at the boundary, so these two claims must not be conflated.

### Exact threshold certificate

Write f_e=min_y(g_e(y)+p_T(y)). Since f_e is an integer in [0,floor(k/2)],

    f_e = sum_(j=1,...,floor(k/2)) 1[E_j(e)],

where

    E_j(e): for every y with g_e(y)<j,
            p_T(y) >= j-g_e(y).                       (3)

Indeed E_j is exactly f_e>=j. For all eight outside frequencies, only the seed layers with excess 0,1,2,3 enter (3); higher layers never need to be distinguished for the value certificate.

Let D_seed be the sum of m_e over the r original seed bits. If C classes currently exist, including every legally born class, an exact integer numerator is

    D(P) = 2^(C-r) D_seed
           + sum_(e in {0,1}^C) sum_(j=1,...,floor(k/2)) 1[E_j(e)].

Then L(P)=D(P)/2^C, and the certified pruning inequality is

    16 D(P) >= 9 * 2^C.                               (4)

The lift factor is essential. Old bits are retained as shared coordinates, and only new independent coordinates are adjoined. This compresses row-cost information, not the arbitrary labelled endpoint partition or its bit identities; no small total search size or universal success of (4) is asserted.

## 7. General one-pair lookahead without explicit fresh-bit tables

The following is a separate effective certificate for **any** pair-complete prefix P, with any current number C of classes and arbitrary frequency set. For every old-bit assignment e, let M_P(e) be its nonempty minimizing set of original rank-four rows. Fix the next frequency b, and define disjoint old-bit events

    Z_0 = {e: every x in M_P(e) has x(b)=0},
    Z_1 = {e: every x in M_P(e) has x(b)=1}.

Assignments outside Z_0 union Z_1 have minimizers of both b parities. Adding the b pair has pointwise loss increment one exactly when it is active and every old minimizer has the opposite parity to its demand. The minimum can then rise by no more than one, and integrality excludes an intermediate value.

Consequently the exact expected increments for the full canonical child list are:

| Ordered endpoints | Exact increment |
|---|---|
| Distinct old U,V | Pr(Z_0,e_U=1,e_V=0) + Pr(Z_1,e_U=0,e_V=1) |
| Old U, fresh V | (Pr(Z_0,e_U=1) + Pr(Z_1,e_U=0))/2 |
| Fresh U, old V | (Pr(Z_0,e_V=0) + Pr(Z_1,e_V=1))/2 |
| Fresh U, another fresh V | Pr(Z_0 union Z_1)/4 |

All probabilities on the right are over the original C-bit product space. The factors 1/2 and 1/4 marginalize only explicitly new independent bits. They do not assert independence of any old-bit event from any original class bit. There are C(C-1)+2C+1 values, and each is obtained from the same original-bit table.

Taking the minimum of this complete list, then adding L(P), gives exact one-pair lookahead on the unrestricted legal tree. It is not an average over children. A threshold-passing minimum proves the whole descendant subtree by monotonicity. Completed-sharp children may be omitted only when working on the none-sharp domain; excluding every child then means an empty feasible domain. On any retained finite terminal, retain its exact prefix loss or the maximum of it and another valid bound, in accordance with the corrected terminal convention.

For the family prefix of Section 4, the proof in Section 5 gives precisely

    Z_0={e_A!=e_C},   Z_1=empty.

When e_A=e_C the earlier outside pairs are inactive and the two lifts of each seed minimizer give both b parities. Thus this general table recovers the complete fifth-pair certificate directly.

## 8. Exact obstruction to retaining only seed minimizers

Near-minimizers can become minimizers after an added penalty. For an integer row-cost function with minimum m, let M_0 be its minimizing set and M_1 the set at cost m+1. Add a 0/1 penalty with zero set Z. If M_0 intersects Z, the new minimizing set is M_0 intersect Z. Otherwise the new minimum is m+1 and its minimizing set is

    M_0 union (M_1 intersect Z).

The missing M_1 information is necessary. The following construction shows a pointwise value failure after four outside pairs using an actual legal seed partition.

Take a rank-three basis p,q,r, and let the seed have fourteen distinct singleton endpoint classes. Consider two assignments of these same original class bits. In both, p,q,r are active and demand zero; all remaining frequencies are inactive and have endpoint bits (0,0), except as follows: at p+q, the first assignment has endpoint bits (0,0), while the second has (0,1), making it active with demand zero. The resulting seed row costs are

    F_0(y)=y(p)+y(q)+y(r),
    F_1(y)=y(p)+y(q)+y(r)+(y(p) xor y(q)).

Both have m=0 and the identical unique seed minimizer y=0. These are two bit slices of one fixed labelled seed partition; no original classes are merged or renamed.

Assign fresh, distinct endpoint classes at outside frequencies a,a+p,a+q,a+p+q. Give their bits the values making all four pairs active with respective demands 0,1,0,1, identically for the two old-bit slices. All these endpoint assignments are legal, with each fresh identity born once and retained.

At a fixed y, the minimized outside loss is zero if y(p)=1 and y(q)=0, and two otherwise. This follows because the four requests on K form either a constant binary function or a nonconstant affine binary function, the latter taking each value twice. Therefore the extended minimum from F_0 is one, attained at y(p)=1,y(q)=y(r)=0, while the extended minimum from F_1 is two: F_1 is at least two on that compatibility set, and the zero functional attains cost two outside it.

Already after the first two outside pairs, both losses are one but their seed-functional minimizing sets differ: for F_0 they contain y=0 and the functional (y(p),y(q),y(r))=(1,0,0); for F_1 only y=0 remains. Above y=0 both lifts incur one outside error, so retaining the original rank-four rows does not remove the discrepancy.

Thus there is no universally correct update using only the scalar seed minimum, its minimizing set, and the new outside penalties. This does not rule out keeping the full labelled seed and recomputing its omitted costs, nor does it claim that all possible compressions fail. The fixed excess-layer state in Section 6 retains exactly the type of information this example shows to be missing.

## 9. Decisive next test and self-audit

The concrete next test is to apply Sections 6 and 7 to a precisely bounded new family of four-outside-pair prefixes: determine the old-bit forced-parity events Z_0,Z_1 at each remaining frequency, evaluate the complete symbolic old/fresh endpoint list, and either certify a minimum child loss at least 9/16 or supply a legal minimizing child below it. This is a substantially stronger test than the first-pair rank lift or a raw branch count. The exact subclass proved here succeeds at the fifth pair despite a four-pair plateau. No computation is proposed by this deliverable; any later run still requires its own named source, count/runtime estimate, timeout, log/output locations, and root advance registration.

Self-audit points:

- The score normalization and all expectation denominators are proved directly, with all original rows and shared bits.
- Every complementary pair is separated; the special family uses only A,B,C until the fifth pair, where all fresh choices are explicitly covered.
- The four-pair obstruction lies below the target threshold and has an explicit all-none-sharp completion; it is not just a sharp-seed example or an infeasible target prefix.
- The fifth-pair proof quantifies over every legal child, and takes their minimum.
- Arbitrary seed class identities, disconnected or parallel edges, singleton classes, and unused local class coordinates are permitted in the general formulas.
- The value cap four and minimizing-set cap five are distinguished; a smaller temporary cap is not claimed safe for future updates.
- The integer threshold retains the correct class-birth lift and denominator.
- Completed-sharp exclusions and terminal values follow the authorized correction exactly.
- The obstruction concerns a specified insufficient summary, not the target conjecture or every compression.
- No target proof, independent audit, source promotion, route closure, or execution evidence is claimed.
