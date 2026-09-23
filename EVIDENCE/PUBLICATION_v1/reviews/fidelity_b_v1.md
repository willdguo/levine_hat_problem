# Publication transcription fidelity review B, version 1

Verdict: **PASS** for the exact source and publication versions identified below. No concrete mathematical transcription defect was found in the complete three assigned publication sections. Their hypotheses, object identities, quantifiers, arguments, case coverage, integer tables, injections, and conclusions preserve the corresponding original proofs and claim contracts.

This is a same-family independent editorial fidelity comparison, not a new theorem audit, an external-model audit, or a status promotion. It does not establish the status of the original sources and does not replace their recorded verification cadence.

## Scope and input manifest

Reviewer: agent `publication_fidelity_b`, assigned by the root to compare the full contents of the three section files below with the six corresponding original proof and contract files. No children were used. No mathematical program, enumeration, numerical experiment, or original-proof verification process was executed. The operations used were file listing, line-numbered reads, content hashing, and writing this report. No manuscript or original source file was edited.

The initial path listing exposed filenames in `PROOF/` and in the three assigned candidate directories; no unassigned mathematical file contents were read. The initial read of `PROOF/main.tex` exposed its full contents, including the abstract and section-input list, rather than macros alone. This boundary extension was disclosed to the root before continuing; the root explicitly accepted that front matter as an editorial-comparison input. No other discussions, route histories, audit histories, candidate manifests, or candidate briefs were read. The full `PROOF/main.tex` exposure is included in the hash manifest. The inherited task description stated that the source results were verified/human audited; this was treated as task context, not as evidence for the fidelity verdict.

All paths are relative to `/Users/williamguo/Documents/codex/Levine Hat Problem`. Every digest below is SHA256, taken after the complete reads and before this report was written.

| Input | SHA256 |
| --- | --- |
| `PROOF/main.tex` | `3e56a1a36656b6d1f77a9fb6beea384c5e985425a717b19633ee6c58e3f20558` |
| `PROOF/sections/graph_ranknine.tex` | `0b6666b7c0ab552af8a4e59ede9450edae3cc44f4c54e8135028cbf0eb9a9ad0` |
| `PROOF/sections/graph_cliques.tex` | `d4d4a67fa13763f29f5400db1efb368011efe4f24d4e7235f1f77fa841e1d072` |
| `PROOF/sections/graph_probability.tex` | `4cd42927ade834973e1cd1b86a006e71d673a6ff7eef9e03ba2ab3135aa5c759` |
| `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md` | `10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163` |
| `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md` | `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md` | `443547080c7a59ad6e9e827b7dcbd5d0ff3db6e80e373e338e8aaaffbc7b35e4` |
| `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md` | `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a` |
| `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md` | `012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06` |
| `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md` | `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f` |

## Ten-vertex spanning-tree section

Source shorthand in this subsection is `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md`; output shorthand is `PROOF/sections/graph_ranknine.tex`.

