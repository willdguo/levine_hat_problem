# A two-class book packing through deficit \(1/56\)

Use the chart and normalization of the section “Sampling the physical book” at main commit `5e7b1d9b`. Write \(C=727/224\), \(L=C-\Delta\), and \(G=\{y:B(y)>L\}\) for extensions of one maximizing three-generator anchor with fixed directed range witnesses. Suppose all members of \(G\) have the oriented book chart, and \(0<\Delta\le1/56\). Then

\[
                 8\mathbb E R_g(Y)\le L+\Delta/16.
\]

If \(a(c)=1\), the pinned proof already gives \(L+\Delta/32\) under these assumptions. Its least sample miss in the two-hub case is \(1/28\). In the star case this is \(1/14\) on the seven nonzero events, and the mask argument uses \(16\Delta/3<1/6\), which holds throughout this range. Empty \(G\) gives the bound directly. For \(a(c)=0\) normalize the anchor to \(a=1\), so two hubs and three interior leaf hats are common. The four external slots can be translated by their affine plane while fixing the anchor pointwise.

For chart \(i\) define
\[
 D_i(u)=\max_r F_i(r)-\max_{r|_H=u}F_i(r).
\]
All charts use the same random restriction \(u_*(X)\). Summing the pinned book charge for any \(m\) selected charts gives
\[
       \mathbb E\min_u\sum_{i=1}^mD_i(u)
       \le \sum_{i=1}^m \mathbb E D_i(u_*)
       <(7m/4)\Delta .
\]
The left side depends only on which external hats coincide. Since translations fix \(H\) pointwise, it is invariant under independent chart translations. The hats in the union of the lists are independent and fair.

Number the four slots by \(0,1,2,3\in\mathbb F_2^2\). The companion `packing.py` evaluates that left side exactly. For each assignment of hats to the union, it forms the 16 integer leaf scores, projects to the eight restrictions by maximizing each pair, and sums the minimum of the resulting summed deficits. There are 209 pair overlap types, by matching any subset of the four slots to distinct reference labels and assigning fresh labels to the rest. The strict two-chart bound, at most \(1/16\), permits exactly two shapes of pairs. Either a translation matches three or more slots, or the intersection consists of precisely two labels which a translation matches simultaneously. If all pairs have the first kind, the pinned three-out-of-four agreement argument fixes the same six leaves throughout \(G\).

Otherwise fix a pair of the second kind. Simultaneous affine relabeling of slots and renaming of physical hats put them in the form \(A=(0,1,2,3)\), \(B=(0,1,4,5)\). Indeed linear automorphisms of \(K\) fixing \(H\cap K\) setwise and \(c\) act on the external plane by its full affine group, and may simultaneously permute the three common interior leaf hats. Every third chart compatible with both can be translated to its lexicographically first tuple, with any fresh labels given consecutive names. Enumerating the partial injections into the six old labels, then imposing the two pair tests, leaves 16 canonical possibilities. The three-chart bound is strict and at most \(3/32\). Only the following ten possibilities pass.

\[
\begin{gathered}
 A,\ B,\ (0,1,2,5),\ (0,1,4,3),\\
 (0,1,2,6),\ (0,1,4,6),\ (0,1,6,3),\ (0,1,6,5),\\
 (2,3,4,5),\ (2,3,5,4).
\end{gathered}
\]

Here 6 denotes a hat outside the fixed six external labels. Each last-row tuple is pairwise compatible only with itself, \(A\) and \(B\) among the ten. Neither contains a fresh hat, so this pair test is unaffected by names of fresh hats. If either occurs there are exactly three fully fixed tuples. We return to them below.

Otherwise all tuples share slots 0 and 1. No physical label occurs in both slots 2 and 3 across different tuples. If it did, the two tuples would share at least three labels but would agree in at most two slots. A nonidentity translation loses the two common labels in slots 0 and 1, and so also matches at most two. This contradicts the pair test. Form the bipartite graph with one edge per tuple, joining its slot-2 label to its slot-3 label. Three disjoint edges would give three charts \(A,B,(0,1,6,7)\) after relabeling; their integer joint cost is \(63/512>3/32\). Hence the graph has matching number at most two. A bipartite graph with matching number two has a vertex cover of size two. To see this, start from unmatched left vertices and follow alternating paths, going right on edges outside a maximum matching, and left on matching edges. No unmatched right vertex is reachable, since such a path would enlarge the matching. The unreached left vertices together with the reached right vertices cover all edges and select exactly one endpoint per matching edge. A single vertex selected this way specifies a group with the same two hubs and six fixed leaves. Choose a disjoint partition subordinate to these at most two groups.

For one such group use the pinned independent sampling construction with these six leaves. Each of the eight events has mass \(1/128\) and its frequency gap is at least four. For fixed \(y\) in this group, the charge yields \(C-B(y)\ge(1/56)\Pr(\text{some sample misses its actual frequency}\mid y)\). Whenever all eight are correct, the sampled labels fit one affine prescription. Consequently \(B(y)-L\le\Delta\Pr(\text{fit}\mid y)\) since \(1/56\ge\Delta\). With the sampled labels fixed first, a fit requires eight distinct physical labels and at most eight admissible sign patterns. Integrating over all \(y\) therefore gives \(\mathbb E[(B-L)1_{\text{group}}]\le\Delta/32\). This proves the two-class bound in the nonexotic case.

In the exotic case let \(e_i\) be the supremum of \(B-L\) on each of the three fixed tuples. Each pair has mean restriction cost \(7/128\), so \(e_i+e_j\le 2\Delta-1/32\) by taking separate suprema. In particular \(\sum_i e_i\le3(2\Delta-1/32)/2\le3\Delta/8\). Since all physical leaves of each tuple are fixed, use its eight events with hubs \((+,-)\) and at most one mismatch among all seven target leaf signs. The least single-miss charge is \(k=1/28\ge2\Delta\). The eight sampled labels fit one of at most eight sign patterns, with probability at most \(1/32\) as before. On the group the conditional fit probability is at least \(1-\Delta/k\ge1/2\). Hence \(B-L\le2 e_i\Pr(\text{fit}\mid y)\), giving total excess at most \(2\sum_i e_i/32\le3\Delta/128\). This is smaller than the claimed two-class allowance.

One can interpolate the two-class bound near \(\Delta_0=1/64\). For \(\Delta_0<\Delta\le1/56\), put \(k_0=1/56\), \(s=2\Delta-1/32\), and \(h=k_0s/(k_0-\Delta+s)\). In the nonexotic graph any edge of height exceeding \(s\) must intersect every edge, since disjoint edges have mean restriction cost \(7/128\). With two disjoint edges present there is at most one edge intersecting every other edge: it must be one of the two edges crossing between the chosen disjoint ones, and those two candidates do not intersect each other. Assign that edge to one of the two groups that contains it. Every tuple in the remaining group has height at most \(s\). On that group \(e=B-L\) satisfies \(e\le s\) and \(p=\Pr(\text{fit}\mid y)\ge(k_0-\Delta+e)/k_0\). It follows that \(e\le hp\), including the endpoint \(k_0=\Delta\) where \(h=k_0\). The ordinary class costs \(\Delta/32\) and the other costs at most \(h/32\). The matching-number-one, all-pairs-three-matched and exotic cases already cost at most \(\Delta/32\). Thus the bound throughout this intermediate range is \(8\mathbb E R_g\le L+(\Delta+h)/32\).

At \(\Delta=1/56\) the bound is \(C-15/896\). Using this at a lower catalogue threshold requires proving the asserted book classification there. The manuscript at the pinned commit proves the unrestricted classification at \(323/100\).
