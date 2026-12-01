# Marked four-point counts with the full rearranged triple profile

This supplements the simultaneous-compression proof in ../dual_search/LEX_COUNTS.md. Work on the translated finite binary exterior. For a set \(A\) of density \(a\), define
\[
 g_A(x)=\mathbb E_{y,z}1_A(y)1_A(z)1_A(x+y+z).
\]
For an initial segment of density \(a\) in binary integer order, let \(G_a(s)\) be the corresponding decreasing function on \([0,1)\), constant on equal-length atom intervals. Four-set compression gives
\[
 \mathbb E1_Fg_A\le J_a(f):=\int_0^f G_a(s)\,ds,\qquad f=\Pr(F).
\]
To see directly that \(G_a\) is decreasing, split the leading bit. For \(a<1/2\), the two halves are \(G_{2a}/4\) and zero. For \(a\ge1/2\), put \(b=2a-1\). The halves are the constant \((1+3b^2)/4\) and \((3b+G_b)/4\). These formulas condition on the even or odd parity pattern of the three leading bits and count the independent lower bits. The first constant dominates the maximum of the second half: \(1-3b+3b^2-G_b(0)\) is the probability that all three lower inputs are outside the initial segment of density \(b\), conditioned on their sum being zero. The endpoint densities zero and one give constant functions. Embedding in a larger binary cube preserves all counts.

If \(0\le h\le B\) is supported in \(F\), with \(B>0\) and normalized mass \(s=\mathbb E h/B\), layer cake and the concavity of \(J_a\) give
\[
 \mathbb E h g_A\le BJ_a(s),\qquad
 B\mathbb E1_Fg_A-\mathbb E h g_A\le BJ_a(f-s).
\]
Indeed apply the set inequality to every superlevel set of \(h/B\), then use Jensen's inequality and \(\int_0^1\Pr(h/B>y)\,dy=s\). For the second inequality use \(B1_F-h\). The argument covers atomic weights and null support.

For \(\tau\ge0\) and valid upper densities \(a_u,f_u\), let
\[
 R(\tau)=\int_0^{f_u}(G_{a_u}(x)-\tau)_+\,dx.
\]
Then \(J_a(z)\le\tau z+R(\tau)\) for \(0\le z\le f\le f_u\) and \(a\le a_u\), since triple convolution of nested initial segments increases pointwise. Nondyadic upper densities may be rounded upwards. In the four-point sampler mark any of its four positions: the other three sum to it and two are independent uniform. Let \(D_i\) be the mass-weighted total deficit of the marked class at high count \(i\), and use these four choices:
 
| Mark class \(F\) | Three other positions in \(A\) | Count \(j\) | Population \(k_i\) | Deficit cap \(B\) |
|---|---|---:|---|---|
| high | high | 4 | \(i\) | \(4+n\) |
| high | low | 1 | \(i\) | \(4+n\) |
| low | high | 3 | \(4-i\) | \(5-m/2\) |
| low | low | 0 | \(4-i\) | \(5-m/2\) |

Here \([m,n]\) is the coefficient interval. Since \(4\mathbb E h=\sum_iD_i\), \(4\mathbb E h g_A=D_j\), \(4\Pr(F)=\sum_i k_iP_i\) and \(4\mathbb E1_Fg_A=k_jP_j\), each choice gives both global rows
\[
 \sum_i(1_{i=j}-\tau)D_i\le4B R(\tau),\qquad
 \sum_i (1_{i=j}-\tau)(Bk_iP_i-D_i)\le4B R(\tau).
\]
All identities count formal positions with multiplicity. The original rooted cap is the choice \(\tau=G_{a_u}(0)\). The smaller slopes in the decreasing profile give additional rows, especially for deficit complements supported on a set of mass exceeding the top plateau. These derivations are independent of the canonical delegated numeric model. No receipt in upper_delegated relies on this note.
