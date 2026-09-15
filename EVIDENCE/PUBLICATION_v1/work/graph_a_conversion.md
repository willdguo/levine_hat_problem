# Graph sections: publication conversion record

This record maps three exact source proofs and their claim contracts to the LaTeX publication sections. The conversion is editorial only; it introduces no mathematical dependencies, computation, replacement proof, or changed quantitative claim. The original files were read in full and were not edited.

## Exact source and output versions

### `PROOF/sections/graph_dense.tex`

- Source proof: `CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md`; SHA256 `4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c`.
- Exact contract: `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`; SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`.
- Output: `PROOF/sections/graph_dense.tex`; SHA256 `2dc737df248b5cd3ec13da11c2c7c221bb904e2fdd6647bc920bf37a3349ec91`.
- Theorem label: `dense:bound`.

Source-to-section mapping:

- `Exact theorem` supplies the complete theorem statement at `dense:bound`.
- `Original probability space and elementary obstructions` maps to `dense:part1`.
- `Multiplicities: the case of at most thirteen endpoint pairs` maps to `dense:part2`.
- `Reduction for at most six vertices` maps to `dense:part3`.
- `The complete graph on six vertices` maps to `dense:part4`.
- `One missing pair and one doubled pair on six vertices` maps to `dense:part5`.
- `Disjoint pairs` maps to `dense:part6`.
- `Pairs sharing a vertex` maps to `dense:part7`.

### `PROOF/sections/graph_double.tex`

- Source proof: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md`; SHA256 `945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c`.
- Exact contract: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md`; SHA256 `db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178`.
- Output: `PROOF/sections/graph_double.tex`; SHA256 `11cef6b28e9e1e6e7967b56143ca5d8e4d56058649de4939fdc6b2421f08ec86`.
- Theorem label: `double:bound`.

Source-to-section mapping:

- `1. Statement and the original linear probability space` supplies the complete theorem statement at `double:bound`.
- The multiplicity and dual-space argument in that same source subsection supplies `double:part1` (the original linear probability space).
- `2. Exactly four frequency normals can cover the selected branch` maps to `double:part2`.
- `3. The seven-edge simple subgraph has edge-vector rank at least four` maps to `double:part3`.
- `4. Count the covering assignments in the original dual space` maps to `double:part4`.
- `5. Finish the support bound` maps to `double:part5`.

### `PROOF/sections/graph_sparse.tex`

- Source proof: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md`; SHA256 `2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869`.
- Exact contract: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`; SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`.
- Output: `PROOF/sections/graph_sparse.tex`; SHA256 `5e59a391b98f352da04ccadb8bbd1b3ce94d59e2cc222975d095f269fe15e46d`.
- Theorem label: `sparse:bound`.

Source-to-section mapping:

- `Statement` supplies the complete theorem statement at `sparse:bound`.
- `Cycle-space dimension` maps to `sparse:part1`.
- `Even edge sets with at most three edges` maps to `sparse:part2`.
- `Incidence with hyperplanes` maps to `sparse:part3`.
- `Conclusion and domain checks` maps to `sparse:part4`.

## Editorial changes

- Added LaTeX section and theorem environments, proof delimiters, and unique labels with the prefixes `dense:`, `double:`, and `sparse:`. Converted Markdown subsection headings into LaTeX headings and removed the source heading numerals.
- Converted explicitly tagged display equations to numbered LaTeX equations and replaced each source prose equation reference with `\eqref`. The source equation numbers have a direct correspondence to the labels `dense:eq1` through `dense:eq15` and `double:eq1` through `double:eq7`; the sparse source used unnumbered displays throughout.
- Split the long support-definition displays and the sparse hyperplane/subgraph-definition display into aligned rows; only line layout and alignment markers changed.
- Removed source title metadata, campaign status, audit/provenance discussion, and terminal candidate-status sentences. Replaced the single reference to the claim contract in the proof conclusion with a reference to the theorem. These changes affect presentation only.
- In the doubled-pair and sparse statements, replaced “We prove” with “Then” to present the claim as a theorem statement. Separated the doubled-pair statement from its probability-space argument at the beginning of the multiplicity calculation.
- Renamed the sparse source conclusion heading from “Conclusion and domain checks” to “Conclusion”. All its mathematical domain checks remain in the text.
- Preserved all definitions, original-vertex probability laws, quantifier ranges, empty-support conventions, multiplicity cases, isolated-vertex arguments, rank calculations, cut counts, spanning-set arguments, hyperplane incidence counts, arithmetic, and final probability inequalities.
- The dense statement proves \(p\geq3/8\) for \(m\leq13\) or \(C\leq6\); the doubled-pair statement proves \(p\geq3/8\) for exactly fourteen endpoint pairs; the sparse statement proves \(p\geq13/32\) under its stated possibly disconnected graph hypotheses. None was strengthened or weakened.

No substantive source issue was identified during conversion. No mathematical computation or PDF compilation was performed. An independent fidelity review is to be arranged by the root.
