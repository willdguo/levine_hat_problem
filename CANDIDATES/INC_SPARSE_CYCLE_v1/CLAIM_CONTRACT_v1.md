# Claim contract — `INC-SPARSE-CYCLE-001` v1

Status: **candidate**.

Let \(G=(W,E)\) be a finite loopless multigraph with no isolated vertices and exactly fifteen edges. Let \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\) be a bijection. Assume that the number of distinct unordered endpoint pairs represented by \(E\) is at least fourteen. Write \(\kappa\) for the number of connected components and \(q=|W|-\kappa\), and assume \(q\geq10\).

Choose independent uniform bits \((e_w)_{w\in W}\). Let
\[
D(e)=\{\lambda(uv):uv\in E,\ e_u\ne e_v\},
\qquad Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}\quad(z\ne0).
\]
The required conclusion, for every such graph and every such bijective labeling, is
\[
\Pr\bigl(D(e)\not\subseteq Q_z\text{ for every }z\ne0\bigr)\geq\frac{25}{64}.
\]
Disconnected graphs, the possible single doubled pair, arbitrary vertex degrees, and every labeling are included. Probability uses all original vertex bits. No score, orientation, sharpness hypothesis, or equality case is asserted.

Promoted dependencies: none. Required output: a complete proof of the universal probability inequality.
