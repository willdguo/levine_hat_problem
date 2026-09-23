# Exact claim contract — NINE-SEED-EXTENSION-001 v1

Status: **candidate**, pending the required verification cadence. This contract is immutable. Its theorem has no catalogue-completeness, local-score-classification, selected-sharp, or global all-low-local premise.

## Objects

Let V=F_2^4, encode a=(a_1,a_2,a_3,a_4) as a_1+2a_2+4a_3+8a_4, and put

`Omega=(V\{0}) x F_2`.

A partition pi of the thirty labelled tokens has C nonempty classes. One independent fair bit e_c is assigned to each class, shared by all its tokens. For every row x in V, including zero, set `L_(a,b)(x)=a dot x+b mod2`, interpreted as the integer0 or1. Define the original score

`A4(pi)=2^(-C) sum_(e in {0,1}^C) max_(x in V) sum_(a!=0,b in F_2) e_(c_pi(a,b)) L_(a,b)(x)`.

The partition is all-separated if `c_pi(a,0)!=c_pi(a,1)` for every a=1,...,15. All other identifications are unrestricted.

Fix H={a in V:a_4=0}. Its nonzero frequencies are1,...,7. The restriction of pi to H intersects each global class with the fourteen seed tokens and deletes empty intersections. It does not split or merge surviving classes.

## The nine literal seeds

At frequency a, an ordered pair uv means exactly `(c(a,0),c(a,1))=(u,v)`. Names denote equality classes; only renaming those classes is immaterial. Pair orientation is literal.

| Name | Ordered pairs at frequencies1,...,7 |
|---|---|
| M1 | (01,01,02,03,04,31,41) |
| M2 | (01,01,02,03,13,43,23) |
| M3 | (01,01,02,03,31,41,04) |
| M4 | (01,01,23,02,12,13,42) |
| M5 | (01,02,03,04,12,24,34) |
| M6 | (01,02,12,03,13,24,04) |
| N3 | (01,02,03,04,14,24,35) |
| N7 | (01,02,35,04,14,24,03) |
| U | (01,02,12,03,14,15,06) |

The first six seeds have r=5 classes, N3 and N7 have r=6, and U has r=7. N7's displayed names are not in first-appearance order; this does not change its equivalence relation.

## Contracted theorem

For each one of the nine literal seeds rho, for **every** all-separated partition pi of Omega whose induced restriction on H is exactly rho as an equivalence relation,

`A4(pi)<=171/16`.

Every final class count r<=C<=r+16 is included: C=5,...,21 for each M seed, C=6,...,22 for N3 and N7, and C=7,...,23 for U. Empty classes are not allowed. Classes meeting H may grow but retain every prescribed seed equality and inequality. New classes may contain arbitrary outside tokens and may be reused arbitrarily. Disconnected class graphs, parallel frequency edges, singleton classes, and any number of other sharp restrictions are all included.

The contracted outputs are these nine universal inequalities on their literal domains. No pre-established lemma, incomplete-search verdict, sampled bound, computational-work counter, or unpromoted auxiliary result is an assumption of the claim. A finite verification must demonstrate complete coverage of every stated final class count; no particular traversal algorithm or implementation-work count is mandated.

## Scope and version boundary

No completeness assertion for a local catalogue is part of this theorem. It does not assert that an arbitrary partition contains one of these restrictions, does not cover the global branch in which every local score is at most five, and does not resolve the universal rank-four conjecture or the infinite-game bound. The accompanying proof and evidence belong to version1; changing the claim, its seed tuples, class scope or score convention requires a new contract version.
