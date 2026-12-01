# Normalized signed support on the marked line

Use the orientation normalization proved in `ORIENTATION.md`. At every paired position its raw and signed means satisfy \(Q_i-2\le s_i\le Q_i\), \(s_i\ge-2\). This is an inequality on averaged scores; it is not imposed on individual vertex colorings. The physical raw score satisfies \(Q_i=(q_{i,0}+q_{i,1})/2\) on the two marked lifts.

Re-evaluate any of the archived nonnegative multiplier vectors in `r27_sparse_marked_line.local_planes`. The integer raw residual and the affine right-side terms retain their original definitions. If the residual on a signed pair is \(v_i\ge0\), charge \(v_iQ_i\). If \(v_i<0\), either charge \(-2v_i\), or charge \(v_i Q_i-2v_i\). Both choices are valid; any chosen bound transfers its raw coefficient to the two physical lifts and is then priced by the original exact per-syndrome Walsh support. Take the minimum over the tested negative-coordinate choices.

There is a further exact affine bound for the part of the residual assigned to the three distinguished positions. Let their coefficients be \(u,v,w\), with the first two on the high positions and the last on their difference. The individual high deficits \(H_1,H_2\) are nonnegative with \(H_1+H_2=U\); the kernel deficit is \(\mathcal A-U\). Consequently
\[
 u s_1+v s_2+w s_3
 \le w+(u+v-w/2)M-w\mathcal A+(w-\min(u,v))U.
\]
The implementation may assign zero, half, or all of these three coefficients to this affine bound, pricing the rest by the preceding oriented support. It keeps every resulting lower support plane, using downward rational rounding in the archive's scale. When taking the zero fraction, moving all positive coefficients to raw scores and keeping all negative coefficients at their \(-2\) cap dominates the original independent \([-4,1]\) residual bound. Every old witness is therefore still available with at least its original uniform support. Non-marked legacy tables stay unchanged.

`oriented_line_planes.py` exposes `profiles()` to reconstruct a separate `r29_flat_fixed_difference.Profiles` under this bound. The search can cache those profiles separately, but any certificate using them must name the new source digest and rebuild them from the witnessed baseline inputs on final replay.
