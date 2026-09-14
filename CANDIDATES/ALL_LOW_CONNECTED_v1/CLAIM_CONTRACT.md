# Claim contract — ALL-LOW-CONNECTED-001 v1

Status: **candidate**. Author: the same INCIDENCE W6 worker; zero additional independent credit. This contract is fixed to S-0001 and does not modify that statement.

Promoted dependencies: none. Every mathematical ingredient used by this claim is proved inside CANDIDATE_PROOF.md; the exact S-0001 definitions and the stated hypotheses are the starting objects, not an imported theorem.

## Exact claim

Let V=F2^4 and let Omega=(V minus {0}) x F2. Let pi be any set partition of these thirty labelled tokens into C nonempty classes, with2<=C<=16. Assume the two tokens (a,0),(a,1) belong to different classes for every nonzero a. Form the loopless class multigraph G whose vertices are the original classes and whose edge at frequency a joins the classes of (a,0) and (a,1). Assume G is connected.

Assign one independent uniform bit e_c to each original class. For x in V put

    f_e(x)=sum_(a!=0,b in F2) e_(c_pi(a,b)) (a dot x+b mod2),
    A4(pi)=2^(-C) sum_e max_(x in V) f_e(x).

For each nonzero z let H_z={a in V:a dot z=0}. Intersect each original class with (H_z minus {0}) x F2 and delete empty intersections, without splitting or merging surviving classes. Its score A(H_z) is the analogous expectation over the eight linear functionals on H_z; every local row is included. Assume A(H_z)<=5 for all fifteen z.

The claimed conclusion is A4(pi)<=171/16 for every such pi.

## Scope and exclusions

The claim permits every frequency placement, orientation of token endpoints, class size, repeated unordered edge, degree, cut vertex, bridge, absent local class and local component. Global connectedness is a hypothesis; disconnected partitions are not included by this contract. No component-averaging premise or preservation of local score bounds under a graph operation is asserted.

The local ceiling5 is a hypothesis on the actual original local scores. No graph-rank histogram is substituted for those scores. No sharp-catalog or rank-three gap theorem is required as a premise. The contract makes no claim about the separate high-local-score branch, the universal S-0001 none-sharp target, equality of the global optimum, or the infinite-game bound.

## Proof object and acceptance condition

CANDIDATE_PROOF.md is to contain every mathematical ingredient used: original shared-bit incidence and paired loss, support-event estimates, finite graph bounds, actual-class numerator rounding, and exhaustive final coverage of all C and graph multiplicities within this contract. INPUT_MANIFEST.md records exact sources; RECONSTRUCTION_BRIEF.md supplies at most three generic one-sentence hints for a later independent reconstruction.

Acceptance requires checking the proof's universal label coverage, exact original state law, every affine-space intersection and quotient argument, all graph edge-count and bridge cases, integer inequalities with their strict thresholds, and exhaustive case coverage. No finite computation, same-author check, route provenance or admitted weaker status constitutes independent verification or promotion.
