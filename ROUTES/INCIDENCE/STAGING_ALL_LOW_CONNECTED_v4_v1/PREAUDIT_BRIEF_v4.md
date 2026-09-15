# Pre-audit reconstruction brief — ALL-LOW-CONNECTED-001 version 4

Status: **candidate**. The exact contract is `CLAIM_CONTRACT_v4.md`, SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`, reproduced verbatim below. Its six exact promoted statements are supplied in `PROMOTED_DEPENDENCIES_v4.md`, SHA256 `c283ecfcadc02b1543f58fcf9a4f5ab5d5cfe8c3b8f15ce186cc5b506249810a`.

## Exact contract

# Claim contract — ALL-LOW-CONNECTED-001 version 4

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

Promoted dependencies are exactly the following six statements, each at the exact source contract and hash shown:

- `INC-SINGLE-DOUBLE-001` version 1: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178`.
- `INC-CLIQUE-BOUND-001` version 1: `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a`.
- `INC_RANK_NINE_TREE_v1`: `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`.
- `INC-SPARSE-SHORT-CYCLES-001` version 1: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`.
- `INC-DENSE-SUPPORT-001` version 1: `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`, SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`.
- `INC-CLIQUE-PROBABILITY-001` version 1: `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md`, SHA256 `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f`.

Their full exact statements are in `PROMOTED_DEPENDENCIES_v4.md`, SHA256 `c283ecfcadc02b1543f58fcf9a4f5ab5d5cfe8c3b8f15ce186cc5b506249810a`. There are no other external mathematical dependencies.

## Definition hints

1. For any original bit assignment, its complement is the assignment obtained by replacing every original class bit by its opposite.
2. For a real-valued score on a finite row set, its range is its maximum value minus its minimum value.
