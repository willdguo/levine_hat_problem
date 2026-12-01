# Exact mean kernel charge on squares containing two highs

Let \(D_h=d-s_h\ge0\) for a kernel direction and let \(a_h=\Pr_b(b,b+h\in E)\) at a uniform exterior base. The true exterior density is \(\theta\in[p,q]\). Write \(R_j\) for the unnormalized sum of the three kernel deficits on squares with \(j\) highs and \(R_*=\sum_jR_j\). Put \(T_2=\sum_j\binom j2R_j\) and \(T_3=\sum_j\binom j3R_j\). For a fixed kernel direction, the highs on the two parallel pairs have independent counts, each with generating polynomial \(1+2\theta z+a_h z^2\) at argument \(1+z\). This follows by conditioning on that direction and using the independent uniform exterior bases of the two pairs; repeated values cause no exception. The three direction weights therefore give
\[
 T_2=4\theta^2R_*+6\mathbb E_h D_h a_h,
 \qquad T_3=12\theta\mathbb E_h D_h a_h,
 \qquad \sum_j jR_j=4\theta R_*.
\]
The total kernel charge over the square's unordered high pairs is \(6\mathbb E_hD_ha_h\). At count three exactly one pair has each formal difference, and at count four exactly two pairs have each formal difference. Let \(J_2\) be the unnormalized charge to the unique high pair when the count equals two. Subtracting \(R_3+2R_4\) from the total gives both identities
\[
 J_2=R_2+2R_3+4R_4-4\theta^2R_*,\qquad
 J_2=(1/(2\theta)-1)R_3+(2/\theta-2)R_4.
\]
The division is valid throughout the dense case since \(\theta\ge1/2\). The reciprocal coefficients decrease with \(\theta\). In the quadratic identity, replace \(\theta^2\) by a tangent at a chosen rational \(z\) for an upper bound on \(J_2\), or its secant on \([p,q]\) for a lower bound, eliminating every \(\theta R_*\) by the first moment above.

With \(c=5-m/2\), every kernel deficit belongs to \([0,c]\). Consequently \(J_2\le R_2\), \(J_2\le cP_2\), and \(R_2-J_2\le2cP_2\). If the global minimum two-high-line deficit is at least \(a\), then \(aP_2\le A_2+J_2\). At graph levels, let \(P_{2,e}\) be the mass of the two-high shape having a physical edge, and let the stored tags \(U_2,W_2\) use the archive's normalizations by 60 and 30. The quantity \(30W_2\) is exactly the charge to missing pairs at count two. Therefore \(30W_2\le J_2\le30W_2+cP_{2,e}\). On a present pair the true signed high deficits plus the kernel charge are at least \(a\). On a missing pair \(60U_2\) is the sum of its two raw high deficits, bounded by their signed counterparts. Summing gives
\[
 aP_{2,e}+60U_2+30W_2\le A_2+J_2.
\]
The repeated-line convention is the one in `dual_search/fano/PROJECTION.md`. All uses of the \(J_2\) formulas are global. `kernel_pair_charge.py` appends their upper/lower supports as cross-group rows, checking graph normalization rows on every original group. Its \(a=0\) version requires no line selection or subdivision and applies at every exterior density in the stated range.
