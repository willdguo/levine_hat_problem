# Claim contract — INC-SINGLE-DOUBLE-001 version 1

Status: **candidate**. Promoted dependencies: none.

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
