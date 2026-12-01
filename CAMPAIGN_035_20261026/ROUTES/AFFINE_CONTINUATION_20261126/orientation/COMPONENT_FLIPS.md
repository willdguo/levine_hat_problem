# Antipodal component mass and pair crossings

**Candidate with direct proof.** Work in a finite game with antipodal choices distinct. All notation is as in the affine checkpoint. Components below refer to the graph of the first player's actual unordered output edges \(r(Y)\), with positive-probability edges. Let \(C(Y)\) denote the component containing \(r(Y)\). Then
\[
 S\le\max\left\{\frac12,\ \max_{C,e}\Pr(C(Y)=C\mid Y\text{ cuts }e)\right\},
\]
where \(e\) varies over physical second-stack edges.

**Proof.** Condition \(X\) on all within-component relative signs, so that only one independent fair sign \(\omega_C\) per component remains. All raw coefficients at all physical test edges are fixed by these flips. Write \(q\) for their maximum. If \(q\le1/2\), every actual signed score is at most \(1/2\). If \(q>1/2\) its maximizing edge \(e\) is unique, and every competing edge has raw score at most \(1-q\): two distinct edge characters agree with each other on exactly half the cube, so the sum of the two coefficients is at most one.

Choose a reference \(X\) before the component flips and a fixed orientation for \(e\). Let \(A\) be the first player's signed half-difference, \(B_e\) the second half-difference for that edge, \(\alpha=\Pr_Y(|A|=1)\), \(T_C=\mathbb E[1_{\{C(Y)=C\}}|AB_e|]\), and \(D_C=\mathbb E[1_{\{C(Y)=C\}}AB_e]\), all for this \(X\). Put \(T=\sum_C T_C\). Since \(Y\) cuts \(e\) with probability \(1/2\), \(q=4T-2\alpha\), \(q/2\le T\le1/2\), and \(|D_C|\le T_C\). At the flipped \(X\), the two possible orientations of edge \(e\) have best signed score \(q-4T+4|\sum_C\omega_C D_C|\). Choosing any other edge gives at most \(1-q\). Hence the conditional mean is at most
\[
 1-q+4\,\mathbb E_\omega \bigl(|\textstyle\sum_C\omega_C D_C|-T+h\bigr)_+,\qquad h=(2q-1)/4.
\]
For the convex even function in this expectation, successively averaging each independent sign allows \(|D_C|\) to be increased to \(T_C\). The expectation is then symmetric and convex in the vector of nonnegative masses. Put \(p_*=\max(1/4,\max_C T_C)\). Among masses summing to \(T\) and each at most \(p_*\), a maximum occurs at a vertex of that capped simplex. At most one entry of a vertex can lie strictly between zero and \(p_*\), since otherwise one may transfer mass both ways between two such entries. Since \(T\le1/2\le2p_*\), its two possible positive entries are \(u=\min(T,p_*)\) and \(v=(T-p_*)_+\). Their random signed sum has absolute value \(T\) or \(T-2v\) with equal probabilities. The conditional signed mean is therefore at most
\[
 \frac12+2(h-2v)_+=\max\{1/2,\ q-4(T-p_*)_+\}
 \le\max(1/2,2p_*).
\]
The last inequality follows from \(T\ge q/2\), which bounds its second entry by \(\min(q,4p_*-q)\). Finally \(T_C\le\Pr(C(Y)=C,\ Y\text{ cuts }e)\). Averaging over the relative signs proves the claim. This proof also gives the stronger conditional estimate with the actual overlap masses \(T_C\), which depend on the relative signs.

**Scope and obstruction.** Every strategy with \(S>3/5\) must have a component with conditional mass \(>3/5\) on some observed edge crossing, on both stacks. A connected row graph satisfies that mass condition automatically. For a bipartite row graph there is a shorter unconditional estimate: use a shift \(h\) crossing every row edge. The sum of raw scores at \(x,x+h\) is bounded by the expected absolute difference of the two assigned edge characters, at most one, so \(S\le J\le1/2\). Consequently matchings and disjoint-star graphs were already covered by a stronger elementary argument. The component bound is relevant also to disconnected graphs containing odd cycles and has the stated conditional, activity-dependent refinement.

**Approximate partitions.** For an arbitrary vertex partition let \(\rho\) be the mass of row edges joining different parts. On that antipodally invariant event, replace the first player's choice by either endpoint of a dedicated pair of unused hats, chosen by a fresh observed sign. Distribute those replacements equally among arbitrarily many disjoint pairs using fresh independent antipodally even bits. The old contribution to \(\mathbb E AB\) on the event was at most \(\rho/2\) since the first player's edge is cut with probability \(1/2\) conditional on \(Y\). The new contribution there is zero against the unchanged second player. The preceding theorem applied to the modified first player therefore gives
\[
 S\le 2\rho +\max\left\{\tfrac12,\ \sup_{B,e}\Pr\bigl(r(Y)\subset B\mid Y\text{ cuts }e\bigr)\right\}.
\]
Here \(B\) ranges over the partition parts; allow two unused observed coordinates in the supremum so that an independent test edge is available. A test touching a fresh coordinate sees the unconditional old within-part mass. Each individual repair pair has conditional mass at most twice its unconditional mass; using arbitrarily many makes this contribution negligible. Cuts within a part may further disconnect it, which only reduces the component masses.
