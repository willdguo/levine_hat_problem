# Six exact promoted dependency statements — ALL-LOW-CONNECTED-001 version 4

All six exact statements below are **promoted**. This statement-only bundle gives their exact theorem scopes, source contract identities, and hashes.

## `D1` — `INC-SINGLE-DOUBLE-001 version 1`

Status: **promoted**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178`.

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be any finite connected loopless multigraph with exactly fifteen edges and exactly fourteen distinct unordered endpoint pairs. Let \(\ell:E\to V\setminus\{0\}\) be any bijection. Parallel edges are distinct elements of \(E\), with distinct labels.

Assign independent uniform bits \(e_i\in\mathbb F_2\) to all original vertices \(i\in B\). Using binary addition and the standard binary dot product, define

\[
D(e)=\{\ell(ij):ij\in E,\ e_i+e_j=1\},
\qquad
Q_z=\{x\in V:x\cdot z=1\}\quad(z\in V\setminus\{0\}).
\]

For every such graph and every such bijection,

\[
\Pr_e\bigl(D(e)\text{ is contained in no }Q_z\bigr)\geq\frac38.
\]

The probability uses all original independent vertex-bit assignments. The empty support is contained in every \(Q_z\), so it is not counted in the event. There is no additional restriction on the vertex count, vertex degrees, frequency placement, or endpoint orientations, and there is no token-score or local-score hypothesis. The required output is a complete analytic proof of the entire universally quantified statement. There are no external mathematical dependencies.

## `D2` — `INC-CLIQUE-BOUND-001 version 1`

Status: **promoted**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a`.

For every finite connected simple undirected graph \(G=(B,E)\) with exactly \(15\) edges and with \(C=|B|\in\{7,8,9\}\), let \(k_4(G)\) be the number of four-element vertex subsets all of whose two-element subsets are edges. Required conclusions are
\[
\begin{aligned}
C=7&\implies k_4(G)\le9,\\
C=8&\implies k_4(G)\le6,\\
C=9&\implies k_4(G)\le5.
\end{aligned}
\]

Simple means edges are unordered pairs of distinct vertices, without repetitions. Copies are counted by their vertex subsets, not by vertex orderings. Every graph satisfying these hypotheses is quantified, without any additional structure or restrictions. Required output: a complete proof of all three inequalities. Promoted dependencies: none.

## `D3` — `INC_RANK_NINE_TREE_v1`

Status: **promoted**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`.

Let \(W=\mathbb F_2^4\). Let \(G=(X,E)\) be any connected loopless multigraph with exactly ten vertices and fifteen edges, and let \(\lambda:E\to W\setminus\{0\}\) be a bijection. Assume that at least fourteen distinct unordered vertex pairs occur as endpoints of edges of \(G\). Distinct parallel edges, if present, are separate elements of \(E\) and have distinct labels.

Choose \(\varepsilon\) uniformly from \(\mathbb F_2^X\), with one independent fair bit at every vertex, and define
\[
D_\varepsilon=\{\lambda(uv):uv\in E,\ \varepsilon_u+\varepsilon_v=1\}.
\]
For every \(z\in W\setminus\{0\}\), define
\[
Q_z=\{a\in W:a\cdot z=1\},
\]
where the dot product and the addition in the definition of \(D_\varepsilon\) are over \(\mathbb F_2\). Then
\[
\Pr_\varepsilon\!\left[D_\varepsilon\text{ is contained in no }Q_z\right]\ge\frac{201}{512}.
\]
The empty set is contained in every \(Q_z\), so it does not satisfy the event in this inequality. The quantification includes all choices of the graph and of its label bijection, without any condition on endpoint orientations or local hat scores. The required output is a proof of this entire universally quantified inequality.

## `D4` — `INC-SPARSE-SHORT-CYCLES-001 version 1`

Status: **promoted**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`.

