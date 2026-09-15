# Pre-audit reconstruction brief — `INC-CLIQUE-PROBABILITY-001`, version 1

Status: **candidate**. This brief supplies no promoted dependencies.

Reconstruct a complete proof of the exact theorem in `CLAIM_CONTRACT_v1.md`, using its original graph, its arbitrary edge-label bijection, and its probability on all original independent vertex bits. The accepted input bundle is `STATEMENT.md` at revision `S-0001`, this brief, and `CLAIM_CONTRACT_v1.md`. The candidate proof and author input manifest are not reconstruction inputs.

Definition-only hints:

1. A singleton or two-vertex cut is the edge boundary of a vertex subset of size one or two.
2. Hyperplane components are the connected components, including isolated vertices, of the graph retaining all original vertices and the edges whose labels lie in the kernel of a fixed nonzero binary linear functional.
3. A four-clique is a four-vertex subset whose six pairs are all edges.
