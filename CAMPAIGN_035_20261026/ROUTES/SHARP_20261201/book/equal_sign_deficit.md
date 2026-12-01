# An explicit strict book improvement at the published cutoff

Use the finite physical setup of the 28 November manuscript at commit
`5e7b1d9b`. Put \(L=323/100, C=727/224\) and
\(d=C-L\). The argument in its book section proves the slightly more
informative inequality
\[
 \mathbb E\min(C-B(Y),d)\ge31d/32 .
\]
Indeed all members of \(G=\{B>L\}\) are book charts, and the sample
charge is truncated at \(d\) before averaging. On the complement that
truncation is exactly \(d\). In particular
\[
 8w\le L+d/32-\mathbb E(L-B(Y))_+.
\tag{1}
\]
This distinction matters: the sampling argument bounds an excess
expectation, and does not by itself bound \(\Pr(G)\) by \(1/32\).

If \(G\ne\varnothing\), choose one book and write \(I\) for its
seven-position maximizing interior sum. The book's full fifteen-position
support is \(791/128\). To check it, use the fifteen directed edges in
the pinned verify_book.py including the hub edge at position six.
On each of the 512 words sum the maximum, over the sixteen frequencies,
of the full signed Walsh score. The integer sum is 3164; division by
512 gives the asserted value. Thus \(I+L<I+B(y_*)\le791/128\).
The inequality uses the common decoder of the fifteen positions.
No assumption about its choices on unobserved hats is needed.

Select \(K=2^{14}-1\) of the most probable outputs of \(g\), or all
of them when fewer exist, and write \(J\) for this set. With
\(p_j=\Pr(g(X)=j)\) and \(v_{ij}=\mathbb E X_i1_{g(X)=j}\), the
tail satisfies
\[
 \sum_{j\notin J,i}v_{ij}^2\le {2\log(K+1)\over K+1}.
\]
For nonzero \(p_j\), Jensen on its cell and
\(\mathbb E\exp(t\langle X,b\rangle)\le\exp(t^2/2)\) for unit \(b\)
give \(\|v_{\cdot j}\|_2^2\le2p_j^2\log(1/p_j)\). Summing uses
\(p_j\le1/(K+1)\) on the tail and monotonicity of \(x\log(1/x)\)
there. Vanishing cells contribute zero.

Let \(A\) be the subgroup of sign words with all coordinates on
\(J\) equal, and take three independent uniform \(U_1,U_2,U_3\)
in \(A\). Every nonempty product of the \(U_i\) is again uniform in \(A\).
Use \(T_iU_i\) as the three new anchor generators. By the defining
maximum \(I\), their expected interior sum gives
\[
 \sum_{v\ne0}\mathbb E[R_g(TvY)\mid Y\in A]\le I .
\]
At zero, write \(R_J\) for the half-range when just the columns on
\(J\) are retained. Then \(R_J(1)\le1/4\) because the positive
part of each directed half-difference has expectation \(1/4\).
The remaining signs are independent and fair under the conditioning.
The half-range is \(1/\sqrt 2\)-Lipschitz in Euclidean norm. Thus
the squared-norm tail estimate gives
\[
 \mathbb E[R_g(Y)\mid Y\in A]\le1/4+\sqrt{\log(K+1)/(K+1)}.
\]

Consequently
\[
 \mathbb E[B(Y)\mid\text{all signs on }J\text{ equal}]
 <791/128-L+1/4+\sqrt{14\log(2)/2^{14}}<L-1/1024 .
\]
The final inequality follows by squaring with \(\log2<7/10\).
The conditioning event has probability at least \(2^{1-K}\).
By Jensen the last term in (1) is at least \(2^{1-K}/1024\).
For an empty \(G\) use \(8w\le L\). The other two families have
upper bounds \(L+1/6400\) and \(L+1/3200\) on \(8w\), both below
the improved book ceiling. Finite approximation then gives
\[
 V_2\le\frac{2012503}{5734400}-2^{-(K+14)},\qquad K=2^{14}-1.
\]
The correction is deliberately explicit and numerically very small.
The estimate assumes the pinned catalogue and the original book
sampling argument. It does not establish the sharp endpoint.

For any separate book mean-excess result at cutoff \(\ell\ge155/48\),
one can shrink the number of retained labels to \(m=4096\). Let
\(\beta\) and \(d\) be the tail mass and largest tail atom.
The conditional zero-position tail error is at most
\(\sqrt{\beta d\log(1/d)}\), or zero if \(d=0\), by the same
entropy proof above. With \(x=md\), the first \(m\) atoms have
mass at least \(x\), so
\[
 \beta d\log(1/d)\le
 \frac{x(1-x)\log m+x(1-x)\log(1/x)}{m}
 \le \frac{\log m+4/e}{4m}.
\]
Using \(\log2<7/10\) and \(4/e<3/2\) shows the square root is less
than \(1/40\). Thus when the book set is nonempty, the conditional
mean exterior sum on the equal-sign subgroup is less than
\(791/128-\ell+1/4+1/40<\ell-1/512\).
This yields \(\mathbb E(\ell-B)_+\ge 2^{-4095}/512\).
For an empty book set the book upper \(8w\le\ell\) already holds.
Use the corresponding slack of the other catalogue branches when
transferring the correction to an unrestricted statement.
