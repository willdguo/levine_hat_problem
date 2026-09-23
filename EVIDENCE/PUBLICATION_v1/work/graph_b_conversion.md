# Graph publication conversion, bundle B

This record covers a publication translation only. It adds no mathematical argument, computational premise, or research claim. The author read all six source files below in full, wrote the three LaTeX sections, and read those sections back in full. An independent fidelity check and the combined document build are assigned to the root. No original source, contract, campaign-state file, or other agent's section was edited. No mathematical computation or PDF build was run.

## Exact source versions

| Source | SHA256 |
| --- | --- |
| `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md` | `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe` |
| `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md` | `10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md` | `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md` | `443547080c7a59ad6e9e827b7dcbd5d0ff3db6e80e373e338e8aaaffbc7b35e4` |
| `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md` | `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f` |
| `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md` | `012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06` |

## Frozen conversion outputs

| Output | SHA256 | Main theorem label |
| --- | --- | --- |
| `PROOF/sections/graph_ranknine.tex` | `0b6666b7c0ab552af8a4e59ede9450edae3cc44f4c54e8135028cbf0eb9a9ad0` | `ranknine:cut-bound` |
| `PROOF/sections/graph_cliques.tex` | `d4d4a67fa13763f29f5400db1efb368011efe4f24d4e7235f1f77fa841e1d072` | `cliques:bound` |
| `PROOF/sections/graph_probability.tex` | `4cd42927ade834973e1cd1b86a006e71d673a6ff7eef9e03ba2ab3135aa5c759` | `probability:bound` |

## Source-to-output mapping

### Rank-nine tree argument

`INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md` maps in order to `graph_ranknine.tex`:

- Exact theorem and conventions: theorem `ranknine:cut-bound`, including the arbitrary label bijection, the loopless multigraph, all ten original vertex bits, distinct parallel labels, the fourteen-pair assumption, and the empty-set convention.
- Count on nine frequency labels: lemma `ranknine:counting`. The translation retains the compatibility tests for every subset size up to four, the zero-sum-triple extension count, the spanning and uniqueness arguments for subsets of size at least five, and the exact identity for \(N(S)\). Both \(n_7=1\) and \(n_7=0\) cases, the normal-vector equations, the pair double count, the incidence proof of \(l\ge3\), and every displayed numerical bound are present.
- Spanning-tree lemma: lemma `ranknine:tree`. The exchange argument includes two-edge multigraph cycles, the unique-halfspace propagation, the bridge argument, the nine-component count, and the contradiction with fourteen distinct endpoint pairs.
- Random-cut application: proof of `ranknine:cut-bound`. It retains the hyperplane interpretation, exactly two vertex-bit preimages for every tree assignment, the uniform subset distribution, the event containment, and the complementary probability.

### Four-clique extremal argument

`INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md` maps in order to `graph_cliques.tex`:

- The theorem and simple-graph and clique-counting conventions: theorem `cliques:bound` and its immediately preceding definitions.
- Neighbor transfers: lemma `cliques:transfer` and the following iteration. The translation retains edge distinctness and preservation, replacement walks for connectedness, the injection from destroyed to newly created four-cliques, the shortest-path construction, strict degree increase, and finite termination at a universal vertex.
- Residual graph: equation `cliques:residual`, including the possibility of isolated vertices and the complete count separating cliques through the universal vertex from those avoiding it.
- Triangle estimates: lemma `cliques:triangles`, including the full constant table, the two degree-sum contradictions, every possible positive degree, the deletion recurrence, and every row and entry of the recurrence table.
- Four-clique estimates: lemma `cliques:small-graphs`, retaining the two-clique intersection count and the complete nine-edge classification, including isolated vertices outside the five-vertex union and exclusion of any third clique.
- Conclusion: proof of `cliques:bound`, retaining all three residual edge counts and all three resulting inequalities.

### Hyperplane-component probability argument

`INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md` maps in order to `graph_probability.tex`:

- Exact theorem: `probability:bound`, preserving every graph, label, probability, and empty-support convention, and preserving the absence of any extra bound on \(K\).
- Original cut multiplicities: equation `probability:cut-count` and its derivation, including symmetric differences, connectedness, exactly two original assignments for every cut, and label-support distinctness.
- Hyperplane components and overlap charging: equations `probability:families`, `probability:singletons`, and `probability:pairs`. These retain all vertices, exact component-union multiplicities, singleton and pair cut counts, distinctness and complement checks for small subsets, both global counting sets, the explicit union containment, and the permissibility of overcounting nongood or repeated cuts.
- Seven-edge classification: all positive partitions of component rank four and their five capacities are retained, along with the capacity inequality, Types A and B, and `probability:component-bound`.
- Four-clique injection: equation `probability:clique-injection` and its full proof retain the six-label spanning argument, equality of binary functionals with a common kernel, nondegeneracy, and identity of the original four-clique.
- Vertex-count cases: the proof of `probability:bound` retains every component-count case for \(C\in\{7,8,9\}\), every Type A and Type B count, the nine-vertex four-component capacity contradiction, both overlap bounds, and all three final numerators and denominators.

## Editorial changes and limits

- Converted Markdown headings, bold lemma headers, proof endings, and the two-item component classification into LaTeX sections, theorem environments, proof environments, and an itemized list.
- Introduced unique labels with prefixes `ranknine:`, `cliques:`, and `probability:` and replaced source equation-number references by `\eqref` references. No claim changed because of numbering.
- Gave existing neighbor-transfer, triangle-count, and small-edge-clique results explicit lemma environments. Their hypotheses, arguments, and conclusions were already in the source.
- Reworded connective prose and wrapped paragraphs while preserving all analytical steps, cases, explicit counts, and edge conventions. The source phrase “edge-induced subgraph” in the rank-nine application became “subgraph formed by the edges” with the same label condition.
- Used native `\Pr`, `\mathbb F`, and standard LaTeX symbols. No new custom macro or package was required beyond the root's announced preamble.
- Removed campaign-status, audit-protocol, author-input, and computational-premise commentary from the mathematical sections. Mathematical scope caveats were retained in theorem hypotheses, definitions, or closing proof sentences. The manuscript does not cite these historical metadata paragraphs as premises.
- No suspected substantive defect was found during this conversion. This is an editorial self-check, not a new independent mathematical audit or a claim-status advancement.

The section files are frozen at the hashes above. Any later edit by the root for fidelity or layout requires a new output hash in the publication evidence.
