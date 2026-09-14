# MANY_CLASSES preliminary kill verdict v1

Claim status: **self-audited**. This is a frozen, bounded preliminary verdict, not independent review. Inputs are exactly `KILL_INPUT_MANIFEST_v1.md` and its five recorded files. No mathematical execution occurred.

## Exact verdict

The proposed theorem

> Every S-0001 all-separated none-sharp partition with at least ten nonempty global classes has A4 at most 171/16

is **unresolved by this preliminary kill**. There is no target counterexample here.

The stronger mechanism “splitting classes universally weakly decreases A4,” even restricted to refinements whose initial and final partitions are all-separated and none-sharp, is **false**. Equivalently, “merging separated classes universally weakly increases A4 while remaining in the none-sharp subcase” is false. The exact counterexample below raises A4 by 1/8 under a split. Any purported uniform strict loss per added class is false on the same scope. These statements do not decide whether some suitable merge is always available for a many-class partition.

## Fully specified counterexample to monotonicity

Let V=F_2^4, choose any fixed nonzero frequency a*, and define the two-class partition pi by

    U = {(a,0): a in V minus {0}},
    W = {(a,1): a in V minus {0}}.

Define pi' by replacing U with the two nonempty classes

    P = {(a*,0)},
    R = {(a,0): a in V minus {0,a*}},

and retaining W. Thus pi has C=2 and pi' has C=3.

Both partitions are all-separated because every b=0 endpoint has a different class from every b=1 endpoint. Every hyperplane restriction has at most three nonempty classes. Each literal sharp template T0 through T4 has at least four nonempty classes, and frequency permutations, endpoint swaps, and class-name canonicalization preserve that count. Consequently all fifteen restrictions of both partitions are nonsharp under the exact S-0001 catalog. No numerical-sharpness approximation is used.

Write u(x),w(x),p(x),r(x) for the sums of L over these classes. Character counting gives

    u(0)=0; u(x)=8 for x!=0; w(x)=15-u(x).
    p(x)=a* dot x; r(x)=u(x)-p(x).

Indeed, for nonzero x the functional a -> a dot x takes value 1 on exactly eight of the sixteen frequencies, none of them the zero frequency. There are nonzero rows with a* dot x=0, since its kernel has eight elements.

For pi the four bit states have row maxima 0,8,15,15. Therefore

    A4(pi) = (0+8+15+15)/4 = 19/2.

For pi', condition first on the W bit. When W=0, the four choices (P,R)=(0,0),(1,0),(0,1),(1,1) have maxima 0,1,8,8. Here max r=8 is attained at any nonzero x in ker(a*). When W=1, all four choices have maximum 15: row zero gives 15 and pointwise w + e_P p + e_R r <= w+p+r=15. Thus

    A4(pi') = (0+1+8+8+15+15+15+15)/8 = 77/8.
    A4(pi') - A4(pi) = 1/8 > 0.

All sixteen rows and all independent class-bit assignments are accounted for by these counts.

## General sign obstruction

For a proposed split with row vectors u,v and fixed other-bit contribution z, the conditional split-minus-merged difference is exactly

    [max_x(z+u) + max_x(z+v) - max_x z - max_x(z+u+v)]/4.

Convexity of max supplies no sign to this mixed finite difference. A class-count reduction must prove a structural sign statement for at least one permissible modification, or use a different quantitative bound. The counterexample above precludes citing convexity as a universal negative sign.

## Class count is not graph rank

For an all-separated partition, form the multigraph with one vertex per nonempty class and one edge per nonzero frequency, joining its two endpoint classes. Every vertex is nonisolated, there are fifteen edges, and parallel edges and multiple connected components are allowed. If k is the number of connected components, the usual graphic rank is C-k and the cycle-space dimension is 15-C+k. These are elementary graph identities, not a score formula.

C=10 does not force a forest or even connectedness. For example, place both endpoints of each of four chosen frequencies into its own pair of singleton classes. Place all b=0 tokens of the eleven remaining frequencies in one class and all b=1 tokens in another. This is all-separated, has ten nonempty classes and five connected components; its large component has eleven parallel edges, giving cycle-space dimension ten. No score or none-sharp claim is asserted for this graph example. Any forest-based approach must retain the number and structure of components; C alone does not supply graphic rank.

## Decisive next tests; scope remains open

1. Prove or refute the separate opposite-direction assertion that every admissible split weakly increases A4. Its truth would change what class reduction can plausibly mean; the present example does not refute it.
2. Seek an exact admissible C>=10 example against a proposed quantitative many-class bound, while verifying all fifteen local restrictions and orientations. A graph-only or unrestricted example is insufficient.
3. For a constructive approach, formulate the bound with its component count or degree information explicitly. An existential merge theorem must specify the allowable merges, preserve all separation, and account for potentially created sharp restrictions using the admitted selected case.

The preliminary freeze satisfies the bounded kill prerequisite. The worker now awaits root's own-route continuation instruction. No route is closed, no independent credit is claimed, and neither C>=10 nor S-0001 is proved or refuted.
