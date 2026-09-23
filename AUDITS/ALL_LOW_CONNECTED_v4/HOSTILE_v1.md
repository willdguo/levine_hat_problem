# Hostile audit — `ALL_LOW_CONNECTED_v4`, record version 1

Verdict: **PASS**, bound to the exact candidate and five mathematical inputs identified below. The assembled claim remains **candidate** until the other required verification stages succeed. This record supplies no promotion authority and establishes no verdict on the full fixed campaign target.

## Scope and input boundary

The audited claim is precisely `ALL-LOW-CONNECTED-001` version 4: every connected, all-separated original token partition having every actual hyperplane score at most \(5\) satisfies \(A_4(\pi)\leq171/16\). Connectivity and the local threshold are explicit hypotheses, not conclusions about all none-sharp partitions.

I read only `STATEMENT.md` revision `S-0001`, `AUDIT_CHECKLIST.md` through `AC-0009`, and this candidate's exact proof, contract, and promoted-dependency statement bundle. Their full paths and verified byte hashes are recorded in `HOSTILE_INPUT_MANIFEST_v1.md`. The six dependency statements were supplied as exact **promoted** premises. Their applications are audited here; their source proofs and source contract files were not opened or independently re-audited. No reconstruction, reconstruction brief, prior verdict, author history, other route material, linked source, web source, mathematical computation, or agent discussion supplied mathematical input.

## Quantifier and object checks

The graph is constructed from the actual original classes, with exactly one edge for each of the fifteen distinct nonzero frequencies. Each token remains its specified endpoint, including its constant \(b\). Nonempty classes give no isolated vertices; separation gives no loops; connectedness is stipulated. Parallel edges are allowed and remain individually labelled. Thus the graph has \(2\leq C\leq16\): the lower bound follows from separation, and the upper bound follows because a connected graph on \(C\) vertices contains a spanning tree with \(C-1\) distinct edges among the fifteen edges. There are \(1\leq m\leq15\) unordered endpoint pairs.

The dependency event and the candidate event agree for every original bit assignment. Binary endpoint-bit addition being one is equivalent to unequal endpoint bits. Each dependency uses independent uniform bits on those same original vertices, and its label map can be the actual frequency label map. The affine sets \(Q_z\) are identical whether defined inside \(V\) or \(V\setminus\{0\}\), because \(0\cdot z\ne1\). In particular the empty support never contributes to the bad event. No endpoint orientation, local score, or modified partition is substituted into a dependency.

## Complete dependency application and domain coverage

- `D5` applies when \(m\leq13\) or \(C\leq6\). Its connected loopless multigraph, fifteen labelled edges, original vertex bits, and alternative hypothesis are present exactly. It gives \(p\geq3/8\).
- Outside that domain, \(m=14\) is covered by `D1`. No hidden restriction on \(C\), multiplicity arrangement, endpoint orientation, or local score is required by that statement. It gives \(p\geq3/8\).
- The remaining case has \(m=15\) and \(C\geq7\). With fifteen edges, \(m=15\) proves simplicity. For \(C\in\{7,8,9\}\), `D2` and `D6` apply to the identical graph; both count cliques by four-element vertex subsets. Substitution has the correct inequality direction because each lower bound for \(p\) decreases with \(K\). The resulting lower bounds are respectively \(32/64\), \(53/128\), and \(110/256\), exceeding or equalling \(3/8\).
- For \(C=10\), the original graph satisfies `D3`, including at least fourteen endpoint pairs. Its bound \(201/512\) exceeds \(192/512=3/8\).
- For \(11\leq C\leq16\), the original graph satisfies `D4`: it is loopless, has no isolated vertices, has fifteen labelled edges and at least fourteen endpoint pairs, and has \(\kappa=1\) with \(C-\kappa\geq10\). Its bound \(13/32\) exceeds \(12/32=3/8\).

These alternatives cover every graph in the exact contract, including their overlaps. All six source contract identities and hashes in the candidate contract agree with the supplied dependency bundle. No unsupported theorem or target-equivalent additional compatibility assertion enters this assembly.

## Independent analytic check of the scoring argument

At each frequency and row, the two token functions sum to one as integer values. Complementing every original bit therefore gives \(f_{\bar e}(x)=15-f_e(x)\) simultaneously for every row. The full uniform bit law is invariant under this complementation. Thus \(\mathbb E\min_x f_e(x)=15-A_4(\pi)\), and consequently \(\mathbb E R=2A_4(\pi)-15\). This uses the original uncentered score and introduces no Fourier normalization convention.

