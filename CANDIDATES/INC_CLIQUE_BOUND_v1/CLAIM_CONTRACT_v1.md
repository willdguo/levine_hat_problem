# Claim contract — `INC-CLIQUE-BOUND-001`, version 1

Status: **candidate**. Candidate identity: `INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md`.

For every finite connected simple undirected graph \(G=(B,E)\) with exactly \(15\) edges and with \(C=|B|\in\{7,8,9\}\), let \(k_4(G)\) be the number of four-element vertex subsets all of whose two-element subsets are edges. Required conclusions are
\[
\begin{aligned}
C=7&\implies k_4(G)\le9,\\
C=8&\implies k_4(G)\le6,\\
C=9&\implies k_4(G)\le5.
\end{aligned}
\]

Simple means edges are unordered pairs of distinct vertices, without repetitions. Copies are counted by their vertex subsets, not by vertex orderings. Every graph satisfying these hypotheses is quantified, without any additional structure or restrictions. Required output: a complete proof of all three inequalities. Promoted dependencies: none.
