# Exact comparison — `INC-SPARSE-CYCLE-001` v1

Verdict: **NONVALIDATING — a new candidate requires its own cadence because the reconstruction changes the terminal counting mechanism.**

Claim status: **candidate**. This record neither refutes the contracted theorem nor upgrades either proof to verifier-backed status. The reconstruction is mathematically correct for the exact contract and proves an additional stronger numerical conclusion. The failure is the exact-version comparison gate, not a mathematical counterexample.

## Immutable versions and input boundary

This comparison binds precisely the candidate proof, claim contract, accepted reconstruction brief, author manifest, reconstruction, and reconstruction manifest identified in `COMPARISON_INPUT_MANIFEST_v1.md`, together with the fixed `STATEMENT.md`. All seven supplied SHA256 values matched the bytes read. The author manifest was read only as a manifest; its provenance reference was not followed. No source proof, checklist, hostile audit, leakage record, prior comparison, route, registry, other worker content, or promoted-dependency file was read. The supplied promoted-dependency list is empty.

## Exact claim and hypothesis mapping

| Contract item | Candidate implementation | Reconstruction implementation | Assessment |
| --- | --- | --- | --- |
| A finite loopless multigraph with fifteen edges and no isolated vertices | The first paragraph invokes precisely the contracted graph; all subsequent cycle spaces refer to its actual edges. | The opening claim restates all these assumptions. Auxiliary restriction and deletion graphs may have isolated vertices, which the dimension proof includes. | Same global object. |
| At least fourteen distinct unordered endpoint pairs | Used to conclude that the graph is simple or has a unique doubled pair. | Used to derive the same exhaustive alternatives, and to obtain a simple graph by deleting one edge in the second alternative. | Same multiplicity range; no hidden simplicity assumption. |
| A bijection onto the fifteen nonzero labels of \(\mathbb F_2^4\) | Every hyperplane restriction has seven edges; supports use actual distinct labels. | Exactly the same uses of bijectivity. | Every bijective labeling is covered, with no quotient or symmetry assumption. |
| \(q=|W|-\kappa\geq10\) | The cycle dimension is \(\beta=15-q\), hence \(0\leq\beta\leq5\). | The same dimension is named \(c=15-q\), hence \(0\leq c\leq5\). | Identical parameter and quantifier range. |
| Independent fair bits on all original vertices | Local event probabilities count assignments on the whole original vertex set. | Local event probabilities also count assignments on the whole original vertex set. | Original probability law is preserved. |
| \(D(e)\) is the set of labels of edges with unequal endpoint bits | Used literally to identify complement-of-hyperplane containment with equality on every restricted edge. | Used literally for the same event identity. | Same random object. |
| Every nonzero \(z\), with \(Q_z=\{a:a\cdot z=1\}\) | The union is over all fifteen nonzero vectors. | The union is over the same fifteen vectors. | Same universal conclusion after taking the complement. |
| Required lower bound \(25/64\) | Obtained from an incidence upper bound of \(78\). | Obtained as a consequence of the stronger lower bound \(13/32=26/64\), using an incidence upper bound of \(76\). | The required conclusion is proved; the extra stronger claim is not part of the frozen candidate contract. |
| No orientation, score, sharpness, or equality hypothesis | None used. | None used. | No scope restriction or imported hypothesis. |
| No promoted dependencies; complete proof required | Self-contained cycle-space and sum-free-set arguments. | Self-contained cycle-space and triangle-count arguments. | No changed external dependency. |

The assumption excluding global isolated vertices is harmlessly stronger than needed by either proof. Neither proof removes vertices in a way that changes the random-bit law. Disconnected graphs and arbitrary degrees are included throughout.

## Mathematical correctness of the reconstruction

The following checks are direct mathematical checks of the frozen reconstruction, not computational evidence or a promotion of its new auxiliary claims.

1. **Cycle-space dimension.** The spanning-forest proof is valid for a disconnected loopless multigraph and for locally isolated vertices. Every nonforest edge supplies a distinct fundamental cycle, including a possible two-edge parallel cycle. Eliminating the nonforest edges leaves an even subset of a forest, which is empty by the leaf argument. Thus \(\dim\mathcal C(K)=m_K-n_K+k_K\), and the reconstruction's \(c=15-q\) is correct. Nonnegativity follows from the displayed basis proof, rather than an extra graph assumption.

2. **Triangles through one edge of a simple graph.** For a fixed edge \(uv\), triangles \(uvw\) with distinct common neighbors \(w\) are linearly independent: the edge \(uw\) is present in exactly one of these vectors. Thus their number is at most the cycle-space dimension \(s\). This argument remains valid in a disconnected graph and does not confuse vertex count with cycle-space rank.

3. **The triangular bound.** The induction proving \(T(K)\leq s(s+1)/2\) is valid. Its base case has no nonzero cycle vectors and hence no triangles. If a triangle exists, deleting an edge of that triangle leaves its endpoints connected by the other two edges, and consequently preserves the component count. The cycle dimension decreases by one. At most \(s\) triangles are lost, so the induction closes with the claimed arithmetic. If no triangle exists, the inequality already holds.

4. **Short even edge sets.** A single nonloop edge is not even. Two distinct edges form an even set exactly when they are parallel. For three selected edges, every degree is at most three; because positive even degrees must therefore be two and the degree sum is six, precisely three vertices participate, forming a triangle. This exhausts the supports of sizes at most three.

