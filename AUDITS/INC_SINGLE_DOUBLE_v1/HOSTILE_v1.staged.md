# Hostile audit — INC-SINGLE-DOUBLE-001 version 1

Exact version-bound verdict: **PASS**.

This verdict applies only to the candidate and contract identified below. The theorem's claim label remains **candidate** pending its complete verification cadence. This audit has no promotion authority and does not establish the campaign target or assert cross-family independence.

## Exact authorized inputs

- Fixed statement \(\mathrm{S}\text{-}0001\): `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Checklist through \(\mathrm{AC}\text{-}0009\): `AUDIT_CHECKLIST.md`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- Candidate: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c`.
- Contract: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178`.

All hashes matched the assignment. Promoted dependencies: none. Only these four mathematical files were read. No referenced links, other candidates, reconstruction, other audit records, route discussion, mathematical programs, or public sources were consulted. The complete input record is `HOSTILE_INPUT_MANIFEST_v1.md` in this directory.

## Contract coverage

For every finite connected loopless multigraph with fifteen edges, fourteen distinct unordered endpoint pairs, and any bijective labelling by \(\mathbb F_2^4\setminus\{0\}\), the contract prescribes independent fair bits on all original vertices and requires

\[
\Pr\bigl(\text{there is no }z\ne0\text{ with }D(e)\subseteq Q_z\bigr)\geq\frac38.
\]

The candidate proves precisely this statement without adding a vertex-count, degree, endpoint-orientation, local-score, sharpness, or frequency-placement hypothesis. It does not claim a token-score inequality or the campaign target. The empty support is contained in every \(Q_z\), hence outside the event bounded below.

## Mathematical hostile checks

### Unique doubled pair and the original probability law

Subtracting one from each of the fourteen positive endpoint-pair multiplicities gives nonnegative integers summing to one. Exactly one pair therefore has multiplicity two, and all others have multiplicity one. Its two labels \(a,b\) are distinct. In the space with one basis vector per original vertex, \(t_i+t_j\) is nonzero for a loopless edge. Two such vectors agree exactly when their unordered endpoint pairs agree. Thus the repeated vector \(u\) has exactly the two labelled occurrences asserted.

The correspondence between full original bit assignments and functionals on the entire vertex space is a bijection. The proof neither quotients away assignments nor discards original vertices from the probability law. Evaluation at nonzero \(u\) is a fair bit, so the selected event \(\varphi(u)=1\) has probability \(1/2\). Dependencies among the other edge indicators remain intact.

### Eligible normals and the simple kernel subgraphs

On the selected event both \(a,b\) cross, so a containing \(Q_z\) must satisfy \(a\cdot z=b\cdot z=1\). Distinct nonzero vectors over \(\mathbb F_2\) are independent. These are two independent constraints on a four-dimensional functional space and have exactly four solutions. None is zero. The standard dot product represents every functional, without any graph relabelling.

For each eligible normal, its kernel has seven nonzero labels and contains neither \(a\) nor \(b\). These seven graph edges have distinct endpoint pairs because the excluded pair was the only repeated pair. This correctly proves simplicity; distinct frequency labels alone would not have sufficed.

### Rank of seven distinct graph edges

Within a connected component on \(n\) vertices, paths from a root give all \(n-1\) independent vectors \(t_i+t_{\rm root}\). Every edge vector lies in the even-coordinate-sum space, which has dimension \(n-1\). The component rank is therefore exactly \(n-1\). Disjoint component supports make their ranks additive; an isolated vertex has rank zero.

Writing component ranks as \(r_j\), simplicity bounds the edge count by \(\sum_j\binom{r_j+1}{2}\). The identity

\[
\binom{1+\sum_jr_j}{2}-\sum_j\binom{r_j+1}{2}
=\sum_{i<j}r_ir_j\geq0
\]

is correct. Rank at most three consequently permits at most six edges. Each seven-edge kernel subgraph has rank \(h_z\geq4\). This proof includes disconnected local subgraphs, local isolated vertices, and every allowed degree.

### Joint assignment count

The condition \(D(e)\subseteq Q_z\) is precisely that the original functional vanish on all kernel-labelled edge vectors, equivalently on their span \(S_z\). If \(u\in S_z\), this is inconsistent with \(\varphi(u)=1\). If \(u\notin S_z\), a basis of \(S_z\), followed by \(u\), extends to a basis of the full original space. The conditions prescribe \(h_z+1\) independent basis values. There are exactly \(2^{C-h_z-1}\) compatible full assignments out of \(2^C\); the exponent is nonnegative in this case. Each eligible covering event thus has joint probability at most \(2^{-h_z-1}\leq1/32\).

The candidate correctly distinguishes joint from conditional probability. It does not replace the original bit law with independent edge indicators or independent restrictions.

### Final bound and extreme states

The good assignments on the selected event belong to the union of four covering events. Their union has probability at most \(4/32\), regardless of overlap. Subtracting this upper bound from the selected event's probability \(1/2\) gives bad selected assignments of probability at least \(3/8\). Ignoring any additional bad assignments off this event only weakens the lower bound.

All-zero and all-one original bit assignments have empty support and lie off the selected event. A state with only one crossing label cannot lie on the selected event because the doubled labels cross together. The proof makes no pointwise positive incompatibility assertion for these states. A support of all fifteen labels cannot fit in any eight-element \(Q_z\), consistently with the bound. Complementary original assignments give the same support but are correctly counted as distinct assignments.

No unproved compatibility assertion, external theorem, classification, or equality assumption is hidden in these steps.

## Checklist dispositions

| ID | Disposition and evidence |
|---|---|
| AC-001 | Pass for scope. The claim concerns each graph's support probability. No optimum, token-score conclusion, or target refutation is asserted. |
| AC-002 | Token scores and row maxima are outside this contract. The proof covers its complete set of fifteen nonzero labels and all \(2^C\) original assignments, with no extra vertex-count restriction. |
| AC-003 | Pass. Every event uses the same full original functional; overlapping restrictions are combined only by a union bound. |
| AC-004 | Pass for the relevant quantifier. All possible containing normals are covered, with precisely four eligible on the selected event. Original edge vectors and vertices are retained without splitting or merging identities. |
| AC-005 | Not applicable: no sharp-catalog or numerical-sharpness claim. |
| AC-006 | Pass for scope. Looplessness is exactly the contract assumption. Arbitrary cross-frequency endpoint identifications remain allowed; no extra separation hypothesis is inserted. |
| AC-007 | Pass. The parallel pair is derived from multiplicity. Disconnected local components and isolated vertices are explicitly included in the rank and assignment counts. Singleton and high-degree vertices require no extra assumption. Global connectedness is not mistaken for local connectedness. |
| AC-008 | Pass. The union bound upper-bounds good selected assignments; subtraction lower-bounds bad selected assignments, a subset of all bad assignments. No exchange of maxima or relaxation occurs. |
| AC-009 | Not applicable: no incidence or local-score inequality. The number seven here is the number of nonzero vectors in one kernel. |
| AC-010 | Pass. Basis extension counts functionals without an orbit reduction, relabelling symmetry, or action on endpoint constants. Every supplied labelling is covered. |
| AC-011 | Pass. Rank and probability estimates have explicit proofs; no global compatibility lemma equivalent to the contract or target is assumed. |
| AC-012 | Pass. Exact integer and power-of-two counts yield a universal analytic proof. No finite computation or numerical approximation is used. |
| AC-013 | Not applicable: this auxiliary theorem is not a target refutation or counterexample. |
| AC-014 | Not applicable: no equality or infinite-game conclusion is claimed. |
| AC-015 | Pass. Candidate and contract name no promoted dependencies and retain the candidate label. Every mathematical ingredient is supplied within the candidate. |
| AC-016 | Outside the authorized hostile input: the reconstruction brief was deliberately withheld. Its hint boundary is for the separate leakage checker. This audit certifies no unseen brief. |
| AC-017 | Pass. No pointwise positive loss is asserted. Empty-support and one-crossing-label states lie off the selected event; full-support states are consistent with the argument. See the explicit extreme-state checks above. |
| AC-018 | Not applicable: there is no deficit-plus-incidence identity. This proof supplies a quantitative rank estimate and a complete assignment count. |
| AC-019 | Not applicable: no activation enumerator or row-code decoding representation. Actual frequency placement enters the normal equations and kernel selection. |
| AC-020 | Not applicable: no polynomial, minimum-exponent extraction, or aggregation of decoding information. |
| AC-021 | Not applicable to sharpness. Endpoint orientation is absent from this support contract, and no orientation-sensitive catalog conclusion is drawn from the unordered graph. |
| AC-022 | Pass for scope. All allowed graphs, including dense small examples, are covered by the rank argument. The thirty-singleton partition is outside this connected graph contract; no theorem about it is asserted. |
| AC-023 | Pass. The full independent vertex-bit law is in bijection with the full dual space; covariance or pairwise independence is never substituted for it. |
| AC-024 | Not applicable: no merging or monotonicity claim. |
| AC-025 | Not applicable: no Fourier width or score normalization. All numerical factors come from the displayed assignment counts. |
| AC-026 | Pass. There is no common-maximizer inference from pairwise compatibility. Event overlap is explicitly permitted by the union bound. |
| AC-027 | Not applicable: no circuit packing, transversal, or state-dependent optimization. |
| AC-028 | Not applicable: no gluing of local partitions. Original vertex identities stay fixed globally. |
| AC-029 | Not applicable: no endpoint-parity basis test. Basis extension is applied solely to explicitly linear functionals. |
| AC-030 | Not applicable: local components compute a rank; there is no averaging, graph replacement, or sharpness-preservation assertion. |
| AC-031 | Pass for the relevant linear algebra: component ranks and assignment counts are proved. No saturated range bound or orientation-equality argument occurs. |
| AC-032 | Not applicable: there is no affine-eight-set uniqueness assertion. Eligible normals are counted from two actual linear equations. |
| AC-033 | Not applicable: no sharp template graph is classified or excluded. Disconnected local subgraphs are expressly handled in the independent rank proof. |
| AC-034 | Pass. No unlabelled graph isomorphism is treated as a linear frequency transport. Kernel edges retain the actual supplied labels. |
| AC-035 | Not applicable: no coefficient realization, output mean, or prescribed cell mass. |
| AC-036 | Not applicable: no local-score threshold classification or catalog coverage. |
| AC-037 | Pass. All original vertices remain present, and locally isolated vertices contribute zero rank. No constant positive local class count is asserted. |
| AC-038 | Pass for the visible contract: it states the objects, hypotheses, quantifiers, final bound, conventions, required analytic output, and absence of dependencies. It transmits no branch choice, rank estimate, normal count, case classification, or derivation. The unseen brief is not certified here. |

## Exact verdict

**PASS** for the correctness and complete coverage of `CANDIDATE_PROOF_v1.md` against `CLAIM_CONTRACT_v1.md` at the hashes above and checklist revision \(\mathrm{AC}\text{-}0009\). No mathematical objection or repair requirement was found. This verdict does not replace leakage checking, independent reconstruction, comparison, or later checklist supplements, and it does not establish the campaign target.
