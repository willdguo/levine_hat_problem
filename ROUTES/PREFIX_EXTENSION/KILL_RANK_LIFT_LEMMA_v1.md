# PREFIX_EXTENSION rank-lift and two-pair lemma v1

Status: self-audited supplementary derivation, 2026-09-11. This supplements but does not modify the immutable `KILL_DELIVERABLE_v1.md`. Exact same input allowlist; no mathematical execution or additional source was used. No target resolution or independent-wave credit.

## First outside pair can never raise loss

Fix the rank-three seed frequency space H in F_2^4 and its fully assigned seed pairs. Let a lie outside H. For any fixed original/new class-bit assignment, and for any linear functional y on H, exactly two rows x extend y; their evaluations on a are opposite. Therefore one can choose an extension satisfying the active a demand, if there is one, without changing any seed mismatch cost. It follows pointwise that

    delta_(H_nonzero union {a})(e) = delta_(H_nonzero)(e).

This holds for every legal assignment of the new pair's endpoint classes, whether old, shared elsewhere, or fresh. Averaging over all current class bits gives the same equality. Consequently every child after the first whole outside pair has exactly the initial seed loss, and one-pair lookahead at the seed has zero improvement. Class births do not change this statement. This is stronger than mere prefix monotonicity and is a proved obstruction to expecting immediate pruning growth.

## Exact contribution of the second outside pair

Let a,b be distinct frequencies outside H and put h=a+b, a nonzero member of H. Let F_e(y) be the mismatch cost on the seed at row-functional y on H; let

    m(e)=min_y F_e(y),
    M(e)={y:F_e(y)=m(e)}.

Let I_a,I_b denote the two outside activity indicators. When an outside pair is active, its desired parity is r_a=e_(u_a) or r_b=e_(u_b), in the convention of the main deliverable. All variables are the original class coordinates, including any shared endpoints.

If at most one outside pair is active, its demand can be satisfied at no seed cost, so delta=m(e). If both are active, then for a fixed y the two outside demands can both be met exactly when

    y(h) = r_a + r_b  (mod 2).

If this equality fails, either extension of y violates exactly one outside demand; if it holds, one extension violates neither. Thus the exact formula is

    delta_(H_nonzero union {a,b})(e)
       = min_y [ F_e(y) + 1[y(h) != r_a+r_b] ]

when both pairs are active. Since all costs are integral and the added term is at most one,

    delta_(H_nonzero union {a,b})(e) - m(e)
       = 1[I_a=I_b=1]
           * 1[ every y in M(e) satisfies y(h) != r_a+r_b ].

Indeed if a seed minimizer has the required parity, the increment is zero. Otherwise every seed minimizer incurs one, and a nonminimizing seed row already costs at least m+1, so the new minimum is exactly m+1.

Taking expectation gives an exact two-pair lookahead increment as the probability of this displayed event. Any evaluation or lower bound must preserve the original shared class bits. In particular there is no universal justification for assigning probability 1/4 to simultaneous activity, or probability 1/2 to the final parity event independently.

## Decisive bounded next test, sharpened

For a stated family of nonsharp seeds, certify the set of parities attained by M(e) at each h for every original seed-bit assignment, then minimize the displayed exact event probability over the complete legal canonical assignments of the first two outside pairs. This directly tests whether two-pair lookahead yields any uniform positive increment; one-pair lookahead provably cannot. A fully specified assignment achieving zero increment would be an exact obstruction to that proposed uniform increment, not a refutation of the target.
