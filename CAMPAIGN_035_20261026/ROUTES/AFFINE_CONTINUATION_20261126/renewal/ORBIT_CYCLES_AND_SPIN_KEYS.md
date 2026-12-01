# Four-point orbit cycles can use different physical components

26 November 2026. Candidate obstruction for the bridge from four-point translation orbits to fixed head triples. Let \(\mathcal C\) be the directed triangle plus one exterior edge event of [Four translates](../anchors/four-translates.md). The construction below has \(\Pr(\mathcal C)=1\) in both directions for every proper three-coloring, while every physical triple has large escape. Its signed payoff is small.

Partition each player's physical hats into \(n=2^m\) triangles labeled by \(\mathbb Z/n\mathbb Z\), with \(m\ge3\). Give the three vertices in each triangle fixed indices. For an input \(x\) write \(\sigma_i\) for the product of its three signs in triangle \(i\). Fix a distinguished set \(H\) of \(m+1\) triangles, numbered \(0,\ldots,m\), with control triangle \(0\). The \(m\) signs \(\sigma_0\sigma_i\), \(1\le i\le m\), define a uniform key \(K(x)\in\mathbb Z/n\mathbb Z\), unchanged by global sign reversal. The four antipodal classes of a triangle are its monochromatic state and its three physical minority positions. Its state is independent of its fair spin, and these spin-state pairs are independent between triangles.

Define an oriented edge-valued rule for \(g\). Preassign the three minority positions of control triangle \(0\) bijectively to the three arrows of a fixed directed cycle in every possible output triangle. On a mixed control use the assigned arrow in triangle \(K(x)\). On a monochromatic control use a fixed arrow in triangle \(K(x)+1\). Reverse the arrow when \(\sigma_0=-1\). Under \(x\mapsto-x\), each state and the key stay fixed and the arrow reverses. Selecting its initial vertex defines a deterministic hat selector with exactly these paired orientations (using the opposite arrow convention everywhere makes no difference). Define \(f\) in the same way on the other array. Every edge in every triangle is used with positive probability, and there are no edges between triangles.

Every proper three-coloring assigns all three nonzero vectors of \(\mathbb F_2^2\) to the vertices of each triangle. Their sum is zero, so each of the four translations preserves every spin and therefore the key, irrespective of the coloring. The four translations on the control triangle are exactly its four even sign changes. At fixed spin these visit all four states once. Thus the four arrow assignments consist of the three cyclic arrows in \(K(x)\) and the outside arrow in \(K(x)+1\). The same argument applies to \(f\), giving \(\mathcal C\) on every orbit on both sides.

Each selected component is uniform on the \(n\) triangles since the key is independent of the control state. For any three output hats \(I\), even from different components, \(\Pr(f\in I)\le3/n\). Hence for any observed triple \(J\),
\[
 e_f=\Pr(M_Y^c,\ f\notin I)\ge3/4-3/n.
\]
The identical bound applies to \(e_g\). Thus no fixed favorable head follows from the orbit event alone.

For this construction the signed correlation \(u=\mathbb E[AB]\) has \(|u|\le((m+1)/n)^2\). Indeed, condition on all the triangle states and the two arrays' spins in \(H\). Both selected, oriented arrows are now fixed. If \(f\)'s chosen component is outside \(H\), the \(X\) half-difference \(A\) is odd under the independent flip of its common spin, leaving \(B\) unchanged. The corresponding statement holds with the players exchanged. The remaining joint event has probability \(((m+1)/n)^2\) by independent uniform component choice, and \(|AB|\le1\). The obstruction therefore isolates the information lost when one replaces the signed payoff by the orbit event alone.

## A conditional rigidity statement

Suppose now that both physical graphs are disjoint unions of triangles and fix a spin vector on the input side of the second selector. Randomize the three colors independently in each physical input triangle and draw a uniform input at fixed spins. This makes the four minority states independent uniform permutations across the components: the first state is uniform, and the permuted colors give the six permutations of the three nonzero differences in the Klein four-group. An ordered pair of distinct translates is therefore drawn from the transition operator \(K^{\otimes n}\), where \(K\) chooses one of the other three symbols uniformly. The constant functions have \(K\)-eigenvalue one and their orthogonal complement has eigenvalue \(-1/3\). For functions on the product, write \(W_k(H)\) for the squared norm of the component with exactly \(k\) nonconstant tensor factors.

Let \(H_e\) be the indicator that the second selector assigns the physical edge \(e\). On this spin slice put \(p_e=\mathbb E H_e\), \(\delta_e=\langle H_e,K^{\otimes n}H_e\rangle\), and \(\rho=\Pr(\mathcal C)\) under the independent coloring experiment. Then \(\sum_e\delta_e\le1-\rho\), since no two of the four edges coincide on \(\mathcal C\). For each \(e\),
\[
 \delta_e\ \ge\ \frac{4p_e^2-p_e}{3}+\frac8{27}\sum_{k\ge2}W_k(H_e). \tag{1}
\]
Indeed the degree-one eigenvalue is \(-1/3\), the eigenvalues on the higher degrees are at least \(-1/27\), and \(\sum_{k\ge1}W_k(H_e)=p_e-p_e^2\).

In particular if \(\rho=1\), then \(p_e\le1/4\). If some output component has spin-conditional selection probability \(3/4\), all three of its edges have mass \(1/4\). Their indicators have no degree above one by (1). A Boolean function of the form \(b+\sum_j b_j(x_j)\) can have at most one nonconstant summand. Otherwise, fixing the other coordinates, choose two distinct values in each of two summands ordered by their values; the sums take at least three distinct values. Each indicator is therefore the event that a single input triangle takes one specified state. The three edge events are disjoint and so must refer to the same input triangle, on three different states. Precisely its remaining state is sent outside that component. This proves the asserted rigidity on the specified slice. Identifying the omitted state with a physical monochromatic head and matching the players' two triangles require additional information. The orbit test at signed correlation \(u>2/5\) gives only a lower bound on the average of \(\rho\) over slices; it does not give \(\rho=1\).

For a further necessary condition write \(a_C\) for the spin-conditional mass of output component \(C\) and \(H_C\) for its indicator. Two distinct uniformly chosen positions of the four-point orbit have the same component with probability \(1/2\) on \(\mathcal C\), so
\[
 \rho/2\le\sum_C\langle H_C,K^{\otimes n}H_C\rangle
 \le\frac19+\frac89\sum_C a_C^2-\frac49\sum_C W_1(H_C).
\]
The last comparison uses the eigenvalue upper bound \(1/9\) above degree one. From the four-translate estimate, \(u>2/5\) requires the spin average of \(\sum_C a_C^2-\frac12\sum_C W_1(H_C)\) to exceed \(13/40\). This condition concerns conditional masses, which may use different physical components on different spin slices.
