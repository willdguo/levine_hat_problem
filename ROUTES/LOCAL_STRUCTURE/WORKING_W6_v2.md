# W6 paper calculation for the cap graph (pre-execution)

Status: self-audited. Extends WORKING_W6_v1; no prior frozen file is overwritten. Mathematical computation is still awaiting advance registration.

Consider one induced local graph K4 disjoint union K2, whose K4 edge frequencies are the six pairwise differences of four affine-independent potentials in F2^3, and whose seventh frequency a is their sum. This is precisely every local graph in the six-potential global cap construction0,1,2,4,8,15. Arbitrary endpoint orientations are allowed.

For the three unordered2+2 cuts of K4, let p1,p2,p3 be the parity of the selected b=1 endpoints on the four crossing edges. Either choice of complementary selected vertex pair gives the same parity. Then

`A3 = 161/32 - (3/32)(p1+p2+p3)`.

Moreover `p1+p2+p3` is odd, so the exact score is either79/16 (one odd cut) or19/4 (three odd cuts). In particular every orientation is nonsharp and below five.

Proof of the formula: condition on the selected K4 vertices, then average over both independent K2 class bits. For K4 selection sizes0/4, the expected range is1/2 because the isolated edge crosses with probability1/2. For sizes1/3, its three star frequencies are independent. Without the isolated crossing edge the range is3; with it the four-set is balanced and the independent isolated endpoint makes its parity fair, giving expected range(4+2)/2=3. For size2, the K4 crossing four-set is balanced. With no isolated crossing the range is4-2p; with it the five-set range is4-p because the K4 four-set is its unique balanced subset. Averaging gives4-(3/2)p. The W3 range table used here is an inherited self-audited dependency.

There are2 selections of size0/4, eight of size1/3, and six of size2. Each of the three size2 cut parities occurs twice, so

`E R = [2*(1/2)+8*3+6*4-3*(p1+p2+p3)]/16`

`=49/16-(3/16)(p1+p2+p3)`.

The exact range identity A3=7/2+(1/2)E R gives the formula.

To prove the parity obstruction, name the K4 vertices0,1,2,3 and take selected sides{0,1},{0,2},{0,3}. For each edge incident to0, the edge crosses in two of these cuts, both times with endpoint0 selected, giving total parity zero. Each of the three other edges also crosses in two cuts, but its two different endpoints are selected once each, giving total parity one. Hence p1+p2+p3=1 mod2, independently of every orientation. The isolated edge plays no role.

Thus every one of the32768 actual global cap orientations satisfies

`sum_H A3 <= 15*(79/16)=1185/16 <2397/32`,

with margin27/32. This is an analytic bounded lemma, not evidence for arbitrary global class graphs. The registered exhaustive cap calculation can corroborate it and determine whether all fifteen local maxima occur simultaneously.
