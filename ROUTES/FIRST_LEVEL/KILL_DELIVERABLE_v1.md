# FIRST_LEVEL preparatory kill deliverable — v1

Frozen initial deliverable. Do not revise this version; record any correction in a later version.

## Status and exact scope

All mathematical claims below have campaign status **self-audited**. The proofs are supplied for checking; no verifier-backed, independently audited, or promoted status is claimed. This preparatory worker earns zero independent-wave credits and cannot close the route. Cross-family review has not run.

The first-level formulation is exact when its coefficients come from a common row-valued function. A concrete, fully admissible none-sharp partition disproves the proposed simplification that one may replace this common function by fifteen independently realizable Boolean character outputs without changing the optimum. It does not refute S-0001. FIRST_LEVEL remains open: the exact formulation is a reformulation, and an adequate weaker feasible set has not been proved.

## Actual inputs

Only the following supplied files were read: STATEMENT.md (S-0001), ROUTES/FIRST_LEVEL/KILL_BRIEF_v1.md, and the three route-local snapshots BASELINE_AUDIT_AC0001.md, BASELINE_FAILED_F0001.md, BASELINE_PROVED_P0001.md. Their hashes appear in KILL_INPUT_MANIFEST_v1.md. The only other artifacts consulted or developed were this worker's KILL_INPUT_MANIFEST_v1.md and KILL_WORKING_v1.md. No other route, campaign record, source PDF, external source, executable mathematical computation, or subagent was used. The admitted source case reductions and rank-three gap theorem are not needed for the claims proved here; the literal definition of sharpness in S-0001 is sufficient.

## Claim FL-K1: exact normalization and common-output formulation

Fix any partition pi of the thirty tokens with C classes. Let

    epsilon_c = 2 e_c - 1,
    p_b(a) = c_pi(a,b),
    n_c = number of tokens in class c,
    chi_a(x) = (-1)^(a dot x),       chi_0(x)=1.

All input signs epsilon_c are independent and uniform. Since

    L_(a,b)(x) = (1 - (-1)^b chi_a(x))/2,

expansion gives the identity, for every epsilon and every x,

    sum_(a!=0,b) e_(p_b(a)) L_(a,b)(x)
      = 15/2 + (1/4) sum_c n_c epsilon_c
        + (1/4) sum_(a!=0)
                (epsilon_(p_1(a))-epsilon_(p_0(a))) chi_a(x).       (1)

Indeed the unsigned constant is 30/4, the epsilon-only term counts every token once, the chi-only terms cancel between b=0 and b=1, and their epsilon-weighted terms have the displayed signs. The middle term in (1) is independent of x and has expectation zero. Therefore

    A_4(pi) = 15/2 + (1/4) E max_(x in F_2^4)
                   sum_(a!=0) (epsilon_(p_1(a))-epsilon_(p_0(a))) chi_a(x).
                                                                    (2)

For a function f:{-1,1}^C -> F_2^4 define its fifteen character outputs and their degree-one coefficients by

    g_a(epsilon)=chi_a(f(epsilon)),
    beta_(a,c)=E epsilon_c g_a(epsilon).

Every choice of f has expected objective no larger than the pointwise maximum in (2). Conversely, on the finite input cube, choose for each epsilon any maximizing row x, including row zero when appropriate. This defines a function attaining that expectation. Hence exactly

    A_4(pi) = 15/2 + (1/4) max_f
                   sum_(a!=0) [beta_(a,p_1(a))-beta_(a,p_0(a))].       (3)

No independence between plane restrictions was used. The formula holds with arbitrary class identifications, including unseparated pairs; an unseparated pair simply contributes zero to its displayed difference.

In this normalization S-0001 asks, for its specified pi, for the bound

    max_f sum_a [beta_(a,p_1(a))-beta_(a,p_0(a))] <= 51/4,             (4)

because 4(171/16-15/2)=51/4. A coefficient bound of 171/16 itself would have the wrong normalization.

## Claim FL-K2: the exact common-output condition and an exact convex relaxation

For a deterministic output map the following pointwise equations hold:

    g_0=1,    g_a in {-1,1},    g_a g_b=g_(a+b) for every a,b.        (5)

Conversely, any collection of Boolean functions satisfying (5) comes from a unique f. At each input epsilon choose the four bits of f by the values of g at a fixed frequency basis. Iterating the product law recovers every g_a as chi_a(f). Thus separate Boolean realizability of the fifteen g_a omits a real constraint.

There is also an exact linear relaxation of the pointwise code constraint. For every input epsilon allow real numbers mu_a(epsilon), including mu_0=1, satisfying

    p_x(epsilon) = (1/16) sum_(a in F_2^4) mu_a(epsilon) chi_a(x) >= 0
                  for all x in F_2^4.                              (6)

Character orthogonality gives sum_x p_x=1 and

    mu_a(epsilon)=sum_x p_x(epsilon) chi_a(x).

