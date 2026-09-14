# Independent reconstruction work v2 — ALL-LOW-CONNECTED-001 v2

Status: candidate, incomplete for the full contract. This version adds proven reductions to the immutable early work; it does not alter that file or judge the unseen candidate.

The inputs remain exactly those in `RECON_INPUT_MANIFEST_v1.md`, together with my own v1 work. No mathematical execution, outside help, or extra input has been used.

## Exact graph and range representation

For every original class c define w_c(x) to be its token sum at x. Then each w_c(x) is a nonnegative integer and sum_c w_c(x)=15, since the two complementary tokens at every nonzero frequency sum to one. Consequently

    f_(1-e)(x) = 15 - f_e(x).

Let M(e)=max_x f_e(x), m(e)=min_x f_e(x), and R(e)=M(e)-m(e). Averaging the displayed complement identity gives

    A4 = 15/2 + (1/2) E R.

The same proof on a hyperplane gives A(H)=7/2+(1/2) E R_H, where R_H is the range of the actual local score using the original class assignment. The original marginal law is exactly the contract's local fair-bit law. Thus all local hypotheses are equivalently E R_H <= 3.

Write chi_a(x)=(-1)^(a dot x) and d_a(e)=e_(c(a,1))-e_(c(a,0)). Expanding the two integer-valued complementary affine functions gives

    f_e(x) = (1/2) sum_c deg(c)e_c + (1/2) sum_(a != 0) d_a(e) chi_a(x).

The fifteen chi_a are linearly independent as real-valued functions: their pairwise products have zero average unless the frequencies agree. Indeed for a nonzero t choose y with t dot y=1, and pair x with x+y to cancel the average of chi_t. Hence f_e is constant precisely when d_a(e)=0 for every edge a. In a connected graph this is precisely when all class bits are equal. In particular R(e)=0 for exactly two of the 2^C assignments. Complementary assignments have the same range.

The cut vector (e_u+e_v modulo 2) on the edges also determines e up to global complementation: fixing one vertex bit and propagating along paths in the connected graph uniquely determines all others, and existing assignments ensure compatibility around cycles. The induced cut vectors are therefore uniformly distributed over exactly 2^(C-1) possibilities. Each determines R(e), since the two corresponding assignments are complements.

This representation uses the actual shared bits and does not replace edge variables by independent bits; cycles can impose dependencies.

## A complete small-class consequence

Since M(e) is an integer, A4 is an integer divided by 2^C. The incidence argument of v1 gives A4 <= 75/7.

For C<=5, multiply by 32. Then 32 A4 is an integer and 32*(75/7)=342+6/7, so 32 A4<=342, giving A4<=171/16. This proves every case C<=5, without requiring connectedness.

The same argument does not automatically cover C=6: 64*(75/7)=685+5/7, and the resulting upper bound 685/64 exceeds 171/16=684/64. Neither the complement range formula nor connectedness by itself improves the score denominator, because A4=15/2+(1/2) E R and the cut-space expectation denominator is 2^(C-1), leaving denominator 2^C.

## Remaining gap

For C=6,...,16 I have not yet proved the quantitative improvement

    sum_H (5-A(H)) + E D >= 3/16,

with D as in v1. The exact graph/range identities above do not by themselves supply it. Full reconstruction remains incomplete and work continues independently.
