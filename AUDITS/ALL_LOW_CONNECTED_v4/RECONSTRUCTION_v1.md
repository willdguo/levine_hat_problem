# Independent reconstruction — ALL-LOW-CONNECTED-001 version 4

Status: **candidate**. Reconstruction version: `RECONSTRUCTION_v1`.

This argument was constructed from the four inputs recorded in `RECONSTRUCTION_INPUT_MANIFEST_v1.md`. It is bound to `CLAIM_CONTRACT_v4.md`, SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`, and accepted `PREAUDIT_BRIEF_v4.md`, SHA256 `62f449a434e6a832b40c5934213ee4294e7272a5ce6feef37543acba6d47c009`. No candidate proof or audit was available to this reconstruction. This is a complete argument for the specified theorem, not a verdict on an unseen proof. The only external mathematical premises are the six promoted statements in the authorized statement-only bundle; every argument newly supplied here has status **candidate**.

## Statement and original objects

Let \(V=\mathbb F_2^4\), and let \(\pi\) be any partition of \((V\setminus\{0\})\times\mathbb F_2\) into \(C\) nonempty original classes, satisfying \(c_\pi(a,0)\ne c_\pi(a,1)\) for every nonzero \(a\). Assume its class multigraph is connected: it has one vertex for each original class and one edge labelled \(a\) between \(c_\pi(a,0)\) and \(c_\pi(a,1)\). There are precisely fifteen distinct labelled edges, and there are no loops. Parallel edges are allowed.

For independent uniform original class bits \(e=(e_c)\), define
\[
f_e(x)=\sum_{a\ne0}\sum_{b\in\mathbb F_2}
e_{c_\pi(a,b)}[a\cdot x+b]_2,
\qquad A_4(\pi)=\mathbb E_e\max_{x\in V}f_e(x),
\]
where \([t]_2\) is the integer representative zero or one of a binary value. All sixteen rows, including zero, occur in each extremum, and the expectation is uniform over all \(2^C\) original assignments.

Let \(\mathcal H=\{H_z:z\in V\setminus\{0\}\}\), where \(H_z=\{a:a\cdot z=0\}\). These are fifteen distinct three-dimensional subspaces. For \(H\in\mathcal H\), retain the original class names after intersection with \((H\setminus\{0\})\times\mathbb F_2\), deleting empty intersections. Let \(J_H\) be the surviving class names. For \(\lambda\in H^*\), put
\[
F_{H,e}(\lambda)=\sum_{a\in H\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c_\pi(a,b)}[\lambda(a)+b]_2.
\]
Assume the actual restricted scores of the contract satisfy \(A(H)\le5\) for every \(H\in\mathcal H\), using independent uniform bits on \(J_H\) and all \(\lambda\in H^*\). We prove \(A_4(\pi)\le171/16\), with no further restriction on classes, multiplicities, labels, or orientations.

## Complementation expresses scores through ranges

Define the nonnegative integer ranges
\[
R(e)=\max_{x\in V}f_e(x)-\min_{x\in V}f_e(x),
\qquad
R_H(e)=\max_{\lambda\in H^*}F_{H,e}(\lambda)
       -\min_{\lambda\in H^*}F_{H,e}(\lambda).
\]
Let \(\bar e_c=1-e_c\) for every original class. For any binary input, the two complementary token values at a frequency sum to one. Consequently
\[
f_{\bar e}(x)=15-f_e(x),\qquad
F_{H,\bar e}(\lambda)=7-F_{H,e}(\lambda).
\]
The assignment law is invariant under \(e\mapsto\bar e\), so
\[
\mathbb E_e R(e)=2A_4(\pi)-15.
\tag{1}
\]
The marginal law of \((e_c)_{c\in J_H}\) is exactly the independent uniform law in the definition of \(A(H)\). Classes absent from \(H\) have no effect; a surviving original class is neither split nor duplicated. The same complement calculation therefore gives
\[
\mathbb E_e R_H(e)=2A(H)-7\le3.
\tag{2}
\]
No independence between different hyperplane restrictions has been asserted or used.

## A deterministic range deficit

For each original assignment set
\[
D_e=\{a\in V\setminus\{0\}:e_{c_\pi(a,0)}\ne e_{c_\pi(a,1)}\},
\qquad Q_z=\{a\in V:a\cdot z=1\}.
\]
Let \(B(e)\) be the event that \(D_e\) is contained in no \(Q_z\), with \(z\ne0\). In particular, the empty support does not satisfy \(B\).

First, if \(D_e\cap H\ne\varnothing\), then \(F_{H,e}\) is nonconstant and hence \(R_H(e)\ge1\). To justify nonconstancy for arbitrary repeated class names, define \(\chi_a(\lambda)=(-1)^{\lambda(a)}\). Directly expanding the two token values gives
\[
F_{H,e}(\lambda)=\frac12\sum_{a\in H\setminus\{0\}}
\left(e_{c_\pi(a,0)}+e_{c_\pi(a,1)}\right)
+\frac12\sum_{a\in H\setminus\{0\}}
\left(e_{c_\pi(a,1)}-e_{c_\pi(a,0)}\right)\chi_a(\lambda).
\]
For nonzero \(a\), the mean of \(\chi_a\) over \(H^*\) is zero: translation by a functional taking value one on \(a\) pairs opposite signs. Applying the same argument to \(a+a'\) shows that the mean of \(\chi_a\chi_{a'}\) is zero for \(a\ne a'\) and one for \(a=a'\). Thus
\[
\frac18\sum_{\lambda\in H^*}F_{H,e}(\lambda)\chi_a(\lambda)
=\frac12\left(e_{c_\pi(a,1)}-e_{c_\pi(a,0)}\right).
\]
This is nonzero when \(a\in D_e\cap H\), whereas it would vanish if \(F_{H,e}\) were constant. The claim follows; the integer-valuedness of \(F_{H,e}\) gives the stated unit range lower bound. Distinct frequencies give distinct characters even when their endpoint classes coincide.

For a row \(x\), write \(\rho_H(x)\) for the functional \(a\mapsto a\cdot x\) on \(H\). This map from \(V\) onto \(H^*\) is surjective: extend a basis of \(H\) to a basis of \(V\), extend a functional to that basis, and use the nondegeneracy of the standard dot product. In particular all local functionals are present. Every nonzero frequency \(a\) belongs to exactly seven members of \(\mathcal H\), since the equation \(a\cdot z=0\) has eight solutions, one of which is zero. Therefore, for every \(e,x\),
\[
\sum_{H\in\mathcal H}F_{H,e}(\rho_H(x))=7f_e(x).
\tag{3}
\]
Choose a maximizing row \(x_+\) and a minimizing row \(x_-\) with \(x_+\ne x_-\). If the score is nonconstant every such pair is distinct; if it is constant any two distinct rows are such a pair. Set \(z=x_++x_-\ne0\). For every \(H\), the quantity
\[
R_H(e)-\left(F_{H,e}(\rho_H(x_+))-F_{H,e}(\rho_H(x_-))\right)
\]
is nonnegative, since the difference of any two function values does not exceed the range. Summing these inequalities using (3) shows
\[
\sum_{H\in\mathcal H}R_H(e)-7R(e)\ge0.
\]
For the particular hyperplane \(H_z\), the two restricted functionals coincide, since \(a\cdot(x_++x_-)=0\) for \(a\in H_z\). Hence its contribution to the displayed nonnegative sum is exactly \(R_{H_z}(e)\).

If \(B(e)\) holds, then \(D_e\nsubseteq Q_z\), so some nonzero \(a\in D_e\) has \(a\cdot z=0\). Thus \(D_e\cap H_z\ne\varnothing\), and the character argument gives \(R_{H_z}(e)\ge1\). We have proved the pointwise inequality, valid for every original assignment including constant-score and empty-support assignments,
\[
7R(e)\le\sum_{H\in\mathcal H}R_H(e)-\mathbf1_{B(e)}.
\tag{4}
\]

## The six promoted premises cover every original connected graph

Let \(G\) be the original class multigraph, and let \(m\) be its number of distinct unordered endpoint pairs. It is finite, connected and loopless, has fifteen edges, and every original class is incident to an edge because it contains a token. The map sending its edge labelled \(a\) to \(a\) is a bijection onto \(V\setminus\{0\}\). Its independent vertex bits are precisely the original \(e_c\). Accordingly, each support and probability in the promoted dependencies is exactly \(D_e\) and \(\Pr_e(B)\), without modifying a graph, merging vertices, changing the probability space, or using the local-score hypotheses. Write \(p=\Pr_e(B)\).

The following exhaustive cases establish \(p\ge3/8\).

1. If \(m\le13\) or \(C\le6\), apply `D5`, `INC-DENSE-SUPPORT-001 version 1`, to this original graph and labeling. All its hypotheses were just verified, and its conclusion is \(p\ge3/8\).

2. Otherwise \(m\in\{14,15\}\) and \(C\ge7\). If \(m=14\), apply `D1`, `INC-SINGLE-DOUBLE-001 version 1`: the connected loopless original graph has exactly fifteen edges and exactly fourteen represented pairs. This gives \(p\ge3/8\), including every original vertex count and both orientations of the parallel edges.

3. In the remaining cases \(m=15\), so the graph is simple: each of its fifteen edges has a different endpoint pair. For \(C\in\{7,8,9\}\), let \(K\) count its four-element complete vertex subsets. Applying `D2`, `INC-CLIQUE-BOUND-001 version 1`, to this same connected simple graph gives the respective bounds \(K\le9,6,5\). Applying `D6`, `INC-CLIQUE-PROBABILITY-001 version 1`, to this same graph, labeling and original bits, and substituting those bounds, gives
\[
\begin{aligned}
C=7&:\quad p\ge\frac{41-K}{64}\ge\frac{32}{64}=\frac12\ge\frac38,\\
C=8&:\quad p\ge\frac{59-K}{128}\ge\frac{53}{128}\ge\frac{48}{128}=\frac38,\\
C=9&:\quad p\ge\frac{120-2K}{256}\ge\frac{110}{256}\ge\frac{96}{256}=\frac38.
\end{aligned}
\]
The number \(K\) in both premises counts exactly the same unordered four-element vertex subsets.

4. If \(m=15\) and \(C=10\), apply `D3`, `INC_RANK_NINE_TREE_v1`. Its ten-vertex, fifteen-edge, connected loopless hypotheses hold, as does its requirement of at least fourteen represented endpoint pairs. Its arbitrary bijective labeling and original vertex-bit law are the present ones. It yields
\[
p\ge\frac{201}{512}\ge\frac{192}{512}=\frac38.
\]

5. If \(m=15\) and \(C\ge11\), apply `D4`, `INC-SPARSE-SHORT-CYCLES-001 version 1`. The graph has no isolated vertices, exactly fifteen edges, at least fourteen represented pairs, and exactly \(\kappa=1\) component. Thus \(C-\kappa=C-1\ge10\), as required. Its labeling and bit law again coincide with the original ones. It yields
\[
p\ge\frac{13}{32}\ge\frac{12}{32}=\frac38.
\]

These cases exhaust all possible \(m\le15\) and all integer original class counts. Every separation assumption, including the exclusion of loops, is applied to the original partition. There is no unproved compatibility or realization condition between graph labels and scores.

## Conclusion for the precise contract

Taking expectations in (4), using (2) for all fifteen hyperplanes and the probability bound just proved, gives
\[
7\mathbb E_eR(e)\le\sum_{H\in\mathcal H}\mathbb E_eR_H(e)-p
\le45-\frac38=\frac{357}{8}.
\]
Consequently \(\mathbb E_eR(e)\le357/56=51/8\). Equation (1) now gives
\[
A_4(\pi)=\frac{15}{2}+\frac12\mathbb E_eR(e)
\le\frac{15}{2}+\frac{51}{16}=\frac{171}{16}.
\]
This proves the entire connected, all-separated, all-actual-local-scores-at-most-five claim in `CLAIM_CONTRACT_v4.md`. It does not assert the campaign target for other partitions or an infinite-game conclusion.

## Actual dependency declaration

All six supplied promoted statements are used, each at its exact version and source-contract identity in `PROMOTED_DEPENDENCIES_v4.md`: `D5` in case 1; `D1` in case 2; `D2` and `D6` in case 3; `D3` in case 4; and `D4` in case 5. The complementation identities, hyperplane incidence count, local character calculation, deterministic deficit, case coverage and final arithmetic are proved in this reconstruction. No source proofs, other mathematical files, web sources, calculations by a program, or additional mathematical premises were used.
