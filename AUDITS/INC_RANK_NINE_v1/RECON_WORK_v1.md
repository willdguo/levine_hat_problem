# Original reconstruction work — `INC_RANK_NINE_v1`, work `v1`

Status: **candidate**.

Inputs are exactly those recorded in `RECON_INPUT_MANIFEST_v1.md`. No additional external mathematical inputs were read.

The cut-space formulation gives the following sufficient condition: find a spanning tree whose nine frequency labels do not contain any complete affine halfspace \(Q_z\). The cut bits on that tree are nine independent fair bits. Counting the subsets of its label set that lie in some \(Q_z\) then bounds the original containment event from above.

Original exploratory computation in `EVIDENCE/INC_RANK_NINE_RECON_v1/spanning_set_counts_v1.py`, with output in `spanning_set_counts_v1.log`, finds the possible counts for nine-element frequency sets to be \(229,241,256,263,329\). This observation is not used as a premise below. A direct weaker bound of \(311\) suffices for the contract and has an elementary proof.

For a nine-element frequency set \(S\) with no \(Q_z\subseteq S\), let \(l\) count triples summing to zero and \(n_j\) count halfspaces meeting \(S\) in \(j\) points. The exact number of compatible subsets of sizes at most four is \(256-7l\). A compatible subset of at least five points spans the full frequency space and has exactly one containing halfspace. Consequently the exact total is
\[
256-7l+n_5+7n_6+29n_7.
\]
There is at most one seven-point intersection. If one exists, its missing halfspace point and the two points outside that halfspace show \(n_6\leq2\), giving total at most \(311\). Otherwise \(n_6\leq9\), by counting pairs in halfspaces, and \(l\geq3\), by pairing the other fourteen nonzero frequencies under translation by each point of \(S\); the total is at most \(304\).

Every spanning tree cannot contain a complete halfspace. Tree exchanges change just one edge, whereas two distinct complete halfspaces have union of size twelve; hence, if every tree contained a halfspace, the same eight edges would occur in every tree. Those eight edges would all be bridges. Removing them would leave nine components on ten vertices, forcing all seven remaining edges onto one unordered vertex pair. This contradicts the assumption of at least fourteen distinct endpoint pairs.

The resulting original proof is written in full in `RECONSTRUCTION_v1.md`. It proves the stronger sufficient bound \(201/512\), hence the contract's \(99/256\), without relying on the computation. Its mechanism uses the cut space, cycle exchanges between spanning trees, frequency-hyperplane vanishing, and the bridge-induced rank-one remainder.
