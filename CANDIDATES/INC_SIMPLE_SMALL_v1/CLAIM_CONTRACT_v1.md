# Claim contract — INC-SIMPLE-SMALL-001 version 1

Status: **candidate**.

Promoted dependencies: none.

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be a finite connected simple graph with \(15\) edges and \(C=|B|\in\{7,8,9\}\) vertices. Let \(\ell:E\to V\setminus\{0\}\) be any bijection. Assign independent uniform bits \(\varepsilon_v\in\mathbb F_2\) to all vertices \(v\in B\), and define the crossing-frequency support

\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\}.
\]

For \(z\in V\setminus\{0\}\), put \(Q_z=\{a\in V:a\cdot z=1\}\), where the dot product is binary, and define

\[
p(G,\ell)=\Pr\bigl(\text{there is no }z\in V\setminus\{0\}
\text{ such that }D_\varepsilon\subseteq Q_z\bigr).
\]

For every such graph and every such bijection,

\[
\begin{aligned}
C=7&\implies p(G,\ell)\geq\frac38,\\
C=8&\implies p(G,\ell)\geq\frac{25}{64},\\
C=9&\implies p(G,\ell)\geq\frac{93}{256}.
\end{aligned}
\]

The empty support is contained in every \(Q_z\). The probability is taken over all \(2^C\) original vertex-bit assignments. No condition on the frequency labelling beyond bijectivity is imposed. The required output is a complete mathematical proof of all three implications. No conclusion about token scores or the full fixed hat-problem statement is included in this contract.
