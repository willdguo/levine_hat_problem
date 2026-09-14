# Root exact paired-loss-one obstruction v1

Status: **self-audited**. This is a same-family analytic construction, not a target refutation. It disproves the proposed stronger statewise lower bound Delta(e)+Delta(complement e)>=4 on non-affine active supports. No computation is needed.

Let Q={8,9,...,15} and D=Q union{1}. Define the signed character sum W(x)=sum_(a in D)chi_a(x). With x=(x1,x2,x3,x4),

    W(x)=8(-1)^x4 1_(x1=x2=x3=0)+(-1)^x1.

Its maximum is9, minimum-7, range16. For H8={a:a4=0}, the local sum is chi1, range2. For any other frequency hyperplaneH, Q intersectH is an affine four-setu+L, withL=H intersect{a4=0} ofdimension2. Its four-character sum equals4chi_u on L-perp andzero elsewhere, with both signs attained. If1 belongs toH, then1 belongs toL, so chi1=1 onL-perp; the local sum has extrema5,-3, and all other values±1. If1 does not belong toH, the local extrema are4,-4. Therefore every other local character range is8.

The selected-score ranges are half these character ranges. Hence the exact complementary-state incidence slack is

    sum_H range(f_H)-7range(f)=1+14*4-7*8=1.

D has9members and thus is contained in no affine eight-set. This is a genuine original-partition state: use three classes0,1,2; at every frequency inD assign ordered endpoints(0,2), and at each remaining frequency assign(0,1). All fifteen pairs are separated and all three classes are nonempty. The state(e0,e1,e2)=(0,0,1) has precisely this positive W. Its complement is(1,1,0). Every rank-three restriction has at most three classes, whereas every sharp catalog template has at least four, so the partition satisfies all none-sharp hypotheses.

For complete direct incidence values, six of the fourteen planes other thanH8 containfrequency1 and eight do not. At state(0,0,1), globalmax=9; localmax are1 onH8,5 on those six planes,4 on the other eight. Their sum is63, so Delta(e)=0. Their localmin sum is6, and globalmin=1. Complementation gives localmaxsum105-6=99 and globalmax15-1=14, so Delta(complement e)=99-98=1. This confirms the exact paired bound without an inferred range normalization.

This establishes sharpness of the indicator coefficient in(SS1) at an individual admissible complementary pair. It does not refute any averaged probability bound, stronger expectation inequality, or the target. The prior ROOT_SUPPORT_SLACK_v1 lower bound1 remains valid and cannot be raised uniformly to4.