Consequently (6) describes precisely the convex hull of the sixteen vectors of character values of a row label. Replace beta_(a,c) in (3) by E epsilon_c mu_a(epsilon). Maximizing the resulting linear functional over (6) gives exactly the same value as (3): separately at each epsilon a linear functional over the simplex of p_x is maximized at a deterministic row. This argument proves both inclusion directions and the equality of optima.

This exact relaxation still has a condition for every input state. Its existence is not a bound or a reduction in difficulty. The projected first-level feasible polytope is obtained by eliminating the mu or p variables; no short adequate description of that projection is claimed here. Replacing the pointwise product law by equations obtained by multiplying or comparing degree-one coefficients is not justified: multiplication of Boolean functions mixes all input Fourier degrees.

## Claim FL-K3: complete first-level check for one and two input signs

Write v(x)=(chi_a(x))_(a!=0), and let

    D = { (v(u)-v(v))/2 : u,v in F_2^4 }.

For one input sign, put u=f(+1) and v=f(-1). Directly,

    (beta_(a,1))_a = (v(u)-v(v))/2 in D.                             (7)

Conversely every element of D is realized this way. If u=v the vector is zero. Otherwise its nonzero coordinates are precisely the eight frequencies satisfying a dot (u+v)=1; every such coordinate is +1 or -1. Thus even the C=1 first-level outputs cannot be chosen independently. A physical one-class partition is unseparated and has A_4=15/2, as follows either from (1) or because each row has fifteen ones.

For two input signs let

    u=f(+,+), v=f(+,-), w=f(-,+), z=f(-,-),
    B_1=(beta_(a,1))_a, B_2=(beta_(a,2))_a.

The four equally likely inputs yield

    B_1 = [v(u)+v(v)-v(w)-v(z)]/4,
    B_2 = [v(u)-v(v)+v(w)-v(z)]/4,

and therefore

    B_1+B_2 = [v(u)-v(z)]/2 in D,
    B_1-B_2 = [v(v)-v(w)]/2 in D.                                  (8)

The converse holds: the two choices of ordered output pairs in (8) are independent and specify f at four distinct input states. Hence (8) is an exact characterization of the deterministic C=2 first-level arrays. Their convex hull is characterized by the two independent requirements B_1+B_2 in conv(D) and B_1-B_2 in conv(D). Convexification remains exact for any linear objective.

Now suppose pi is separated and has exactly two classes. There are signs s_a in {-1,1} such that

    epsilon_(p_1(a))-epsilon_(p_0(a)) = s_a (epsilon_1-epsilon_2).

Set H_s(x)=sum_(a!=0) s_a chi_a(x). Formula (8), or direct conditioning on the four sign inputs, proves

    max_f sum_a s_a(beta_(a,1)-beta_(a,2))
       = [max_x H_s(x)-min_x H_s(x)]/2,

    A_4(pi)=15/2+[max_x H_s(x)-min_x H_s(x)]/8.                     (9)

For any distinct x,y, exactly eight nonzero frequencies have chi_a(x) != chi_a(y). Thus H_s(x)-H_s(y) is a sum of eight numbers each of absolute value two, so its absolute value is at most sixteen. Equation (9) gives

    A_4(pi) <= 19/2.                                               (10)

The identical argument in rank three uses seven nonzero frequencies and four changed characters. Its constant is 7/2 and its maximum character range is eight. Hence every separated two-class rank-three restriction has

    A_3 <= 7/2+8/8 = 9/2 < 81/16.                                 (11)

All complementary pairs remain separated on restriction, so both classes survive. Every separated two-class partition in dimension four consequently satisfies all fifteen nonsharp hypotheses of S-0001. Equations (10)-(11) are special-class bounds only.

## Claim FL-K4: explicit obstruction to independent character-output relaxation

Specify a partition pi_* completely as follows:

    class 0 = { (a,0) : a in F_2^4, a != 0 },
    class 1 = { (a,1) : a in F_2^4, a != 0 }.

This uses all thirty labelled tokens and separates every complementary pair. On any of the fifteen hyperplanes its induced classes are the seven b=0 tokens and seven b=1 tokens, with the same original two class identities.

An exact direct score table is

| (e_0,e_1) | maximum row score in rank four | maximum row score in rank three |
|---|---:|---:|
| (0,0) | 0 | 0 |
| (1,0) | 8 | 4 |
| (0,1) | 15 | 7 |
| (1,1) | 15 | 7 |

For e=(1,0), every nonzero row evaluates to one on exactly half of all frequencies, while row zero gives zero. For e=(0,1), row zero gives one at every nonzero frequency. For e=(1,1), each complementary pair sums to one. These facts prove every entry, including the maximum over all rows. Thus

    A_4(pi_*) = (0+8+15+15)/4 = 19/2,
    A_3(pi_*|H_z) = (0+4+7+7)/4 = 9/2 for every nonzero z.

This verifies every target hypothesis and the exact score, which is below 171/16.

Consider the specified auxiliary claim:

> For a fixed partition, formula (3) retains its exact value when the fifteen character outputs g_a are allowed to be arbitrary, separately realizable Boolean functions on the same independent-sign cube.

