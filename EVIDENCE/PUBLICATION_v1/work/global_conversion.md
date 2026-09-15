# Publication conversion record: global assembly, matrix bound, component averaging, and attainment

This record identifies the exact inputs read and the editorial mapping to the publication files. The work was a LaTeX translation of the named proof versions and their contracts, not a new mathematical search or computation. No source proof, source contract, campaign state, or other author's section was edited. No compilation was run by this converter.

## Exact input manifest

The converter read the complete contents of each of the following eight files. These are the mathematical input files used in this subtask; directory inventories and destination-file inspections supplied no additional mathematical premises.

| Exact input path | SHA256 |
|---|---|
| `CANDIDATES/FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md` | `a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf` |
| `CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md` | `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md` | `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` |
| `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md` | `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md` | `0fe57e33a462501f7ddbeb0a91f2f8d7405d05133c1cabe3b8b0fb97b5a3d9bb` |
| `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` |
| `CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md` | `c011e4822d8603b9132b59cb5a584e1c257a2ab3751648daded0545dc724e7df` |

## Output mapping

### `PROOF/sections/global.tex`

- Source assembly section 1 and its exact contract become the opening definitions and `core:main`. The class graph definition is moved forward from the source theorem premises so later references have one clear definition. The fair product-law and completed-law conventions are included. All class counts, actual class bits, token identities, zero rows, repeated edges, loops, and unrestricted measurable strategies remain in scope.
- Source assembly section 2 is replaced by a short overview and exact internal references to `core:catalogue`, `core:seeds`, `core:alllow`, `core:components`, `core:sharp`, `core:nonsep`, `core:attainment`, and `core:matrix`. The large copied premise statements and literal seed/catalogue tables are not duplicated here; the full theorem proofs and statements are being typeset in their own sections. The mask action and mask kernel are retained where the global proof uses them. The text explicitly requires the same literal seeds, including the displayed names for the seventh named seed.
- Source assembly section 3 becomes `global:coordinates`, preserving transpose transport, extension of subspace isomorphisms, all eight local functionals, and the actual marginal law of surviving original class bits.
- Source assembly section 4 becomes `global:masks`, preserving the complete four-dimensional kernel proof, the evaluation/all-one decomposition, global translation, token-occurrence sum, complemented class-bit identity, expected rather than pointwise reversal invariance, and the explicit ambient lift.
- Source assembly section 5 becomes `global:orbit`, preserving the source-mask composition and inverse formulas, their frequency-sum checks, the direction of orbit transport, operation order, full-class renaming and fresh names, the outside-token class-count argument, and unrestricted applicability of the seed-extension theorem.
- Source assembly sections 6 and 7 become `global:assembly`. The three connected cases, endpoints, actual local restrictions, and no-independence convention are retained. The averaging step allows sharp leaves; nonseparation covers all other partitions. Attainment is invoked by an exact internal theorem reference.
- Source assembly section 8 becomes `global:matrix-application`, retaining the two index bijections, complementary row-pair proof of column balance, zero-row and coordinate-vector proof of distinctness, bijection of all column/token partitions, exact score equality on the complete class-bit cube, and the application to the same measurable game.
- The separate use of the coordinate-hyperplane notation with a zero subscript is explicitly distinguished from the family indexed by nonzero vectors, to avoid a notational ambiguity already present in the source notation. This changes no subspace or quantifier.
- The decimal form requested for the game bound is appended to the existing exact fractional conclusion.

### `PROOF/sections/matrix.tex`

- The complete standalone source proof is translated, with the source contract forming `core:matrix`.
- The product-measurable version construction includes the exceptional fibre at one and countable union of null sets. The coupling, exact marginal game law, permitted dependence among coupled stacks, partition by equal selected indices, independent bit law for distinct selected coordinates, pointwise row maximum, two integrations, and supremum are retained.
- The complete measurability justification and completed-law compatibility are retained after the estimate, as in the source. The distinct-column collision argument is also retained even though the source explicitly notes that the bound does not use it.
- Only campaign identifiers, status language, assertions about lack of source dependencies, and duplicate introductory game prose were removed; the game is identified with its exact earlier definition by an internal equation reference.

### `PROOF/sections/components.tex`

- The exact convex-representation contract becomes `core:components`.
- The entire Fourier expansion, simultaneous sign-reversal expectation identity, two component operations, both conditioned cube bijections, exact half-average, finite induction, and spanning-tree class-count bound are retained.
- The caveat that none-sharpness need not survive is retained both in the theorem and following the proof, with the later application's actual sharp-leaf handling identified by internal references.
- Search-origin metadata and the historical unresolved frontier are omitted. Those statements described campaign state and were not premises or proof steps of the component theorem.

### `PROOF/sections/attainment.tex`

- The exact ordered fifteen-pair witness and the source contract become `core:attainment`, with all six nonempty labels and all separation requirements preserved.
- The complete analytic expectation is retained: its own Fourier identity, inner two-frequency maximum, the four-term coset factorization, the outer two-frequency maximum and probabilities, independence of disjoint sign triples, domination over every outside row, and the exact expectation and final score.
- The lowest-bit notation is typeset explicitly and its meaning stated. The meaning of the outer character notation on the last two coordinates is made explicit without changing its frequency labels.
- The source caveat that no none-sharp property is claimed remains. Search-origin and historical frontier prose are omitted.

## Editorial conventions

LaTeX environments, equation labels, references, indicator notation, and mathematical typography replace Markdown/code-block presentation. The root-provided macros used are `\F`, `\E`, and `\P`; no additional shared macro is required. The four owned theorem labels are `core:main`, `core:matrix`, `core:components`, and `core:attainment`; other labels are prefixed `global:`, `matrix:`, `components:`, or `attainment:`. Repetition of the elementary Fourier expansion in the component and attainment sections is deliberately retained, preserving their standalone arguments and original absence of mutual dependencies.

The conversion itself does not confer any verification status. A full fidelity review against the immutable sources is to follow under the parent task's publication workflow. Source or publication status assertions have been removed from mathematical prose rather than treated as premises.
