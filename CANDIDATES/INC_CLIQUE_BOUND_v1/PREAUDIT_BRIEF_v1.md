# Pre-audit reconstruction brief — `INC-CLIQUE-BOUND-001`, version 1

Status: **candidate**. This brief is frozen with `CLAIM_CONTRACT_v1.md` and `CANDIDATE_PROOF_v1.md` in `CANDIDATES/INC_CLIQUE_BOUND_v1/` before audit. Its claim contract is exactly `CLAIM_CONTRACT_v1.md`; there are no promoted dependencies.

The reconstruction must prove: for every finite connected simple undirected graph \(G\) with exactly \(15\) edges and with \(C\in\{7,8,9\}\) vertices, the number \(k_4(G)\) of four-element vertex subsets spanning a complete graph satisfies
\[
\begin{aligned}
C=7&\implies k_4(G)\le9,\\
C=8&\implies k_4(G)\le6,\\
C=9&\implies k_4(G)\le5.
\end{aligned}
\]
Simple means no loops or repeated edges; edges are unordered pairs of distinct vertices. Each vertex subset is counted once. All graphs with the stated hypotheses are covered.

One definition-only vocabulary hint: neighbor-transfer graph compressions, universal vertices, and triangles.

Authorized mathematical inputs for reconstruction are `STATEMENT.md` version `S-0001`, this exact brief, and this exact claim contract. The reconstruction receives no candidate proof, author input manifest, source proof, audit record, route artifact, or additional mathematical premise. It must produce a complete argument and state its dependencies.
