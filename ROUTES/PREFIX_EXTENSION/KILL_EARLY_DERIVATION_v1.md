# PREFIX_EXTENSION early derivation v1

Status: candidate working derivation, saved before full adversarial review. No mathematical execution.

For a fully assigned frequency a with distinct endpoint classes u_a=c(a,0), v_a=c(a,1), let e be the original independent class bits and set d_a=e_(v_a)-e_(u_a). For active a (d_a != 0), demand a dot x=e_(u_a). Define the decoding loss on a fully assigned frequency set S by

    delta_S(e) = min_(x in F_2^4) sum_(a in S) 1[e_(u_a) != e_(v_a)] 1[a dot x != e_(u_a)].

The score on S is exactly

    A_S = 3|S|/4 - E delta_S.

Indeed each term is (e_u+e_v)/2 + d_a (-1)^(a dot x)/2, and the maximum of the signed character sum is the active count minus twice delta_S. Expected active count is |S|/2 because endpoint classes are distinct. For all fifteen pairs,

    A_4 = 45/4 - E delta_full,

so the desired upper bound is equivalent to E delta_full >= 9/16, not a bound on a maximum or separately randomized local bits.

A prefix keeps classes as permanent blocks that can gain tokens but can never merge. Only a newly scanned token may join one existing block or open a fresh block. Fresh blocks receive independent new bits. On the common product-bit space, adding fully assigned pairs cannot lower delta; unused/singleton prefix class bits average out. Thus E delta_prefix is a valid monotone lower bound for every descendant. This is a pointwise comparison before expectation, with the original bits retained.

At the fourteen-token fixed rank-three seed the loss is exactly 21/4-A_3. Hence an admitted sharp seed gives 3/16, and a nonsharp seed gives at least 7/32 by the admitted rank-three gap theorem. Neither alone reaches 9/16.

Canonical scan proposal: list all fourteen seed tokens first (canonicalize seed classes), then the sixteen other labelled tokens in fixed adjacent complementary pairs. At each token, append any existing class label except its already scanned mate's label, or append the unique next unused label. Every extension preserving the seed restriction has a unique such restricted-growth string. Full proof and raw count obstruction will be saved in the final deliverable.
