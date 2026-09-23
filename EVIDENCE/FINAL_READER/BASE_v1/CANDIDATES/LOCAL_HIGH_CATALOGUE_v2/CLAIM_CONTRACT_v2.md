# Local high catalogue — claim contract v2

Claim identifier: **LHC-1**. Mathematical status: **candidate**.

## Exact domain and objective

Let F=F_2^3, with vectors encoded as 0,...,7 in low-bit-first order. All additions of vectors or bits below are modulo two. The token set is (F\{0}) times F_2, containing fourteen distinct labelled tokens (a,b). A partition rho is an arbitrary partition of these tokens into C nonempty classes; class map c(a,b) records its classes. Separation is the condition c(a,0)!=c(a,1) for each a=1,...,7. Thus 2<=C<=14. There are no other restrictions on the partition.

Each class v has one independent fair bit e_v, shared by all its tokens. For every row x in F, including zero, let L_(a,b)(x) be the integer zero or one equal to a dot x+b modulo two. Define

    A3(rho)=2^(-C) sum_(e in {0,1}^C) max_(x in F)
                 sum_(a=1,...,7; b=0,1) e_(c(a,b)) L_(a,b)(x).

All class assignments, including zero, are included. Scores are exact rational numbers. The score 81/16 defines sharpness literally.

Canonical token order is (1,0),(1,1),...,(7,0),(7,1). Canonicalization means replacing actual class names by 0,1,... at their first appearance in this order. Equality of canonical fourteen-entry tuples is equality of the labelled partitions up to class names.

## Exact equivalence actions

For q in {0,...,127}, q_a is bit a-1. Put H={q: XOR_(a:q_a=1) a=0}; equivalently

    H={0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127}.

For M in GL(3,2), the action with mask q is c'(Ma,b)=c(a,b+q_a). Linear transport leaves the constant b unchanged except for the explicitly stated mask. Equivalence means these actions for M in GL(3,2), q in H, and arbitrary bijective class renaming. The entire partition is transformed at once. The claim includes that these actions preserve A3.

An ordered pair uv denotes exactly (c(a,0),c(a,1))=(u,v). These pairs must not be sorted.

## Universally quantified classification

For **every** separated partition rho in the stated domain, 5<A3(rho)<81/16 if and only if rho is equivalent to exactly one seed in the following table. All nine displayed seeds attain their stated exact original scores, and their equivalence orbits are pairwise disjoint with the stated numbers of distinct canonical tuples at fixed frequency labels and constants.

| Seed | Ordered endpoint pairs at frequencies 1,...,7 | Exact score | Orbit size |
|---|---|---|---:|
| M1 | (01,01,02,03,04,31,41) | 161/32 | 1344 |
| M2 | (01,01,02,03,13,43,23) | 161/32 | 2688 |
| M3 | (01,01,02,03,31,41,04) | 161/32 | 1344 |
| M4 | (01,01,23,02,12,13,42) | 161/32 | 2688 |
| M5 | (01,02,03,04,12,24,34) | 161/32 | 2688 |
| M6 | (01,02,12,03,13,24,04) | 161/32 | 2688 |
| N3 | (01,02,03,04,14,24,35) | 161/32 | 1344 |
| N7 | (01,02,35,04,14,24,03) | 161/32 | 1344 |
| U | (01,02,12,03,14,15,06) | 321/64 | 1344 |

The stronger submitted assertion is that every separated rho with A3>5 lies either in this nine-orbit union or in exactly one of the following five orbits, each of score 81/16:

| Ordered representative | Orbit size |
|---|---:|
| (01,01,02,03,13,13,03) | 672 |
| (01,01,23,02,12,13,03) | 1344 |
| (01,01,23,04,14,14,04) | 112 |
| (01,02,03,04,14,24,34) | 448 |
| (01,02,03,04,14,24,54) | 1344 |

Thus the whole score-above-five universe contains precisely 21392 canonical tuples: 3920 at 81/16, 16128 at 161/32 and 1344 at 321/64. The nonsharp union contains 17472. The fourteen orbits are pairwise disjoint, and no other score above five occurs. In particular, the claim includes that no separated partition has A3>81/16.

The sharp union must also equal the following literal catalogue. Its five templates are

    T0=(01,01,23,02,12,13,03), T1=(01,01,02,03,13,13,03),
    T2=(01,01,23,04,14,14,04), T3=(01,02,03,04,14,24,34),
    T4=(01,02,03,04,14,24,45).

For T0,T1,T2 the allowed masks are exactly q with par(q&75)=par(q&51)=0. For T3 they are exactly q with par(q&75)=par(q&45)=par(q&30)=0. For T4 they are exactly q with par(q&75)=1 and par(q&45)=par(q&30)=0. Here par is parity of set bits and & is bitwise AND. Each template's catalogue set consists of its allowed endpoint-mask images followed by every GL frequency transport and class canonicalization. These five sets are disjoint, have respective cardinalities 1344,672,112,448,1344, and their union equals the entire score-81/16 set. The template-specific masks are part of this catalogue definition.

## Required final result

The result must establish both directions of the universal classification, the stated seed attainments and scores, the score preservation of the specified equivalence actions, all orbit cardinalities and disjointness, and equality with the literal sharp catalogue. It must cover every partition in the domain without adding a hypothesis.

Retain the canonical fourteen-token tuple, exact rational score and orbit identifier for each member of the entire 21392-member catalogue. The retained tuples must be distinct, must constitute the full claimed union and must agree exactly with their stated orbit memberships and scores.

## Dependencies and scope

Promoted dependencies: **none**. All definitions needed to state the claim are given above.

The assertion makes no classification of scores at most five and no claim about rank-four partitions. Its mathematical status remains candidate.
