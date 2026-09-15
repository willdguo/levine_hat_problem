# Publication-fidelity review A, version 1

Verdict: **PASS for mathematical transcription fidelity**, bound only to the exact input versions and SHA256 hashes below. This is a publication-fidelity review, not a new theorem audit, reconstruction, promotion, or external audit. It changes no mathematical claim's earned status.

The assigned four manuscript sections were read in full and compared with their exact candidate proofs and claim contracts, treating those sources as mathematical authority. No manuscript or original source was edited. No mathematical code was run. No source route histories, audit histories, or other agent discussions were inspected. The only additional manuscript input was the macro/theorem/equation-numbering declarations selected from `PROOF/main.tex` by a declarations-only text search.

## Exact input manifest

All paths are relative to the project root `/Users/williamguo/Documents/codex/Levine Hat Problem`.

| Input | SHA256 |
| --- | --- |
| `PROOF/sections/alllow.tex` | `44ef2df9a5241ee624820a7bc23ccc332f87ed417c33f45cc7e2b241c7b309a3` |
| `CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md` | `25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33` |
| `CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md` | `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45` |
| `PROOF/sections/graph_dense.tex` | `2dc737df248b5cd3ec13da11c2c7c221bb904e2fdd6647bc920bf37a3349ec91` |
| `CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md` | `4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c` |
| `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md` | `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90` |
| `PROOF/sections/graph_double.tex` | `11cef6b28e9e1e6e7967b56143ca5d8e4d56058649de4939fdc6b2421f08ec86` |
| `CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md` | `945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c` |
| `CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md` | `db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178` |
| `PROOF/sections/graph_sparse.tex` | `5e59a391b98f352da04ccadb8bbd1b3ce94d59e2cc222975d095f269fe15e46d` |
| `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md` | `2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869` |
| `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md` | `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43` |
| `PROOF/main.tex`, declarations only at lines 15–26 | `3e56a1a36656b6d1f77a9fb6beea384c5e985425a717b19633ee6c58e3f20558` |

The four section hashes were read again after comparison and remained identical. The first filename inventory and line-count/hash commands disclosed no mathematical content outside this manifest.

## Coverage and findings

### Connected all-low section: PASS

`PROOF/sections/alllow.tex` preserves the exact original-token partition domain, all-separated condition, connected original multigraph, nonempty classes, original independent uniform bit law, integer interpretation, and all sixteen rows including zero. It preserves restriction by intersection without class splitting or merging; deletion of absent local classes; all eight local functionals; and all fifteen actual local-score hypotheses \(A(H_z)\leq5\).

The derivation of \(2\leq C\leq16\), definition of \(m\), support event, and empty-support convention are retained. The entire support-bound partition is retained: \(m\leq13\) or \(C\leq6\); \(m=14\); and the remaining simple graphs at \(C\in\{7,8,9\}\), \(C=10\), and \(C\geq11\). Every local application checks the same original graph, labeling, and probability law as the source. The six source dependency identities are replaced by their corresponding named manuscript references. Their application arguments and constants are preserved, including \(K\leq9,6,5\), the three corresponding probability formulas, \(201/512\), and \(13/32\). This review checks the transcription of the applications, not the unassigned destination sections for the clique, clique-probability, or rank-nine references.

Source equations (1)–(11) and all unnumbered derivations are retained. Coverage includes global and local complementation, the full local marginal law, extension of every local functional, summing expectations without independence, the distinct-row choice when the global range is zero, the sevenfold hyperplane incidence, the zero difference on the selected hyperplane, the exact character expansion and orthogonality argument establishing nonconstancy, the integer unit of incidence loss, and the final calculation \(A_4(\pi)\leq171/16\). No orientation restriction or additional class/multiplicity restriction is introduced.

### Dense section: PASS

`PROOF/sections/graph_dense.tex` preserves the universal connected loopless multigraph domain, arbitrary bijective labels, original independent bits, and alternative hypothesis \(m\leq13\) or \(C\leq6\). Source equations (1)–(15), their uses, and every unnumbered derivation are retained with manuscript labels.

Coverage includes the two-preimage uniform cut law; the dual evaluation law; joint probabilities of distinct nonzero forms; odd-label-sum and support-size obstructions; the affine-event intersection bound; the complete contrapositive multiplicity argument, including the constantly-one forms and both multiplicity exclusions; the complete reduction on six vertices; both intersection-dimension cases for \(K_6\); and both disjoint and incident missing/doubled pair configurations. Every listed cut representative and vector is preserved, as are the distinctness/complement checks, balanced-cut counts, the last spanning-set argument, and the counts yielding \(12/32\), \(16/32\), and \(18/32\). No probabilistic replacement or extra hypothesis was introduced.

### Single doubled-pair section: PASS

`PROOF/sections/graph_double.tex` preserves the exact connected loopless graph domain with fifteen edges and fourteen endpoint pairs, arbitrary bijective labels, and the full original independent vertex-bit law. Source equations (1)–(7), the remaining displayed derivations, and all quantifiers are retained.

Coverage includes the unique doubled pair derivation; original assignments identified bijectively with the full dual space; the selected branch of probability \(1/2\); exactly four allowed nonzero normals; seven distinct local endpoint pairs; the componentwise edge-vector rank proof including isolated vertices and disconnected local graphs; the proof of \(h_z\geq4\); both cases \(u\in S_z\) and \(u\notin S_z\); the exact count \(2^{C-h_z-1}\) and its nonnegative exponent; the joint bound \(1/32\); and the union bound giving \(3/8\). Empty supports and the absence of orientation/score/additional graph hypotheses are retained.

### Sparse section: PASS

`PROOF/sections/graph_sparse.tex` preserves the loopless graph domain with no original isolated vertices, fifteen edges, at least fourteen endpoint pairs, arbitrary bijective labels, and \(q=|W|-\kappa\geq10\). It retains disconnected original graphs and every original independent bit assignment.

Every displayed formula and derivation is preserved. Coverage includes the spanning-forest proof of the cycle-space dimension, auxiliary isolated vertices, \(0\leq c\leq5\), the triangle bound with induction and edgewise independence, classification of even sets of at most three edges, both the simple and doubled-pair calculations for \(B(G)\), all original vertices retained in each hyperplane graph, the exact local probability \(2^{-7+c_z}\), the label-span rank and orthogonal-complement count, double counting including the zero vector, the rank-two/support-size implication, the bound \(76\), and the final \(13/32\) conclusion. Overlaps and empty supports are treated exactly as in the source; no independence of hyperplane events or equality claim is added.

## Corrections and separate observations

No mathematical transcription correction is required. No newly suspected substantive source problem was identified in this fidelity review.

Optional publication polish, with no mathematical effect:

- At `PROOF/sections/alllow.tex:59`, replace the prefix `Promoted Theorem~\ref{double:bound}, ` followed by the Markdown-backticked claim identifier and ` version 1, applies` with `Theorem~\ref{double:bound} applies`. This removes an internal status/version residue and literal Markdown backticks from the manuscript while retaining the reference and the complete application.
- At `PROOF/sections/alllow.tex:79` and `PROOF/sections/alllow.tex:85`, remove the comma immediately after the theorem reference and before `applies`.

Any later mathematical edit requires a new fidelity comparison. Any later typesetting-only change must be separately bound to its exact resulting file hashes; the current PASS does not automatically cover unobserved later versions.