For a fixed hyperplane, every local linear functional extends to the ambient space and is represented by dot product with an ambient row. Repetition of each local functional among the sixteen rows changes neither extremum. The surviving class bits have exactly the product uniform marginal prescribed in the contract. Empty intersections only remove unused random variables; they do not merge or split surviving classes. Complementation now subtracts the local score from \(7\), so \(\mathbb E r_H=2A(H)-7\leq3\). Distinct nonzero normals give fifteen distinct hyperplanes, and linearity of expectation gives \(\mathbb E\sum_Hr_H\leq45\). No joint independence of restrictions is used.

For each fixed assignment, maximizing and minimizing rows can be chosen distinct even when \(R=0\). With \(z=x_++x_-\ne0\), set \(\Delta_H=f_{H,e}(x_+)-f_{H,e}(x_-)\). Every \(r_H-\Delta_H\) is nonnegative; this remains true for negative \(\Delta_H\). A fixed nonzero frequency belongs to exactly seven hyperplanes, so \(\sum_H\Delta_H=7R\). Moreover \(\Delta_{H_z}=0\), since both rows restrict to the same functional on \(H_z\).

On the bad event, its universal quantifier applies also to the selected, assignment-dependent \(z\). Therefore some \(a_0\in D(e)\cap H_z\) exists. The exact character expansion of the local score has coefficient \((e_{c(a,1)}-e_{c(a,0)})/2\) at character \(\chi_a\). Distinct frequencies are distinct characters of \(H_z^*\); their orthogonality follows by translation by a functional that is nonzero on the nonzero difference of two frequencies. The coefficient at \(a_0\) is nonzero, so this local score cannot be constant. This prevents any cancellation across distinct frequencies, regardless of shared classes or endpoint orientations. Since the local score is integer-valued, \(r_{H_z}\geq1\). Its contribution to \(\sum_H(r_H-\Delta_H)\) is at least one, proving pointwise

\[
\sum_H r_H\geq7R+\mathbf1_{\mathcal B}.
\]

The proof supplies a numerical loss and does not merely rewrite the target as an unproved compatibility statement. It includes zero and full assignments, empty supports, singleton crossing supports, all maximizing-row ties, and zero ranges. A singleton crossing support is contained in some \(Q_z\), because a nonzero vector admits a linear functional taking value one; thus no positive loss is improperly demanded for that support. With empty support every frequency contribution is constant, and the zero-indicator inequality holds. No separate positive loss is claimed on good supports.

Averaging uses the same original assignment distribution throughout. Combining the preceding inequality with \(p\geq3/8\) yields

\[
7\mathbb E R\leq45-\frac38=\frac{357}{8},
\qquad \mathbb E R\leq\frac{51}{8},
\qquad A_4(\pi)\leq\frac{15}{2}+\frac{51}{16}=\frac{171}{16}.
\]

Every step is exact. No finite enumeration, rounding, symmetry-orbit assumption, or unproved recurrence is used.

## Checklist disposition — all items through `AC-0009`

