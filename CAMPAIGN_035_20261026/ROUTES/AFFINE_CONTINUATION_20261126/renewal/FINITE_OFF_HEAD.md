# A finite relaxation after excluding cyclic head extraction

Let \(U=4V_2-1\), and let \(U_{\rm off}\) be the supremum over actual measurable pairs satisfying the following closed constraints on both raw first-moment matrices. Every cyclic contrast on three distinct physical rows and three distinct physical columns, in every order, is at most \(43/32\), as in [the six-moment test](SIX_MOMENT_TEST.md). If \(U>2/5\), every attaining pair satisfies these constraints, so \(U_{\rm off}=U\) by the [attainment theorem](../orientation/OPTIMAL_STRATEGIES.md). The known cyclic witness has contrast \(3/2\) on its head and is excluded.

For each \(k\ge3\), consider two finite arrays of *subprobability* output laws on labels \(1,\ldots,k\), one law for each observed \(k\)-bit sign word. For instance \(a_i(y)\ge0,\sum_i a_i(y)\le1\). Form
\[
 F_{ij}=2^{-k}\sum_y a_i(y)y_j
\]
and its counterpart \(G_{ji}\). Impose the same cyclic contrast bounds on the two \(k\)-by-\(k\) arrays. Call the maximum of \(\sum_{i,j\le k}F_{ij}G_{ji}\) over these finite variables \(B_k\). Both feasible sets are compact rational polytopes. A bilinear maximum is realized at a pair of vertices by maximizing successively with the other factor fixed, so \(B_k\) is a computable rational.

Then
\[
 B_k\le U_{\rm off}\le B_k+2\sqrt{2\log(k+1)/(k+1)},\qquad
                      B_k\mathrel{\uparrow} U_{\rm off}.
\]
For the upper estimate take an arbitrary admissible off-head pair, and relabel the two stacks separately so that the first \(k\) labels contain their respective \(k\) most probable outputs. Condition each selector's indicator on the first \(k\) observed bits and keep its probabilities of selecting one of the first \(k\) labels. These are exactly the finite subprobability laws above, with unchanged entries on the principal square and hence unchanged constraints there. The entropy bound for a cell of mass \(p\) gives squared row norm at most \(2p^2\log(1/p)\), and Bessel bounds the full squared Frobenius norm by one. Every omitted row has mass at most \(1/(k+1)\). The tail estimate and the two Cauchy–Schwarz comparisons in the cited attainment proof now give the stated error.

Conversely, implement either subprobability law on infinite physical stacks, assigning the missing mass uniformly to six fresh output labels. Conditioned on the original \(k\) observed bits, sample using a uniform variable made from infinitely many independent parity bits of disjoint *fresh* input pairs. Those parity bits jointly are independent of each individual fresh input sign, as follows by flipping both signs in its pair. Ignore the opposite dummy output signs, and use disjoint coin coordinates. Then every raw first moment on a fresh input column is zero, so the two ordinary-game matrices give exactly the proposed finite trace, even if the dummy rows have nonzero old-coordinate moments.

The completion preserves **all** cyclic constraints. Each dummy-row contrast is at most \(2/6\) in absolute value by its mass, and each original-row contrast is at most \(1/2\): for distinct fair signs \(Y_a,Y_b\), \(\mathbb E(Y_a-Y_b)_+=1/2\). Thus any contrast with a dummy row is at most \(1+1/3<43/32\). If the three rows are original and precisely one column is fresh, its zero moment makes the pointwise upper on the cyclic expression \(\max(0,Y_a-Y_b,Y_b,-Y_a)\) up to renaming, where \(a,b\) are the two original columns. Its four values average to \(5/4\). With only one original column the upper is at most one, and with no original columns it is zero. Original constraints handle the remaining cases. The same argument with an ignored extra sign and zero new output mass embeds the \(k\)-problem into the \((k+1)\)-problem, proving monotonicity.

Consequently any finite \(k\) with \(B_k+2\sqrt{2\log(k+1)/(k+1)}\le2/5\) would prove the full sharp endpoint. No such finite comparison is asserted. If \(U_{\rm off}<2/5\), convergence ensures some finite test passes. This last strict gap itself remains unproved. This reduction retains the head-exclusion inequalities on deterministic infinite realizations; it does not assume that privately randomized head laws satisfying them can be purified by arbitrary fixed seeds.