| Check | Exact source location | Exact output location | Finding |
| --- | --- | --- | --- |
| Universal contract and conventions | Contract lines 7–21; proof lines 10–18 | Lines 4–25 and 244–247 | Connected loopless multigraph, exactly ten vertices and fifteen distinctly labelled edges, at least fourteen unordered endpoint pairs, arbitrary bijection onto nonzero binary four-vectors, original independent fair vertex bits, standard dot product, parallel-edge identity, empty-set convention, and probability bound \(201/512\) are preserved. No orientation or local-score restriction is introduced. |
| Compatibility and subsets of size at most four | Lines 22–42 | Lines 29–81 | Empty compatibility, halfspace intersection size four, zero-sum triple criterion, rank-three/rank-four four-subset argument, uniqueness of a zero-sum triple in a four-set, and the exact count \(256-7l\) all survive. |
| Larger compatible subsets | Lines 44–54 | Lines 83–106 | The spanning argument, unique containing halfspace, coefficients \(1,7,29\), exact count \(N(S)=256-7l+n_5+7n_6+29n_7\), and bound \(n_7\le1\) are preserved. |
| The case \(n_7=1\) | Lines 56–68 | Lines 108–128 | The set decomposition, independent vectors \(a,b,p\), all three equations on \(w\), exactly two solutions, \(n_6\le2\), \(n_5\le14-n_6\), and the bound \(299+6n_6\le311\) survive unchanged. |
| The case \(n_7=0\) | Lines 70–81 | Lines 130–153 | Pair counting gives \(144\), followed by \(n_6\le9\); the seven-pair argument covers every \(a\in S\), yielding \(l\ge3\), and the final chain \(250+6n_6\le304\le311\) is retained. |
| Spanning-tree mechanism | Lines 85–97 | Lines 157–204 | Uniqueness of a complete halfspace in nine labels, exchange connectivity including parallel two-cycles, invariance of the assigned halfspace across an exchange, the eight-bridge conclusion, and the nine-component contradiction are fully retained. In particular, the original contradiction with the hypothesis of fourteen endpoint pairs is preserved. |
| Random-cut application | Lines 101–124 | Lines 208–248 | The same graph and its selected tree are used. Vanishing on \(H_z\setminus\{0\}\), exactly two vertex preimages for each tree-bit assignment, the uniform distribution on \(512\) subsets, the containment implication, the bound \(311/512\), and its complement \(201/512\) all remain explicit. |

The counting and tree arguments are now named lemmas, and the final random-cut argument refers to those internal labels. These are structural publication changes with no changed premise or omitted case. **PASS** for this section.

## Four-clique section

Source shorthand is `CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md`; output shorthand is `PROOF/sections/graph_cliques.tex`.

