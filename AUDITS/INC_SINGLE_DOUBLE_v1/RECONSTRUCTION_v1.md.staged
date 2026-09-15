# Independent reconstruction — INC-SINGLE-DOUBLE-001 version 1

Status: **candidate**. This is a complete argument reconstructed from the exact claim contract and accepted theorem-only brief without access to the candidate proof or any audit. Promoted dependencies: none.

## Claim and conventions

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be a finite connected loopless multigraph with exactly fifteen edges and exactly fourteen distinct unordered endpoint pairs. Let \(\ell:E\to V\setminus\{0\}\) be a bijection. Give the original vertices independent uniform bits \(e_i\). For

\[
D(e)=\{\ell(ij):ij\in E,\ e_i+e_j=1\},
\qquad Q_z=\{x\in V:x\cdot z=1\},
\]

we prove

\[
\Pr_e\bigl(D(e)\text{ is contained in no }Q_z, z\in V\setminus\{0\}\bigr)\geq\frac38.
\]

All linear algebra below is over \(\mathbb F_2\). No edge orientation is used. Parallel edges remain distinct labelled edges, but their edge vectors coincide.

## An elementary edge-vector bound

Write \(W=\mathbb F_2^B\), with basis \((u_i)_{i\in B}\). For an unordered pair of distinct vertices \(p=\{i,j\}\), define its edge vector

\[
v_p=u_i+u_j.
\]

We need the following fact: the edge vectors of seven distinct unordered pairs span a subspace of dimension at least four.

To prove it, form the simple graph consisting of the seven pairs and the original vertex set. Let its connected components have vertex counts \(n_1,\ldots,n_k\), including isolated vertices. Within a connected component with \(n\) vertices, the edge-vector span is precisely the even-coordinate-sum subspace on those vertices and therefore has dimension \(n-1\). Indeed, every edge vector has even coordinate sum. Conversely, fix a vertex \(i_0\) of the component. A path from \(i_0\) to any other vertex \(j\) expresses \(u_{i_0}+u_j\) as the sum of the edge vectors along that path. These \(n-1\) vectors are linearly independent, because the coordinate of each \(j\ne i_0\) occurs in only its own vector. This also covers an isolated vertex, with dimension zero.

Since components have disjoint vertex sets, the span dimension is

\[
r=\sum_{h=1}^k(n_h-1).
\]

Put \(r_h=n_h-1\). The number of distinct pairs available within these components is at most

\[
\sum_{h=1}^k\binom{n_h}{2}
=\sum_{h=1}^k\frac{r_h(r_h+1)}2
\leq\frac{r(r+1)}2.
\]

The inequality follows on expanding \(r^2=(\sum_h r_h)^2\): the omitted cross terms are nonnegative integers. If \(r\leq3\), at most six distinct edges are available. Seven distinct pairs therefore force \(r\geq4\), as claimed. This argument allows disconnected graphs and isolated vertices.

## The unique repeated pair

The difference between the total number of edges and the number of distinct pairs is one. Hence exactly one pair occurs twice, and every other pair occurs once. Call the two labels on that repeated pair \(a,b\), and let \(s\in W\) be its edge vector. The labels \(a,b\) are distinct nonzero vectors, so they are linearly independent. Consequently

\[
c=a+b
\]

is nonzero and distinct from both of them. Let \(t\in W\) be the edge vector of the edge labelled \(c\). This edge has a different unordered pair from the repeated pair; otherwise that pair would occur at least three times. Thus \(s\) and \(t\) are distinct nonzero vectors of \(W\), and so are linearly independent.

The random vertex bits define the uniformly random linear functional

\[
\varepsilon:W\to\mathbb F_2,
\qquad \varepsilon\!\left(\sum_i w_i u_i\right)=\sum_i e_iw_i.
\]

In particular, a label belongs to \(D(e)\) exactly when the corresponding edge vector has \(\varepsilon\)-value one. Independence of \(s,t\) implies that all four pairs of values \((\varepsilon(s),\varepsilon(t))\) occur with probability \(1/4\). This can be seen by extending \(s,t\) to a basis of \(W\): a uniformly random linear functional takes independent uniform values on any basis.

Define the two disjoint events

\[
F_{11}=\{\varepsilon(s)=1,\ \varepsilon(t)=1\},
\qquad
F_{10}=\{\varepsilon(s)=1,\ \varepsilon(t)=0\}.
\]

Both have probability \(1/4\).

On \(F_{11}\), all three labels \(a,b,c\) belong to \(D(e)\). No functional on \(V\) can take value one on all three, because \(c=a+b\) would then have value zero. Thus every assignment in \(F_{11}\) contributes to the event in the claim.

