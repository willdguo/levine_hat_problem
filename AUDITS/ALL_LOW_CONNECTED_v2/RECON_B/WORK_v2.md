# Independent reconstruction work v2

Status: candidate partial derivation; immutable.

Same three verified inputs and exclusions as INPUT_MANIFEST_v1.md. No mathematical execution has run.

For an original class-bit assignment e, put h_a=e_{c(a,1)}-e_{c(a,0)}, t_e(x)=sum_a h_a(-1)^{a dot x}, and T(e)=max_x t_e(x). Then A4=15/2+E[T]/2. The local analogous quantity T_H has A(H)=7/2+E[T_H]/2, and hence E[T_H]<=3.

Because each nonzero frequency belongs to seven hyperplanes, D(e)=sum_H T_H(e)-7T(e) is nonnegative. It follows that A4<=75/7. The improvement needed from this inequality is E[D]>=3/8, if all local scores are replaced by their upper bound 5. Local deficiencies could also contribute.

The complement assignment replaces h by -h. Define R(e)=(max_x t_e(x)-min_x t_e(x))/2 and R_H similarly; then E[R]=E[T] and E[R_H]=E[T_H]. If p,q achieve the maximum and minimum and w=p+q is nonzero, summing the differences between their local restrictions over H other than H_w gives 7R. Consequently

    sum_H R_H - 7R >= R_{H_w}.

This does not assume independent local laws. If the cut support {a:h_a!=0} is not contained in any affine frequency hyperplane {a:a dot w=1}, then R_{H_w}>=1. The final inequality uses that a nonzero polynomial with integer coefficients h_a has a nonzero, even integer range on the local rows.

Let r_H be the graph rank of the seven-edge restriction, namely the number of original vertices minus the number of its components, including isolated vertices. The probability h vanishes on H is 2^{-r_H}. Connectedness of the full fifteen-edge graph gives r_H>=C-9. Therefore for C>=14, the union bound gives

    E[D] = E[sum_H R_H-7R]
         >= 1 - sum_H 2^{-r_H}
         >= 1 - 15*2^{-(C-9)}
         >= 17/32 > 3/8.

Thus the target follows for 14<=C<=16.

For C<=4, 2^C A4 is an integer and A4<=75/7, which rounds down to A4<=171/16. Thus C=2,3,4 are also covered.

Remaining range: 5<=C<=13. The preceding estimates do not establish the exact claim there. No claim of completion is made.
