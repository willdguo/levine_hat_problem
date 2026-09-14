# ZONOTOPE W3 early derivation v1

Status: candidate; saved before any executable mathematical computation. This version is immutable and will be supplemented by a new version.

Use the W2 definitions `r(S)=range(Q_S)/2`. With five original independent class bits and all sixteen original rows, the exact average is

    A_4 = 15/2 + (sum_i r_i + sum_(i<j) r_ij)/32.

Thus the needed five-class numerator is at most102. The universal degree bound gives singleton sum<=30, each pair range is an integer<=8, and singleton sum<=22 already suffices. No claim yet covers singleton sums23,...,30.

At singleton sum30, the proved same-family W2 saturation parametrization identifies the frequencies with the even five-bit space, with weight-two edge ij forced to use classes i,j and a tournament `c_ij+c_ji=1`, `c_ii=0`. A pair can have range8 only if `c_ik+c_jk` is constant for k outside i,j.

The condition is invariant under tournament switching `c'_ij=c_ij+t_i+t_j` for i!=j, with zero diagonal: its three compared values each change by the same bit t_i+t_j. Choosing t_5=0 and t_i=c_i5 normalizes c'_i5=0. In this normalization, for i,j in{1,2,3,4}, the condition says that i,j have the same orientation toward each of the other two vertices of the four-vertex tournament. For a pair i,5, it says vertex i is a source or sink in that tournament. These statements are obtained by inserting c'_i5=0 and c'_5k=1 into the actual equations, so they do not assume the root's unverified classification.

Next paper task: classify those four-vertex configurations with a complete elementary argument, then control all remaining pair row differences in the five-cycle case. Even closure of the saturated boundary would leave singleton sums23,...,29 and the full original C>=6 gap.