| Check | Exact source location | Exact output location | Finding |
| --- | --- | --- | --- |
| Contract and counting conventions | Contract lines 5–14; proof lines 7–14 | Lines 4–21 | Finite, connected, simple, undirected, exactly fifteen edges, each of the three vertex counts, and counting by unordered vertex subsets are retained. The conclusions remain \(9,6,5\) for \(C=7,8,9\), respectively. |
| Transfer definition and invariants | Lines 18–26 | Lines 25–59 | The exact set \(W\), simultaneous edge removals/additions, simplicity, edge count, retained \(uv\), retained old edges at \(u\), and replacement-walk proof of connectedness all survive. |
| Clique injection | Lines 28–34 | Lines 61–77 | Every destroyed clique contains \(v\) and excludes \(u\); its remaining triple retains its edges and gains all required adjacencies to \(u\). The target clique is newly created, and deletion of \(u\) followed by adjoining the fixed \(v\) recovers the source. Both newness and injectivity are explicit, preserving \(k_4(F')\ge k_4(F)\). |
| Termination and residual graph | Lines 36–51 | Lines 80–111 | The shortest-path witness for nonempty \(W\), fixed choice of \(u\), strictly increasing bounded degree, universal final vertex, residual edge count \(16-C\), permission for disconnected/isolated residual vertices, and exact identity \(k_4(G^*)=t(R)+k_4(R)\) are preserved. |
| Triangle induction and complete numeric tables | Lines 55–89 | Lines 115–172 | The full list \((T_0,\ldots,T_9)=(0,0,0,1,1,2,4,4,5,7)\), base cases, deletion of isolates, degree bounds for both edge-count ranges, recurrence, and every degree entry in all seven rows match. The recurrence rows remain \((0,1),(1,1),(1,2),(2,2,4),(4,3,4),(4,5,5),(5,5,7)\). |
| Small four-clique bounds | Lines 93–103 | Lines 176–210 | Clique edge-overlap counting, the bounds for seven/eight edges, all zero/one/multiple-clique cases at nine edges, the common triangle, the missing edge \(ab\), isolation of outside vertices, and the exact two surviving four-subsets are retained. |
| All final cases | Lines 107–115 | Lines 212–225 | The residual counts nine/eight/seven and the respective sums \(7+2=9\), \(5+1=6\), \(4+1=5\) are unchanged. |

The transfer and small-graph estimates are presented as internal lemmas. Their quantifier domains still include all finite simple graphs in the auxiliary bounds, with no inherited connectedness restriction on the residual graph. **PASS** for this section.

## Hyperplane cut-probability section

Source shorthand is `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md`; output shorthand is `PROOF/sections/graph_probability.tex`.

| Check | Exact source location | Exact output location | Finding |
| --- | --- | --- | --- |
| Full contract | Contract lines 5–25; proof lines 7–26 | Lines 4–35 | The original connected simple graph, all three vertex counts, fifteen-edge label bijection, actual four-clique count \(K\), all original independent fair bits, empty support convention, and all three lower bounds are retained. No additional restriction on \(K\) is introduced, including when a right-hand side is nonpositive. |
| Cut identities and multiplicity | Lines 30–48 | Lines 39–68 | Symmetric-difference identity, connectedness characterization of equal cuts, exactly two original vertex assignments per cut, distinct label supports, empty good cut, and \(p(G,\ell)=1-U/2^{C-1}\) are retained. |
| Hyperplane families | Lines 52–67 | Lines 72–100 | Every original vertex, including hyperplane isolates, is retained. Seven edges in each \(G_z\), meanings of \(c_z,i_z,j_z\), equivalence with component unions, complementary-pair multiplicity, \(2^{c_z-1}\), and use of the same graph across all fifteen families survive. No independence premise is introduced. |
| Overlap charging | Lines 69–94 | Lines 102–143 | Singleton and two-vertex membership criteria, distinctness through \(C\ge7\), exact intersections with \(\mathcal L_1\) and \(\mathcal L_2\), both upper bounds, and the explicit containment argument are retained. The possibility that globally charged cuts are not good or appear repeatedly remains explained. |
| Seven-edge classification | Lines 98–123 | Lines 147–183 | The definition and sum of component ranks, capacity inequality and difference \(\sum_{i<j}r_ir_j\), exclusion of ranks below four, all five rank-four partitions and capacities, both Types A/B, and \(c_z\le C-4\) are retained. |
| Type B injection | Lines 124–133 | Lines 184–207 | Each Type B index selects its actual unique four-clique in the original graph. Six distinct labels span precisely its hyperplane; a coincident selected clique forces coincident hyperplanes, binary functionals, and normal vectors. The injective map and \(b\le K\) are explicit. No clique compression or extremal bound is substituted into this argument. |
| Seven vertices | Lines 139–154 | Lines 214–237 | Both component-count cases, Type A/B isolated counts, local bound \(1+b_z\), global count \(23+b\le23+K\), denominator \(64\), and conclusion \((41-K)/64\) match. |
| Eight vertices | Lines 158–173 | Lines 239–259 | Both component-count cases, Type A/B isolated counts, local bound \(4+b_z\), global count \(69+b\le69+K\), denominator \(128\), and conclusion \((59-K)/128\) match. |
| Nine vertices | Lines 177–207 | Lines 261–306 | The full definition of \(R_z\), the cases \(c_z\le3\), \(c_z=4\), and \(c_z=5\), the isolate contradiction using orders \((3,2,2,2)\), Type A/B values \(5,8\), local bound \(6+2b_z\), count \(136+2b\le136+2K\), denominator \(256\), and conclusion \((120-2K)/256\) are retained. |

The manuscript's equation labels implement the same internal dependencies as equations (1)–(6) in the source. The source's final bookkeeping statements about not invoking external results are abbreviated, but no mathematical premise is removed or replaced; the original graph, vertex-bit distribution, and isolated-vertex convention are restated at the end. **PASS** for this section.

## Conclusion and limits

For the exact hashes listed, the complete publication translations preserve the mathematical content of all three original proofs and contracts. No repair is required by this fidelity check. The claim-status metadata of the original immutable documents was not itself transcribed into the mathematical manuscript; this editorial check makes no claim-status change. Rendered-page layout, unassigned sections, external citations outside these sections, and the surrounding theorem assembly were outside this review.