| Item | Disposition and exact reason |
|---|---|
| `AC-001` | Pass. The conclusion concerns one universally quantified partition in the connected all-low domain. It does not identify this domain with the optimum or claim a refutation. |
| `AC-002` | Pass. The original thirty labelled tokens and all sixteen rows appear in equation (1); the derived bound \(2\leq C\leq16\) covers every connected separated graph and adds no hypothesis. |
| `AC-003` | Pass. Every local random score is evaluated on the same global assignment. Only its individual marginal is compared with \(A(H)\); expectations are summed without asserting independent restrictions. |
| `AC-004` | Pass. All fifteen distinct kernels are used. Restriction deletes empty intersections and retains each surviving original class name. |
| `AC-005` | Not applicable to this contract. No sharp catalog test, transport, catalog cardinality, or equivalence with numerical sharpness is used. The explicit threshold is \(A(H)\leq5\). |
| `AC-006` | Pass. Complementary separation makes precisely the graph loopless. Arbitrary cross-frequency equalities remain allowed and are retained in every formula. |
| `AC-007` | Pass for the stated domain. Parallel edges and all permitted degrees and class sizes are covered by the graph cases. Local disappearing classes are removed correctly. Disconnected original graphs are explicitly outside this candidate's contract, not silently excluded from the campaign target. |
| `AC-008` | Pass. Extrema are related by complement symmetry, not interchanged with expectation. Each local range dominates the chosen signed difference. All subsequent summands are nonnegative and all inequality substitutions have the stated direction. |
| `AC-009` | Pass. Incidence multiplicity is proved to be seven. The proof uses the stronger stipulated local threshold \(5\), plus a proved expected loss of at least \(3/8\); it does not use the inadequate local \(161/32\) argument. |
| `AC-010` | Pass. The only assignment symmetry is full-bit complementation, explicitly preserving the uniform law. Local-to-global row extension is proved. No orbit coverage or frequency-coordinate transformation is assumed. |
| `AC-011` | Pass relative to the six promoted premises. The graph cases give an actual support probability bound, and the character argument proves the pointwise loss. There is no additional compatibility premise equivalent to the target. |
| `AC-012` | Pass. The graph alternatives exhaust all contract cases and all arithmetic is rational. The argument is analytic, without finite experimental extrapolation. |
| `AC-013` | Not applicable. This is an upper-bound proof candidate, with no counterexample or refutation conclusion. |
| `AC-014` | Not applicable. The contract expressly makes no equality or infinite-game claim. It requires no matching partition and does not use the game factor. |
| `AC-015` | Pass. Exactly six supplied promoted statement versions are used, with matching source identities and hashes. The assembled theorem remains candidate; this verdict does not advance its status alone. |
| `AC-016` | Not applicable to this proof-aware audit's available inputs. No reconstruction brief was supplied or read, so its hint count and leakage are not certified here. The separate leakage stage remains required. |
| `AC-017` | Pass. Positive loss is asserted only on the bad event. Empty, zero, and full states are good; singleton crossing supports are also good. The baseline inequality remains valid when the range is zero. |
| `AC-018` | Pass. The named bad event, its promoted probability bound, and the nonconstant \(H_z\) local score provide an explicit quantitative slack mechanism. |
| `AC-019` | Not applicable. No weight enumerator or replacement of actual frequency placement by a weight distribution occurs. |
| `AC-020` | Not applicable. No generating polynomial, exponent extraction, or aggregation before decoding occurs. |
| `AC-021` | Pass. Endpoint orientation remains in the original local scores and character coefficients. Unordered graph edges are used solely for orientation-free probability premises, not for sharpness. |
| `AC-022` | Not applicable as a forbidden-pattern claim. None is used. Dense connected graphs are covered by `D5`; the thirty-singleton partition is disconnected and outside this exact contract. |
| `AC-023` | Pass. The full independent uniform original class-bit law is retained. No covariance or pairwise-independence substitute is introduced. |
| `AC-024` | Not applicable. The proof performs no class merging or coarsening, so no monotonicity assertion is needed. |
| `AC-025` | Pass. The exact normalization used is \(\mathbb E R=2A_4-15\), proved directly. The character expansion has coefficient one half times the endpoint-bit difference. No alternative Fourier-width normalization is assumed. |
| `AC-026` | Pass. No pairwise-to-global maximizer intersection inference is made. The proof chooses actual global extreme rows and bounds their residual loss directly. |
| `AC-027` | Not applicable. There is no circuit packing, transversal, or state-dependent packing optimization. |
| `AC-028` | Not applicable. No separately given partitions are glued. Every local class equality is inherited directly from one fixed global partition. |
| `AC-029` | Not applicable. No endpoint-parity kernel assertion or quadratic polarization argument is used. |
| `AC-030` | Not applicable. There is no component averaging or sharp-leaf assembly; connectedness is a hypothesis of this candidate. |
| `AC-031` | Not applicable. The proof needs no saturation equality, rank/image count, or equality-case inference. The actual orientations are checked through the character expansion. |
| `AC-032` | Not applicable. No uniqueness assertion about affine eight-sets is used. The argument only uses the definition of containment and its failure for the chosen \(z\). |
| `AC-033` | Not applicable. No sharp graph template is used or asserted connected. The original graph's connectedness is expressly assumed. |
| `AC-034` | Not applicable. No unlabelled-graph isomorphism is used to transport frequency labels. Each dependency quantifies all bijective labellings of the actual graph. |
| `AC-035` | Not applicable. No coefficient-feasibility relaxation, prescribed mean, output-cell mass, or total-variation contraction occurs. |
| `AC-036` | Pass. The proof assumes exactly \(A(H)\leq5\) for every actual restriction. It neither asserts this for every nonsharp restriction nor combines catalogs at incompatible thresholds. |
| `AC-037` | Pass. No constant local class count is assumed. The proof explicitly retains only surviving original classes and uses their exact uniform marginal. |
| `AC-038` | Pass for the contract within this audit's scope. It contains the exact theorem, its hypotheses, final required output, and six promoted dependencies; it does not encode paired-loss, bridge, rounding, cycle-parameter, or internal-count acceptance conditions. The unseen reconstruction brief's leakage status is not certified. |

## Final verdict

**PASS** for `CANDIDATE_PROOF_v4.md` at SHA256 `25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33`, against `CLAIM_CONTRACT_v4.md` at SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`, conditional only on the exact six promoted statements supplied in `PROMOTED_DEPENDENCIES_v4.md`. No mathematical failure or missing step was found in this exact candidate. This is one isolated hostile-audit record, not a reconstruction, comparison, leakage certificate, promotion, or full-target resolution.
