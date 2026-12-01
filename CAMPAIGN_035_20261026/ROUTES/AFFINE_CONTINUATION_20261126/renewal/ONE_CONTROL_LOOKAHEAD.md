# Sharp bound for one-control rules with arbitrary flag lookahead

Partition each player's physical hats into disjoint triples. For a triple define its flag to be 1 when it is mixed and define its spin to be the product of its three signs. The flag has probability \(3/4\) of being 1, independently of the uniform spin. In a mixed triple, the minority location is uniform on three positions even after both statistics are fixed. Conditional on all flags and spins, the minority locations of the mixed triples are independent across all components on both sides. These assertions follow by counting the eight sign patterns in one block and taking their product.

**Theorem.** Suppose the actual oriented edge of each noncolliding player has the following description. From all flags and spins on the observed stack, Alice names a pair \((i,j)\), meaning her output is an edge in physical \(X\)-triple \(i\) and she may use the minority location in physical \(Y\)-triple \(j\) to choose and orient that edge. No other minority location is used. Bob may make a different choice \((i',j')\): his output edge is in \(Y\)-triple \(j'\), and he may additionally use the minority location in \(X\)-triple \(i'\). Decisions on a monochromatic control block may use all flags and spins as well. The correspondence choices may depend on arbitrarily many flags and spins, in any order. Then \(P\le7/20\), with equality attained in this class.

**Proof.** Condition on both stacks' flags and spins. The two named pairs are fixed. If \(i\ne i'\), the product of oriented half-differences has zero conditional mean. If \(X\)-triple \(i\) is monochromatic, Alice's difference vanishes. If it is mixed, condition also on all other minority locations, so Alice's chosen edge is fixed and Bob's oriented difference is fixed. Alice's half-difference has mean zero over the uniform minority in \(X\)-triple \(i\). The same argument with \(Y\) applies if \(j\ne j'\).

When the pairs coincide, either target being monochromatic again forces zero. If both targets are mixed, the conditional correlation is at most \(2/3\). Indeed for every fixed choice of Alice's edge its absolute activity has mean \(2/3\) over the independent minority position in the target triple; Bob's difference has absolute value at most one.

Define the nonnegative subprobabilities indexed by ordered correspondences
\[
 a_{ij}=\Pr(\text{Alice names }(i,j),\ Y_j\text{ is mixed}),\qquad
 b_{ij}=\Pr(\text{Bob names }(i,j),\ X_i\text{ is mixed}).
\]
The names and control flags use independent stacks on the two sides. The conditional bounds give \(u=4P-1\le(2/3)\sum_{i,j}a_{ij}b_{ij}\).

For any \(k\) correspondences, the sum of their \(a\)-masses is at most \(1-4^{-k}\): at least one among at most \(k\) distinct \(Y\)-triples must be mixed. The identical statement for \(b\) uses \(X\)-triples. These prefix bounds hold regardless of repeated indices in the list. Set \(g_n=(3/4)4^{1-n}\), \(n\ge1\), which has these same prefix sums. For \(t>0\), the sum of \((a_{ij}-t)_+\) is the supremum over finite lists of the sum of their masses minus \(t\) times their size. It is therefore at most \(\sum_n(g_n-t)_+\). Integrating \(2\,dt\) gives \(\sum a_{ij}^2\le\sum_n g_n^2=3/5\). This also holds for \(b\). Cauchy–Schwarz now gives \(u\le(2/3)(3/5)=2/5\). For equality take the first mixed triple on the observed stack as both target and control and use the attaining cyclic three-hat rule documented in the first unrestricted milestone. Its trace is \(2/5\).

The one-control hypothesis concerns the complete oriented output edge, not merely the output-component name. Hitting the correct component on some inputs does not imply this hypothesis. The proof permits arbitrary countable lookahead in the flag and spin data, but does not bound strategies using multiple minority locations to choose the component or its directed edge. Conditional independent randomization is harmless by first conditioning on the seeds.
