# Claim contract — `INC-CLIQUE-PROBABILITY-001`, version 1

Status: **candidate**. This contract has no promoted dependencies.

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
