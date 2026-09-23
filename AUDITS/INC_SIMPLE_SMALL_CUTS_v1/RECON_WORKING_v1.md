# Proof-blind reconstruction working record, version 1

Status: **candidate**. Exact contract: `INC-SIMPLE-SMALL-CUTS-001`, version 1. Authorized mathematical inputs remain exactly `STATEMENT.md`, `CLAIM_CONTRACT_v1.md`, and `PREAUDIT_BRIEF_v2.md`; no other mathematical files read.

Let \(U\) count distinct graph cuts contained in some affine halfspace, including the empty cut. Let \(I\) count incidences of isolated vertices in the fifteen hyperplane subgraphs, \(N\) count vertices with at least one such incidence, \(a\) count hyperplane subgraphs of graphic rank \(4\), and \(K\) count complete four-vertex subgraphs of \(G\). The proposed complete mechanism is
\[
(C-5)a\le I+K,
\]
and union-incidence counting with the repeated singleton cuts removed. It yields
\[
C=7:\quad U\le16+N+K,
\]
\[
C=8:\quad U\le46+N+\frac{I+4K}{3},
\]
\[
C=9:\quad U\le106+N+I+2K.
\]

An analytic deletion argument through the graph's \(4\)-core gives \(K\le9,6,5\) respectively, using cycle rank to charge each removed clique. Vertex-star linear algebra gives \(I\le42\) for \(C=8\); a degree-count case analysis gives \(I\le37\) for \(C=9\). These bounds imply every requested inequality (and a stronger bound for \(C=7\)).

Current remaining work is writing and internally checking all details of these auxiliary bounds, particularly the exhaustive \(4\)-core cases and the low-degree vertex counting argument. No mathematical gap is deliberately assumed closed by this working record.

The finite exploratory tail-of-cut-size experiment has not been used as a premise. It ruled out that stronger sufficient criterion as an economical proof mechanism and will remain separately recorded as exploratory evidence.
