# Normalized comparisons with a positive lower coefficient error

The preceding endpoint result already covers \(M\ge6/7\). The remaining
calculation partitions \(M\) from \(35713/50000\) to \(6/7\). On
\([m,n]\) with \(n<1\), put \(e_0=1-n>0,\ e_1=1-m\). In evaluating
a physical plane divided by \(\epsilon=1-M\), its endpoint intercept
\(c_0+c_1\) may now be negative: use \((c_0+c_1)/e_0\) in that case
and \((c_0+c_1)/e_1\) otherwise. ENDPOINT_DOMAIN.md gives the starting
boxes in \(\alpha=A/\epsilon,\ u=U/\epsilon,\ z=(w-1/4)/\epsilon\).
The score and outside count still share the exact term
\(\epsilon z=(\mathbb E j-1)/4\).

**Extra physical cuts.** The signed and centered flag masks are
reconstructed by r29_maximum_line_hyperplanes.py from the signed
physical catalogue. The archived mean cap \(B\) is applied only within
its stated coefficient range and to a flag marked by that comparison.
The calculation of the last inequality of the marked-hyperplanes
lemma itself is local: all \(j+2\) high positions have to lie outside
the marked *formal* hyperplane. The mask checks precisely this, and
the signed bound holds for every formal high/low classification. In
particular the local deficit price is
\[
 \tfrac34 H'+L'\ge6(d-B)+\tfrac34(j+2)(M-d)-A+U/4.
\]
We do not transfer that lemma's separate global affine-kernel rows to
the sparse chart. For \(7/10\le M\le3/4\), the chosen maximum two-high
line is also a maximum-total line. The pinned maximum-line proof gives
an outside signed mean \(\le5/8\) on all flags except its five exceptional
stabilizer orbits (including the omitted-chart case). flag_bank.py
locates those five exceptional tuples in the original 15,228-orbit
enumeration, expands their stabilizer images and matches them by
unoriented marked line plane and anchor. The resulting counts in the
type-17 table are 5, 12, and 24 exceptions at \(j=0,1,2\).

**Additional bounded-slab comparisons.** If \(n\le3/4\), or the
actual line deficit satisfies \(A\le M-d\) throughout a box, every
line has signed total at most the distinguished
\(\pi=2M+d-A\). For a fixed point the mean total on all lines through
it is its own score plus \(2S\). Consequently on a high
\((M-s)/\epsilon\ge(\alpha+1/2-1/(4\epsilon))_+\), and on a low
\((d-s)/\epsilon\ge(\alpha+2-3/(4\epsilon))_+\).
Take both high bounds for the two distinguished high positions. On
each outside translate, pairing in the direction of the better of
the two inner highs bounds its signed sum by \(2M+2d-2A+U\). Summing
the comparisons on the six other formal lines also bounds it by
\(4\pi/3\). Multiplicities count even for a singular map.
These are conditional bounds on each count, in addition to their
unconditional versions. The original zero-high and sparse piecewise
score caps are used on their own stated coefficient ranges. When
\(w>19/64\) the five-set quotient theorem provides the additional
four-high probability floor.

For the optional coupled rows, Bob can optimize the orientation at each
antipodal pair while leaving the unordered edge fixed. This preserves
the entire raw chart, its high set and \(M\), and can only improve \(S\).
The negative-product probability at each lift is then at most half its
overlap probability, hence at most \(1/4\), and the signed half-difference
correlation is nonnegative. Thus \(0\le Q-s\le2\) and \(s\ge-2\).
For the normalized high and low marks, this gives the respective
constant caps \(5/(2e_0)-3/2\) and \(5/(2e_0)+1/2\). The rooted
inequalities may be used also on the resulting complementary marks.
For example the integral of the rooted cubic on the lows, after
multiplying by seven, is at most the low mark cap times \(7w^3-P_4\).
The latter factor is the full cubic integral on the lows, since the
full cubic mass is \(w^3\) and the contribution on the highs is the
additive energy \(P_4/7\).

The narrower density window in PLAN.md and ENDPOINT_DOMAIN.md may
restrict \(e_0,e_1\) further within a box. For example if \(z_1<-1/4\)
then \(\epsilon\ge(1+1/(4z_1))/3\), using the sparse low-density
inequality for \(M>3/4\); for \(M\le3/4\) this lower endpoint is
already at most \(1/4\le\epsilon\). Nonnegative density bounds give
\(\epsilon\le-1/(4z_1)\) for \(z_1<0\); the sparse structural cap
gives \(\epsilon\le1/(16z_0)\) for \(z_0>0\).

Only a replayed tree without open leaves certifies an entire slab.
An overly coarse enclosure of \(\epsilon\) can be feasible even when
the same coordinates at a fixed \(M\) give an infeasible LP.

**Completed physical slab.** verify_A_candidate.json.gz covers
\(5/6\le M\le6/7\) with 16,368 nodes (8,175 rational objective
duals and ten elementary leaves). A clean single-worker replay
from the 357-entry pinned manifest passed, rebuilding the physical
profiles and all 15,228 maximum-line orbit identifiers. The certificate
SHA-256 is
`9b7b9a7c6c7fc3b39567ce18155ee3a3f64648d0e04e18365e77ac9a8a6c2880`.
See verify_A_candidate.json.verified.json for the file hashes and
A_drivers.zip for the exact verifier source. The preceding endpoint
proof then gives the closed interval \([5/6,1]\).
