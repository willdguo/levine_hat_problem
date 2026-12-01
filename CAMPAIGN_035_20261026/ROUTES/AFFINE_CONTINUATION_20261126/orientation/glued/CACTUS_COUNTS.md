# A binomial crossing bound for triangle cacti

26 November 2026. Each output graph is contained in a finite triangle cactus in the following sense. On its stack one can order \(r\) covering triangles so that each new triangle meets the union of its predecessors in at most one vertex; the triangles themselves are part of the assumption. Other observations remain unrestricted. Put \(s\) for the number on the other stack. Missing edges, including triangles used only as padded supports for a path or a single edge, are allowed. If either side has no nonzero edge then its half-difference vanishes.

**Proposition.** Let \(K,L\) be independent binomials with respective parameters \((r,3/4)\) and \((s,3/4)\), where \(r,s\ge1\). Then
\[
 u\le\frac23\,\mathbb E\min(K/r,L/s). \tag{1}
\]

To see independence of the triangle states, mark one previously occurring hat in each triangle that attaches to an earlier one; in a disjoint triangle mark any vertex. Record the two products of the new leaf signs with its marked sign. Conditional on all previously revealed signs and the marked sign, these products form an independent fair pair. Within a disjoint triangle the two products are also independent of the marked sign. Sequential revelation proves that the \(r\) relative pairs are uniform independent elements of a four-point set. Its three nonzero possibilities are the three minority-index states of the triangle, with probability \(1/4\) each. Every edge of that triangle is cut on precisely two of them.

Let \(K\) count the mixed \(X\)-triangles. Conditioned on \(K=k\), any fixed edge of the covering graph is cut with probability \((k/r)(2/3)\); the mixed triangles are a uniform \(k\)-subset and all its nonzero states are uniform. Conditional on all of \(Y\), \(A_f\) is a fixed edge half-difference or zero, so \(\mathbb E[|A_f|\mid K=k,L=l]\le 2k/(3r)\). Exchanging sides gives \(\mathbb E[|B_g|\mid K=k,L=l]\le2l/(3s)\). Pointwise \(A_fB_g\le \min(|A_f|,|B_g|)\), which proves (1). This does not condition the selected edge on the stack on which it is tested.

If \(r=2\), the expression is
\[
 \frac{13}{32}-\frac14\,\mathbb E(1/2-L/s)_+.
\]
It equals \(3/8\) for \(s=1\) and \(51/128\) for \(s=2,3\). Indeed for \(s=2\) only \(L=0\) costs \(1/2\) in the positive part, giving \(1/32\). For \(s=3\) the terms at \(L=0,1\) give \(1/128+(9/64)/6=1/32\). Therefore any bow-tie on one side and a cactus of at most three triangles on the other have \(P\le179/512\), with equality admitted by the two-block witness in [Bow-tie](BOW_TIE.md).

For three triangles on both sides the right side of (1) is
\[
 \frac{2}{9}\frac{63^2+54^2+27^2}{64^2}=\frac{423}{1024}>\frac25.
\]
The count comparison by itself therefore cannot resolve that case. The obstacle is present even in the corresponding fractional crossing relaxation: conditional on any fixed configuration, a uniformly random edge from the \(3r\) edges crosses with probability \(2K/(3r)\), identically on every orientation-refined subcell. Independent uniform proposals on the two sides thus attain the displayed **relaxed minimum of the two conditional activity probabilities** simultaneously at every pair of configurations. This is an obstruction to a proof using only such separate activity marginals. It does not represent a strategy attaining that signed payoff.
