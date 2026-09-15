# Claim contract — ALL-LOW-CONNECTED-001 version 3

Status: **candidate**.

Let \(V=\mathbb F_2^4\) and \(\Omega=(V\setminus\{0\})\times\mathbb F_2\). Let \(\pi\) be any partition of the thirty labelled tokens in \(\Omega\) into \(C\) nonempty classes, and write \(c_\pi(a,b)\) for the class of \((a,b)\). Assume

\[
c_\pi(a,0)\ne c_\pi(a,1)\qquad(a\in V\setminus\{0\}).
\]

Form the undirected class multigraph whose vertices are the original classes and whose edge labelled \(a\) joins \(c_\pi(a,0)\) to \(c_\pi(a,1)\). Assume this graph is connected.

Give each original class an independent uniform bit \(e_c\in\mathbb F_2\). For every \(x\in V\), define

\[
f_e(x)=\sum_{a\in V\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c_\pi(a,b)}\bigl(a\cdot x+b\bmod2\bigr),
\qquad
A_4(\pi)=\mathbb E_e\max_{x\in V}f_e(x).
\]

Each binary value in parentheses is interpreted as the integer zero or one. The expectation includes all \(2^C\) original bit assignments, and the maximum includes all sixteen rows, including zero.

For each nonzero \(z\in V\), let \(H_z=\{a\in V:a\cdot z=0\}\). Restrict each original class by intersection with \((H_z\setminus\{0\})\times\mathbb F_2\), deleting empty intersections without splitting surviving classes or merging different classes. For any such hyperplane \(H\), let \(J_H\) be its surviving class names, and give them independent uniform bits \(\eta_c\in\mathbb F_2\), for \(c\in J_H\). Define its actual restricted score by

\[
A(H)=\mathbb E_\eta\max_{\lambda\in H^*}
\sum_{a\in H\setminus\{0\}}\sum_{b\in\mathbb F_2}
\eta_{c_\pi(a,b)}\bigl(\lambda(a)+b\bmod2\bigr),
\]

where \(H^*\) is the full space of binary linear functionals on \(H\), and the binary values are again interpreted as integers. Every local functional is included. Assume

\[
A(H_z)\leq5\qquad(z\in V\setminus\{0\}).
\]

Then, for every partition satisfying these hypotheses,

\[
A_4(\pi)\leq\frac{171}{16}.
\]

There is no additional restriction on the original class count, class sizes, edge multiplicities, frequency placement, or endpoint orientations. The required output is a complete proof for the entire stated domain. This contract asserts only this connected all-separated, all-local-score-at-most-five theorem; it does not assert the full fixed campaign target or an infinite-game conclusion.

Promoted dependencies are exactly `INC-PUNCTURED-TRIANGLE-UNION-001` version 1, `INC-CLIQUE-BOUND-001` version 1, `INC_RANK_NINE_TREE_v1`, `INC-SPARSE-SHORT-CYCLES-001` version 1, `INC-DENSE-SUPPORT-001` version 1, and `INC-CLIQUE-PROBABILITY-001` version 1. Their full exact statements, source contract identities, and hashes are in `PROMOTED_DEPENDENCIES_v3.md`, SHA256 `3f6367fcada4b6064d62962f72343baed939caa5532a8cc1d801abd5d55bafa4`. There are no other external mathematical dependencies.
