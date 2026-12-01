# Sharp additive count bounds for the exterior sampler

Let \(E\) have density \(p\) in the exterior, viewed as a translate of a finite binary space \(H\). Choose an exterior point \(b\) and kernel directions \(v,w\) independently and uniformly. The four sampled positions are \(b,b+v,b+w,b+v+w\), with formal multiplicity. Given any one fixed position the other three sum to it and two of them are independent uniform. The unconditioned quadruple is the uniform law on quadruples with sum zero.

For \(r=3,4\), simultaneous binary compression maximizes the density of zero-sum \(r\)-tuples from prescribed sets at initial segments. For completeness, fix a nonzero direction and on each two-point coset place the larger function value first in integer order. These earlier representatives form a subspace (the leading bit of the direction is zero there). On a tuple of quotient elements summing to zero, the admissible choices of the two-point labels have even parity. The sum of products over the admissible choices is half the product of the pair sums plus half the product of the pair differences. Replacing every difference by its absolute value can only increase that sum. Each change reduces the integer-rank-weighted sum of all entries, and there are finitely many configurations; the terminal configuration is decreasing, since an inverted pair is corrected in its difference direction. Translating one set handles a prescribed nonzero sum. This proves the comparison with no independence assumptions on the functions.

Let \(H_3(p),H_4(p)\) be the densities for equal initial segments. For \(r=3,4\), both functions are nondecreasing and take values 0 and 1 at the endpoints. For \(0<p<1/2\) one has \(H_r(p)=2^{1-r}H_r(2p)\). For \(p\ge1/2\), write \(a=2p-1\). The upper-bit parity patterns give
\[
 H_3(p)=(1+3a^2)/4,\qquad H_4(p)=(1+6a^2+H_4(a))/8 .
\]
For example, in the four-variable case the all-zero leading-bit pattern contributes one after conditioning, each of the six two-one patterns contributes \(a^2\) because the two tail positions are independent, and the all-one pattern contributes \(H_4(a)\). Every even bit pattern has probability \(1/8\). The three-variable count is analogous. These recursions are exact at all dyadic densities in any ambient dimension permitting them.

If \(P_j\) denotes the high-count law, then \(P_4\le H_4(p)\) and \(P_0\le H_4(1-p)\). The probability of all the three other vertices being high conditional on a fixed marked position is bounded by \(H_3(p)\) by the three-function inequality at its prescribed sum. The analogous all-low probability is at most \(H_3(1-p)\). Consequently, for unnormalized high and low deficit variables in the native comparisons,
\[
 A_4\le H_3(p)\sum_j A_j,\quad A_1\le H_3(1-p)\sum_j A_j,\quad
 L_3\le H_3(p)\sum_j L_j,\quad L_0\le H_3(1-p)\sum_j L_j.
\]
These follow by weighting the fixed marked point by its nonnegative deficit and summing over the four formal choices. Independence of the marks is not assumed. The same inequalities hold with the per-point deficit subtracted from a constant dominating it, hence also with \(A_j\) replaced by \(j(4+n)P_j-A_j\) on \(M\le n\), and \(L_j\) by \((4-j)(5-m/2)P_j-L_j\) on \(M\ge m\), since every individual signed score is at least \(-4\). In a closed interval \(p_0\le p\le q\), use the two upper densities \(q,1-p_0\). Rounding a nondyadic upper endpoint up to the next binary gridpoint is valid by monotonicity. These are global, not inner-group-conditional, statements.