Let \(G=(W,E)\) be any finite loopless multigraph with no isolated vertices and exactly fifteen edges. Assume that at least fourteen distinct unordered endpoint pairs are represented by its edges. Let \(\kappa\) denote the number of connected components of \(G\), and assume \(|W|-\kappa\geq10\). Let \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\) be any bijection, where addition and the dot product in \(\mathbb F_2^4\) are taken modulo two.

Choose the bits \((e_w)_{w\in W}\) independently and uniformly from \(\mathbb F_2\). Define
\[
D(e)=\{\lambda(uv):uv\in E,\ e_u\ne e_v\},
\qquad
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}
\quad\bigl(z\in\mathbb F_2^4\setminus\{0\}\bigr).
\]
For every graph and labeling satisfying these hypotheses,
\[
\Pr\!\left(\text{for every }z\in\mathbb F_2^4\setminus\{0\},\ D(e)\not\subseteq Q_z\right)
\geq\frac{13}{32}.
\]

The quantifiers include disconnected graphs, arbitrary vertex degrees, the possible single doubled endpoint pair, every bijective labeling, and every vertex-bit assignment under the stated probability law. The empty set \(D(e)\), if it occurs, is a subset of every \(Q_z\). No score, orientation, sharpness, or equality hypothesis is imposed.

## `D5` — `INC-DENSE-SUPPORT-001 version 1`

Status: **promoted**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`, SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`.

Let \(V=\mathbb F_2^4\). For every finite connected loopless multigraph \(G\) with vertex set \(U\), exactly fifteen edges, and every bijection from its edges to \(V\setminus\{0\}\), assign independent uniform bits \(e_i\in\mathbb F_2\) to the original vertices \(i\in U\). Distinct parallel edges have distinct labels. Let \(C=|U|\), and let \(m\) be the number of distinct unordered endpoint pairs represented by the edges. If the edge labelled \(a\) has endpoints \(i_a\ne j_a\), define

\[
D_e=\{a\in V\setminus\{0\}:e_{i_a}+e_{j_a}=1\},
\qquad
Q_z=\{a\in V\setminus\{0\}:a\cdot z=1\}
\quad(z\in V\setminus\{0\}),
\]

where sums and dot products are in \(\mathbb F_2\). If \(m\leq13\) or \(C\leq6\), then

\[
\Pr_e\bigl(\forall z\in V\setminus\{0\},\ D_e\nsubseteq Q_z\bigr)
\geq\frac38.
\]

The empty support is good, since it is contained in every \(Q_z\). The quantification includes all edge multiplicities, vertex counts, and bijective frequency labellings satisfying the stated graph hypotheses. The probability uses the original independent vertex bits. There are no token-score, local-score, sharpness, orientation, degree, or further graph assumptions.

Required output: a complete analytic proof of this exact probability inequality throughout the stated domain.

## `D6` — `INC-CLIQUE-PROBABILITY-001 version 1`

Status: **promoted**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md`, SHA256 `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f`.

For every finite connected simple graph \(G=(B,E)\) with \(|E|=15\) and \(C=|B|\in\{7,8,9\}\), and every bijection \(\ell:E\to\mathbb F_2^4\setminus\{0\}\), let \(K\) be the number of four-element subsets of \(B\) whose six pairs belong to \(E\). Let \((\varepsilon_v)_{v\in B}\) be independent uniform bits in \(\mathbb F_2\). With the standard binary dot product, define
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\},
\qquad
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}\quad(z\ne0),
\]
and
\[
p(G,\ell)=\Pr\bigl(\nexists z\in\mathbb F_2^4\setminus\{0\}:D_\varepsilon\subseteq Q_z\bigr).
\]
This probability uses all original vertex-bit assignments. The empty support is contained in every \(Q_z\).

The required final outputs, with no additional hypothesis on \(K\), are
\[
\begin{aligned}
C=7&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{41-K}{64},\\
C=8&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{59-K}{128},\\
C=9&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{120-2K}{256}.
\end{aligned}
\]
The inequalities retain their stated meaning if a right-hand side is nonpositive. No conclusion about the maximum possible \(K\), altered graphs, or the full fixed target is a required output.