This auxiliary claim is false. Let epsilon_1 denote the sign of class 1 and epsilon_2 the sign of class 0; all endpoint differences are then epsilon_1-epsilon_2. Choose every one of the fifteen relaxed Boolean functions to equal h, where

| (epsilon_1,epsilon_2) | h |
|---|---:|
| (+,+) | +1 |
| (+,-) | +1 |
| (-,+) | -1 |
| (-,-) | +1 |

For each a this is a genuine Boolean function with

    beta_(a,1)=1/2,    beta_(a,2)=-1/2,
    E (epsilon_1-epsilon_2) h = 1.

The value one is the exact scalar maximum, since E |epsilon_1-epsilon_2|=1. Therefore the independent-character relaxation has exact centered objective fifteen and exact total value

    15/2+15/4 = 45/4.

The actual centered objective is eight by (9) with H_s(0)=15 and H_s(x)=-1 for x!=0, giving the actual 19/2. The relaxation gap is exactly 45/4-19/2=7/4, and the relaxed value exceeds the target threshold by 45/4-171/16=9/16.

The failure is explicitly the common-output constraint. Choose independent nonzero frequencies a,b and their nonzero sum a+b. At input (-,+), the relaxed assignment gives g_a=g_b=g_(a+b)=-1, whereas g_a g_b=+1. It violates (5). It also violates (8), since B_1-B_2 would have all fifteen coordinates equal to one; every nonzero member of D has exactly eight nonzero coordinates. This example passes scalar Boolean realizability and the scalar Bessel inequalities sum_c beta_(a,c)^2<=1, but is globally impossible.

Only the stated auxiliary equivalence and any bound derived by this independent-character relaxation are obstructed. The partition is not a target counterexample, the exact common-output formulation survives, and no route-closing obstruction is claimed.

## Claim FL-K5: endpoint optimization and the none-sharp restriction

There is an exact first-level range formula for the optimum over all separated partitions, without the none-sharp restriction. Use a fixed cube of thirty independent signs, and permit endpoint labels p_0(a),p_1(a) in {1,...,30}, with p_0(a)!=p_1(a). Labels may be unused. Deleting unused labels gives an actual separated token partition with at most thirty nonempty classes. Conversely every such partition is represented this way after naming its classes.

Unused independent signs do not change the value of the pointwise row maximum in (2). Allowing f to depend on them also cannot improve the pointwise maximum, so the exact formula applies with all thirty signs. Both endpoint assignments and row functions range over finite sets, allowing their two maxima to commute. For fixed f the endpoint choices at distinct frequencies are independent. The best difference is the row range

    max_c beta_(a,c)-min_c beta_(a,c).

When the range is zero choose any two distinct labels; thus complementary separation imposes no additional loss in this unrestricted endpoint maximization. Exactly,

    max_(pi all separated) A_4(pi)
       = 15/2+(1/4) max_(f:{-1,1}^30 -> F_2^4)
           sum_(a!=0) [max_c beta_(a,c)-min_c beta_(a,c)].           (12)

Equation (12) neither presumes class labels are all used nor drops any physical partition. Removal of unused labels occurs only after the endpoint assignment is specified and preserves the score.

For the target subcase, however, the endpoint assignment must additionally produce a nonsharp partition on every hyperplane. This is a condition on the common class identities across frequencies. Formula (3) remains exact for each target partition. The maximum over endpoint assignments satisfying those fifteen conditions is also exact. Dropping those conditions and using the independent row ranges in (12) is an upper relaxation, not an asserted equivalence with the none-sharp optimum. No coefficient inequality at level 51/4 is proved by commuting the finite maxima.

## Decisive next test and what remains open

A proposed projected first-level feasible set should first face the following exact two-class test. For every real vector t=(t_a) indexed by the fifteen nonzero frequencies, the exact centered support function in the difference direction is

    max_(common-output f) sum_a t_a(beta_(a,1)-beta_(a,2))
      = (1/2)[max_x sum_a t_a chi_a(x)-min_x sum_a t_a chi_a(x)].    (13)

This follows from (8), and the analogous formula for the sum direction is identical and independent. In particular all t_a=1 gives exactly eight, not fifteen. Any proposed exact first-level characterization admitting the explicit FL-K4 array fails immediately. Any upper relaxation admitting it cannot prove the target bound even on pi_* using its unmodified relaxed objective. Recovering (13) for both independent directions is a complete C=2 projected-convex-hull check; passing it gives no conclusion for C>=3.

The useful next mathematical task is to propose and prove a common-output-compatible projected constraint for arbitrary C, then establish that it contains every original f and handles the shared endpoint assignments. It must pass (13), and its application to the target must either retain the fifteen nonsharp conditions or explicitly prove the stronger unrestricted all-separated inequality. A conjectured inequality at 51/4 is still the main gap, not a proved reduction in difficulty.

This deliverable leaves S-0001 unresolved. Failure of the independent-character relaxation is a method-specific obstruction, and inability here to establish a stronger coefficient inequality is inconclusive about the remaining FIRST_LEVEL family.
