# Exact claim contract — `INC_RANK_NINE_TREE_v1`

Status: **candidate**.

Promoted dependencies: none.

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