It remains to prove that at least half of \(F_{10}\) also contributes.

## The four possible containing affine hyperplanes

On \(F_{10}\), both \(a\) and \(b\) belong to \(D(e)\). Therefore, if \(D(e)\subseteq Q_z\), then necessarily

\[
a\cdot z=b\cdot z=1.
\]

Because \(a,b\) are independent, these two independent equations have exactly four solutions \(z\in V\). Every such solution is nonzero. Denote their set by \(Z\).

For \(z\in Z\), define

\[
H_z=\{x\in V:x\cdot z=0\},
\qquad
R_z=\operatorname{span}_W\{v_{p(f)}:f\in E,\ \ell(f)\in H_z\setminus\{0\}\},
\]

where \(p(f)\) is the unordered endpoint pair of edge \(f\). Since \(z\ne0\), the set \(H_z\setminus\{0\}\) has seven elements, so the displayed span uses seven edges. Neither \(a\) nor \(b\) belongs to \(H_z\), while \(c=a+b\) does. The seven edges consequently have seven distinct endpoint pairs: the only duplicated pair was the pair carrying \(a,b\), and neither of those edges is present. The elementary bound above gives

\[
r_z:=\dim R_z\geq4,
\qquad t\in R_z.
\]

For this fixed \(z\), the condition \(D(e)\subseteq Q_z\) is equivalent to \(\varepsilon\) vanishing on \(R_z\). Indeed, the labels outside \(Q_z\) are precisely the seven nonzero labels in \(H_z\); all their edges must be uncut, and these are exactly the generators of \(R_z\).

We now bound this event after conditioning on \(F_{10}\). The condition \(\varepsilon(t)=0\) means precisely that \(\varepsilon\) descends to a linear functional on the quotient

\[
\overline W=W/\langle t\rangle.
\]

Conditioned on \(\varepsilon(t)=0\), that quotient functional is uniform, since each functional on \(\overline W\) has exactly one pullback to \(W\). Write \(\overline s\) for the image of \(s\), and \(\overline R_z\) for the image of \(R_z\). Independence of \(s,t\) gives \(\overline s\ne0\), and \(t\in R_z\) gives

\[
\dim\overline R_z=r_z-1.
\]

The additional condition defining \(F_{10}\) is that the quotient functional takes value one on \(\overline s\). If \(\overline s\in\overline R_z\), it cannot both take that value and vanish on \(\overline R_z\), so the conditional probability is zero. If \(\overline s\notin\overline R_z\), choose a basis of \(\overline R_z\), adjoin \(\overline s\), and extend to a basis of \(\overline W\). After fixing the value on \(\overline s\) to one, the values on the \(r_z-1\) basis vectors of \(\overline R_z\) remain independent uniform bits. Their simultaneous vanishing therefore has probability \(2^{-(r_z-1)}\). In both cases,

\[
\Pr\bigl(D(e)\subseteq Q_z\mid F_{10}\bigr)
\leq 2^{-(r_z-1)}
\leq\frac18.
\]

All possible containing \(Q_z\) on \(F_{10}\) have \(z\in Z\), and \(Z\) has four elements. The union bound now gives

\[
\Pr\bigl(D(e)\subseteq Q_z\text{ for some }z\ne0\mid F_{10}\bigr)
\leq\sum_{z\in Z}\frac18
=\frac12.
\]

No independence between these four containing events is asserted or required.

## Conclusion and scope check

Let \(N\) be the event that \(D(e)\) is contained in no \(Q_z\) with \(z\ne0\). We proved \(F_{11}\subseteq N\) and \(\Pr(N\mid F_{10})\geq1/2\). Since \(F_{11}\) and \(F_{10}\) are disjoint,

\[
\Pr(N)
\geq\Pr(F_{11})+\Pr(F_{10})\Pr(N\mid F_{10})
\geq\frac14+\frac14\cdot\frac12
=\frac38.
\]

Every probability is taken using the original independent bits on all vertices. Conditioning was performed only within that probability space. The argument does not quotient or identify original random vertex bits. Disconnected auxiliary graphs, isolated vertices in those graphs, a common endpoint between the pairs of \(s\) and \(t\), arbitrary degrees, and arbitrary placements of every label are all covered by the arguments given above. Connectedness of the original graph is allowed but not needed by this proof. Both events used for the lower bound have \(\varepsilon(s)=1\), so their supports are nonempty; the empty support is never counted in the lower bound. There are no token-score or sharpness assumptions and no external mathematical premises.
