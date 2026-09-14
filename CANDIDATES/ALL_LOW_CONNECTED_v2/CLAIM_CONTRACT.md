# Claim contract — ALL-LOW-CONNECTED-001 v2

Status: **candidate**; not independently verified or promoted.

Promoted dependencies: none.

## Exact claim

Let V=F2^4 and let Omega=(V minus {0}) x F2. Let pi be any set partition of these thirty labelled tokens into C nonempty classes, with2<=C<=16. Write c_pi(a,b) for the class containing (a,b). Assume (a,0) and (a,1) belong to different classes for every nonzero a.

Form the loopless class multigraph G whose vertices are the original classes and whose edge at frequency a joins c_pi(a,0) and c_pi(a,1). Assume G is connected.

Assign one independent uniform bit e_c to each original class. For x in V put

    f_e(x)=sum_(a!=0,b in F2) e_(c_pi(a,b)) (a dot x+b mod2),
    A4(pi)=2^(-C) sum_e max_(x in V) f_e(x).

The result of a dot x+b mod2 is interpreted as the integer zero or one, and all sixteen rows x, including zero, are included.

For each nonzero z let H_z={a in V:a dot z=0}. Intersect each original class with (H_z minus {0}) x F2 and delete empty intersections, without splitting or merging surviving classes. Its score A(H_z) is the analogous expectation over the eight linear functionals on H_z, using independent uniform bits for its surviving classes. Every local row is included. Assume A(H_z)<=5 for all fifteen z.

The conclusion is A4(pi)<=171/16 for every pi satisfying these hypotheses.

## Scope

The claim includes every partition meeting the stated hypotheses, with arbitrary class sizes, frequency placements, endpoint orientations, and repeated unordered edges. It concerns the actual original local scores. Disconnected partitions and partitions with a local score greater than5 are outside this claim.

This contract states a restricted claim within S-0001; it does not assert the full S-0001 conclusion, equality of the global optimum, or a conclusion about the infinite game.