5. **Unique doubled pair.** With fifteen edges and at least fourteen endpoint pairs, the only nonsimple possibility is one pair of multiplicity two, with all other pairs of multiplicity one. Deleting one edge from that pair changes neither vertex nor component count and produces a simple graph of cycle dimension \(s=c-1\). Its triangles not using that pair lift once; its triangles using the pair lift twice. There is exactly one even two-edge subset. Hence the reconstruction's identity \(B(G)=1+T(K)+t\) is exact. The edgewise triangle bound yields \(t\leq s\), including \(s=0\). Substituting \(s=c-1\) gives \(1+s(s+1)/2+s=c(c+1)/2\). The simple case gives the same upper bound without the extra term. Thus the reconstruction has established its short-support estimate throughout the allowed range.

6. **Hyperplane incidence.** Every \(H_z\) has seven nonzero labels, and retaining all vertices in \(G_z\) gives the correct probability \(2^{k_z-|W|}=2^{-7+c_z}\). Extending edge indicators by zero identifies \(\mathcal C(G_z)\) exactly with global even subsets supported there. The annihilator of a rank-\(r\) label span has \(2^{4-r}-1\) nonzero vectors, so the double-counting identity is correct. The zero vector contributes fifteen. A nonzero cycle vector uses at least two edges, whose distinct nonzero binary labels are independent; its label rank is therefore at least two. If that rank equals two, at most three labels occur. Consequently the displayed estimate by \(1+2\mathbf1_{\{|\operatorname{supp}(y)|\leq3\}}\) is valid for every nonzero vector, including short supports of rank three and long supports of rank four.

7. **Numerical and probability conclusion.** The preceding estimates give \(\sum_{z\ne0}2^{c_z}\leq14+2^c+c(c+1)\). For every integer \(0\leq c\leq5\), the right side is at most \(14+32+30=76\). The union bound then gives complement probability at least \(1-76/128=13/32\), which implies the required \(25/64\). The zero cut is included in all relevant containment events. No assertion of independence between different hyperplanes is made. The upper-bound direction for the union, and the reversal to a lower bound after complementing, are correct.

There is no mathematical defect identified in the reconstruction. The stronger numerical bound would be a valid candidate claim if frozen in a new package; this comparison record does not complete its verification cadence.

## Mechanism mapping and the decisive divergence

The accepted brief gives two broad hints: binary cycle-space incidence with frequency hyperplanes, and elementary finite vector-space counting of supports permitted by the multiplicity hypothesis. Both arguments satisfy those broad hints. Merely satisfying these hints and having the same final conclusion does not establish that the reconstruction validates the exact candidate mechanism.

The common part of the arguments is substantive and exact:

- Both convert containment in some \(Q_z\) into a union of no-crossing events on seven-edge restrictions.
- Both count those events with the cycle-space dimension on the original vertex set.
- Both double-count global cycle vectors lying in frequency hyperplanes and isolate frequency rank two as the expensive contribution.

The terminal bound, however, is obtained by different mathematical mechanisms:

| Candidate v1 | Reconstruction v1 | Consequence for exact comparison |
| --- | --- | --- |
| Select only cycle vectors whose actual frequency-label span has rank two. | Count every even subset with at most three edges, regardless of its actual label rank. | The counted extremal family changes from a label-dependent set to a purely graph-theoretic set. |
| Prove that this rank-two family is sum-free, using the geometry of two-dimensional frequency subspaces and the xor calculation for a parallel pair plus a triangle. | Prove a bound on graph triangles by independence of triangles through an edge, deletion of a cycle edge, and induction on cycle dimension; then correct for the doubled pair. | The candidate's central additive-combinatorial lemma is neither reproduced nor used; a different structural lemma supplies the bound. |
| Translate a nonempty sum-free set by one of its elements to bound its size by half of the cycle space. | Bound all short supports by a quadratic polynomial in cycle dimension. | These are different extremal estimates, not renamed variables or an algebraic rearrangement of the same counting proof. |
| Obtain \(N_2\leq2^{\beta-1}\), hence an incidence bound of \(78\) for \(\beta\leq5\). | Obtain \(N_2\leq B(G)\leq c(c+1)/2\), hence an incidence bound of \(76\) for \(c\leq5\). | The reconstructed stronger estimate bypasses the need for the candidate's sum-free mechanism. |

The decisive reason for NONVALIDATING is this replacement of the terminal extremal argument. It is not the mere occurrence of a stronger intermediate constant. I have no authorized hostile-audit record and make no assertion that a particular step was disputed there. Instead, the divergence is visible directly in the two supplied proofs.

For completeness, direct examination finds the candidate's sum-free argument plausible and mathematically sound: two distinct rank-two triangle label sets are distinct binary lines and share at most one label; their symmetric difference therefore has too many labels to have rank two. A unique parallel-pair vector cannot share both its edges with a graph triangle, and sharing one edge leaves three labels with nonzero xor. The half-space-size translate bound then applies. This direct comparison-side check is not an independent reconstruction of that mechanism and does not replace the missing exact-version reconstruction gate.

## Required disposition

Do not use `RECONSTRUCTION_v1.md` and this record to promote `CANDIDATE_PROOF_v1.md`. Freeze the reconstruction's graph-triangle-counting proof, with its own exact claim and pre-audit brief, as a new candidate if the campaign wishes to use it. That new candidate requires its own leakage check, hostile audit, proof-blind reconstruction, exact comparison, and any required supplements.

The original candidate remains **candidate**. This verdict is not a refutation or a route-closing obstruction. No other candidate, reconstruction, or campaign claim has been read or assessed.
