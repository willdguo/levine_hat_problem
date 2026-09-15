# Five exact dependency statements — draft version 5

This statement-only bundle records the exact theorem scopes and individual current labels. It contains no proof or application instructions.

## `D1` — `INC-PUNCTURED-TRIANGLE-UNION-001 version 1`

Status: **promoted**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md`, SHA256 `41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9`.

Let \(V=\mathbb F_2^4\), let \(a,b\in V\setminus\{0\}\) be distinct, and put \(X=V\setminus\{0,a,b\}\). Let \(W\) be any finite-dimensional vector space over \(\mathbb F_2\), and let \(f:X\to W\setminus\{0\}\) be any map whose values span \(W\). Write \(r=\dim W\). Choose a linear functional \(\lambda\) uniformly from the dual space \(W^*\). Define the event

\[
E_f=\bigl\{\lambda\in W^*:\text{there exist distinct }x,y\in X
\text{ with }x+y\in X\text{ and }
\lambda(f(x))=\lambda(f(y))=\lambda(f(x+y))=1\bigr\}.
\]

For every such choice of \(a,b,W,f\), the following implications hold:

\[
r\geq5\ \Longrightarrow\ \Pr(E_f)\geq\frac18,
\qquad
r\geq6\ \Longrightarrow\ \Pr(E_f)\geq\frac7{32}.
\]

The map \(f\) need not be injective. All probabilities use the uniform distribution on the entire original dual space \(W^*\). The required output is a mathematical proof of both implications for all the stated objects. No graph-realizability hypothesis is imposed, and no conclusion about the full fixed hat-problem statement is part of this contract.

## `D2` — `INC-SMALL-PAIRCUTS-001 version 1`

Status: **candidate**. Promoted dependencies: none.

Exact contract: `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `5ca0c3005b69b0e4a93178bb3a43586d924ff1f54641ef6f2f6ee26bf3434f26`.

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be any finite connected simple graph with \(|E|=15\) and \(C=|B|\in\{7,8,9\}\), and let \(\ell:E\to V\setminus\{0\}\) be any bijection. For independent uniform vertex bits \(\varepsilon_v\in\mathbb F_2\), define
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\}.
\]
For each \(z\in V\setminus\{0\}\), put \(Q_z=\{a\in V:a\cdot z=1\}\), using the binary dot product, and define
\[
p(G,\ell)=\Pr\bigl(\text{there is no }z\in V\setminus\{0\}\text{ such that }D_\varepsilon\subseteq Q_z\bigr).
\]
The required output is a complete proof, for every such graph and every such bijection, of
\[
\begin{aligned}
C=7&\implies p(G,\ell)\ge\frac12,\\
C=8&\implies p(G,\ell)\ge\frac{53}{128},\\
C=9&\implies p(G,\ell)\ge\frac{110}{256}.
\end{aligned}
\]
The probability includes all \(2^C\) original vertex-bit assignments. The empty support is contained in every \(Q_z\). No condition on the labels beyond bijectivity is imposed. No conclusion about token scores or the full fixed hat-problem statement is part of this contract.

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

Status: **candidate**. Promoted dependencies: none.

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

