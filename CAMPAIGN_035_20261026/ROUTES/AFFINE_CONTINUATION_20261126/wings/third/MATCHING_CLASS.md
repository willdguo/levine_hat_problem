# Exact value for disjoint antipodal pairs

Suppose that, on each player's output side, the graph of distinct unordered pairs chosen at antipodal observations is a matching. Allow coincident antipodal choices, finite or countably many hats, unrelated matchings on the two sides, and arbitrary measurable dependence on the observed stack. Then the supremum of the win probability is \(1/3\), and it is attained on infinite stacks.

## A vector inequality

If \(Z,Z'\) are independent copies of a square-integrable vector in real finite-dimensional Euclidean space, then
\[
 \mathbb E\|Z-Z'\|_\infty\le\frac{2}{\sqrt3}\bigl(\mathbb E\|Z-\mathbb EZ\|_2^2\bigr)^{1/2}.
\]
For \(z\ne z'\), choose the least coordinate attaining the absolute maximum of \(z-z'\), and let \(u(z,z')\) be its unit vector signed by that difference. Set \(u(z,z)=0\). This is a measurable antisymmetric kernel. Define \(h(z)=\mathbb E_{Z'}u(z,Z')\). For any three points, put \(a=u(z_1,z_2),b=u(z_2,z_3),c=u(z_3,z_1)\). One has
\[
 -\langle a,b\rangle-\langle b,c\rangle-\langle c,a\rangle
 =\tfrac12(\|a\|^2+\|b\|^2+\|c\|^2-\|a+b+c\|^2)\le1.
\]
If all three vectors are nonzero, their sum has integral coordinates whose sum is odd, so its squared norm is at least one. If at least one vector is zero, the first three squared norms sum to at most two. Averaging at three independent points and conditioning on each common endpoint gives \(3\mathbb E\|h(Z)\|^2\le1\). Antisymmetry also gives \(\mathbb Eh(Z)=0\) and
\[
 \mathbb E\|Z-Z'\|_\infty
 =\mathbb E\langle Z-Z',u(Z,Z')\rangle
 =2\mathbb E\langle Z-\mathbb EZ,h(Z)\rangle.
\]
Cauchy--Schwarz proves the inequality, including the constant-vector case.

## Hat strategies

Use independent fair sign stacks \(X,Y\). Write \(D_i(X)=(X_{a_i}-X_{b_i})/2\) for the half-difference on the \(i\)-th oriented edge of Alice's matching. Define \(D_j(Y)\) on Bob's matching in the same way. For Alice, define \(F_i(Y)\) to be \(+1\) or \(-1\) according to the orientation of her chosen edge at \(Y\), and zero if she makes a coincident choice or picks another edge. Define \(G_j(X)\) analogously. At most one coordinate of each vector is nonzero, regardless of other hats either rule observes. By the two independent antipodal symmetries, the correlation of the actually selected signs is the expectation of the product of their oriented half-differences. Therefore
\[
 U=\sum_{i,j} C_{ij}B_{ji},\qquad
 C_{ij}=\mathbb E[F_i(Y)D_j(Y)],\quad B_{ji}=\mathbb E[G_j(X)D_i(X)].
\]
Indeed the two pointwise half-differences are \(\sum_iF_i(Y)D_i(X)\) and \(\sum_j G_j(X)D_j(Y)\). Their product has at most one nonzero summand; the expected sum of absolute values is at most one, justifying interchange and independence factorization even for countable matchings.

For every finite real array \(L\) supported on matching indices,
\[
 \langle L,C\rangle=\mathbb E\langle F(Y),LD(Y)\rangle\le\mathbb E\|LD(Y)\|_\infty.
\]
Because the pairs are disjoint, on the columns of \(L\) the vector \(D(Y)\) has law \((\epsilon-\epsilon')/2\) for independent fair sign vectors \(\epsilon,\epsilon'\). Apply the vector inequality with \(Z=L\epsilon\); its mean is zero and its squared norm has expectation \(\|L\|_F^2\). This shows \(\langle L,C\rangle\le\|L\|_F/\sqrt3\). By testing each finite subarray against itself, then exhausting all indices, \(\|C\|_F\le1/\sqrt3\). The same argument bounds \(\|B\|_F\). Empty matchings give zero half-difference and are included. Hence \(U\le1/3\) by Cauchy--Schwarz. Each selected sign is fair, so the win probability is \((1+U)/4\le1/3\).

For attainment, both players index disjoint hat pairs by the positive integers. With probability one the observed stack has a first nonmonochromatic pair. A player points to the first or second hat in the corresponding own pair according to whether the observed half-difference is positive or negative. Use any fixed hat on the null exceptional set. If the two first nonmonochromatic indices differ, the chosen half-difference on the earlier stack position vanishes. If the indices coincide, the product of the two oriented half-differences is one. Each first index equals \(j\) with probability \(2^{-j}\), independently on the two stacks. Thus \(U=\sum_{j\ge1}4^{-j}=1/3\), attaining the claimed probability.
