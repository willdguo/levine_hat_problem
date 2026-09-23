# Pre-audit reconstruction brief — `INC-SMALL-PAIRCUTS-001`, version 1

Status: **candidate**. This frozen brief is intended for a fresh reconstruction context and conveys no candidate-proof premise or verification outcome.

## Exact claim contract

# Claim contract — `INC-SMALL-PAIRCUTS-001`, version 1

Status: **candidate**. Promoted dependencies: none.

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

## Strategy hint

Relevant notions are neighbor-transfer graph compressions, universal vertices, singleton and two-vertex cuts, and hyperplane components.

## Reconstruction deliverable

Write a complete proof from the exact contract and the permitted definitions. State all dependencies explicitly. Do not read the candidate proof, its author manifest, any audit, or any search artifact.
