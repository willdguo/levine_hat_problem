# COMPONENT-AVERAGING-001 — hostile audit v1

Verdict: **PASS for the exact convex-component representation in CLAIM_CONTRACT_v1.md, at the input hashes below.** No mathematical defect or counterexample was found. The analytic audit gives complete reasons for all universal obligations; it does not depend on computational evidence. This verdict does not prove the S-0001 target bound, does not assert preservation of nonsharpness, and does not promote the candidate by itself.

Claim status remains **candidate** pending the campaign's separate promotion protocol. Auditor: fresh same-family agent `/root/hostile_component_v1`; no subagents. This is a hostile verification record, not a different-family independently audited label or a proof-blind reconstruction.

## Exact input manifest and access boundary

Only these four mathematical/procedural input files were read:

| Input | Exact version / scope | SHA-256 |
|---|---|---|
| `STATEMENT.md` | S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md` | v1 | `0fe57e33a462501f7ddbeb0a91f2f8d7405d05133c1cabe3b8b0fb97b5a3d9bb` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | v1, COMPONENT-AVERAGING-001 | `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` |
| `AUDIT_CHECKLIST.md` | through AC-0003, AC-001–AC-025 | `75b30a215ebfe17e9041e893dcf19a0401308027281b26b0d7c9fb21c1acdc46` |

Promoted mathematical dependencies: **none**. No reconstruction brief, leakage record, route artifact, registry, search conversation, or author defense was read. A filename search located the allowed inputs; no content of unrelated discovered files was read. The root's later procedural stop/registration message supplied no mathematical defense or additional premise.

The earlier immutable `HOSTILE_EARLY_v1.md` preserves the initial manifest and obligations. A finite-check run occurred without the subsequently communicated campaign registration procedure; its source/output are preserved and explicitly excluded from this verdict. `HOSTILE_EXECUTION_DEVIATION_v1.md` records the exact run and deficiencies. No subsequent executable mathematical check was run. All conclusions below follow analytically from the four listed inputs.

## Contract assessed

For every all-separated partition of the same thirty labelled tokens, the candidate constructs finitely many all-separated partitions with connected class graphs, each having at most sixteen nonempty classes, and nonnegative rational weights summing to one whose weighted scores equal the original score. The contract quantifies over all class counts, orientations, identifications, and all sixteen rows. It imposes no sharpness condition and makes no assertion that sharpness is preserved.

## Analytic attempts to break the argument

### 1. Fourier normalization and dependence on the scalar term — PASS

For each nonzero frequency a, `L_(a,0)(x)+L_(a,1)(x)=1`, including at x=0. There are fifteen such frequencies. Writing `e_c=(1+epsilon_c)/2`, direct expansion therefore gives, for every bit assignment and every row,

`score(x)=15/2+(1/4) sum_c n_c epsilon_c-(1/4) sum_c epsilon_c q_c(x)`.

The middle term is random but independent of x, so taking the maximum over x leaves it outside that maximum. Its unconditional expectation is zero. The entire random vector `(F(x))_(x in F_2^4)` is sent to its negative by simultaneous reversal of all independent fair signs. Consequently `E[-min_x F(x)]=E[max_x F(x)]` and formula (1) has exactly the coefficient 1/4 stated in the candidate.

A potential failure would be conditioning the original scalar term and then dropping its conditional mean. The proof does not do that: it first establishes the unconditional formula for each partition, then conditions only `max_x F(x)`. This is valid. No maximum is moved across an expectation or a sum.

Degenerate assignments are included in the pointwise expansion. Since `sum_c q_c(x)=0`, all epsilon equal to -1 give original score 0 and all epsilon equal to +1 give original score 15, exactly as required. One active class, including a singleton class, also satisfies the same pointwise identity without an exception.

### 2. Whole-component endpoint exchange — PASS

Let W be a connected component of the class graph. If one endpoint of an edge belongs to W, both do. Therefore exchanging the two distinct labelled tokens `(a,0)` and `(a,1)` at every frequency whose edge lies in W is a well-defined permutation of the thirty tokens. Apply that permutation to each class as a set of tokens.

Every original nonempty class remains nonempty, its cardinality is unchanged, and every edge still joins the same unordered pair of class names. In each class in W, a contribution `+chi_a` becomes `-chi_a` and a contribution `-chi_a` becomes `+chi_a`. Thus every `q_c` in W is negated, while every other `q_c` is unchanged. This holds for every row simultaneously, for arbitrary endpoint orientation, and for every occurrence of parallel edges separately. No frequency or row is relabelled.

Exchanging just the chosen vertex's tokens would generally fail; the candidate explicitly exchanges every edge in the entire component, which is the necessary operation used in the argument. The exchange alone is not claimed to preserve A_4. Its role is to represent one conditional function law.

### 3. Separation and nonempty classes after merging — PASS

The chosen vertices u and w lie in distinct components, so no edge occurrence joins them. Identifying only u and w can create a loop only from an edge joining those two vertices, which does not exist. Every complementary pair therefore remains separated. Nonemptiness is preserved by the token permutation and by replacing two disjoint nonempty classes with their union. All cross-frequency identifications in other classes remain arbitrary.

Graph-theoretically, the operation joins precisely the two chosen components at the identified vertex. Their internally connected graphs remain connected, all other components remain unchanged, and no component splits. Hence the new number of vertices is C-1 and the new number of components is k-1 for both branches. Parallel edges, high degrees, and singleton vertices/classes introduce no exception.

### 4. Full conditional bit law, not marginal agreement — PASS

For the event `E_plus={epsilon_u=epsilon_w}`, each sign assignment to the merged class and every other class has exactly one lift to the original sign cube satisfying E_plus. Every such lift originally has probability `2^(-C)`; since E_plus has probability 1/2, it has conditional probability `2^(-(C-1))`. Thus all new class signs are jointly independent and fair. The merged class contributes `epsilon_u (q_u+q_w)`, exactly the original combined contribution on this event.

For `E_minus={epsilon_u=-epsilon_w}`, define `epsilon'_c=-epsilon_c` for every c in W and `epsilon'_c=epsilon_c` otherwise. Because u is outside W and w is inside W, the transformed signs satisfy `epsilon'_u=epsilon'_w`. This sign change is a bijection from E_minus to E_plus. Under the transformed conditional law, the common sign and every remaining class sign are jointly independent and fair, by the same explicit counting argument.

Let q' denote the functions after the endpoint exchange. Then `q'_c=-q_c` on W and `q'_c=q_c` elsewhere. For every original conditioned assignment and every row, `epsilon'_c q'_c(x)=epsilon_c q_c(x)`. After merging u,w, their common transformed sign multiplies `q'_u+q'_w`. Thus the entire sixteen-coordinate random function is exactly represented by the minus partition, including all inter-row correlations. Pairwise independence, coefficient covariance, or restriction independence is never substituted for this joint law.

The two events partition the sign cube and each has probability 1/2. Applying the law of total expectation to the already-normalized Fourier expression gives precisely `A_4(pi)=(A_4(pi_plus)+A_4(pi_minus))/2`. No monotonicity of either individual merge is needed or asserted.

### 5. Finite construction, all quantifiers, and the connected base case — PASS

Every class contains a token and is therefore incident to an edge. Since separation forbids loops, every component contains at least two vertices and at least one edge. In particular `1<=k<=15` and `2<=C<=30`.

For k=1, choose the original partition with weight 1. For k>1, make the two legal constructions above and repeat in each branch. Every step decreases the component count by exactly one, so every branch terminates after k-1 steps. The result has `2^(k-1)` leaves when occurrences are retained, all with weight `2^(-(k-1))`. These are positive rational weights whose sum is 1. If identical leaves are combined, summing their weights retains rationality and can only reduce the number of distinct leaves. Repeated substitution of the exact two-branch identity proves the required score equality.

The construction acts on the same original token set throughout. It works for the two-class connected extreme, dense parallel-edge graphs, arbitrary intermediate counts and mixed component types, and the thirty-singleton extreme. In the last case k=15, so the construction gives at most 16,384 leaves; every leaf has `C-(k-1)=16` classes. These conclusions are analytic, not inferred from a finite enumeration.

### 6. Sixteen-class bound — PASS

A connected graph with C' vertices admits C'-1 distinct edge occurrences connecting all its vertices: start from one vertex and repeatedly choose an edge from the reached set to an unreached vertex, which exists by connectivity. Each step reaches one new vertex and its chosen edge has not previously been selected. This argument permits parallel edges. Every leaf has exactly the original fifteen frequency-labelled edge occurrences, so `C'-1<=15` and `C'<=16`. The same argument applies to the original partition in the connected base case.

### 7. Scope and attempted stronger conclusions — PASS within contract

The reduction says nothing about whether the fifteen local restrictions of a leaf are sharp. No sharpness preservation follows from the merge or from the endpoint exchange, and none is used. Thus this audit does not endorse replacing an original none-sharp partition solely by none-sharp leaves. The candidate explicitly warns about this limitation.

For any numerical threshold, a finite convex representation implies that a score exceeding the threshold has at least one leaf exceeding the threshold; this is an elementary consequence of positive weights. That observation does not itself supply a leaf's nonsharp hypotheses or a connected upper bound. The candidate does not claim either missing result has been established here.

## Complete checklist disposition

| ID | Result | Reason |
|---|---|---|
| AC-001 | PASS | The claim concerns each partition's exact score, not equality with an optimum. It makes no target refutation claim. |
| AC-002 | PASS | The pointwise identity and full random-function comparison retain all sixteen rows and thirty labelled tokens; the induction covers every possible C and k, including the connected base case. |
| AC-003 | PASS | Each original class has one shared sign. The conditional bijections establish the entire new independent class-sign law; no local restrictions are treated as independent. |
| AC-004 | N/A | No hyperplane restriction is formed or used. Therefore the theorem neither needs nor asserts preservation of inherited local classes. |
| AC-005 | N/A | No sharp-catalog membership, numerical sharpness, or transport assertion enters the contract or proof. |
| AC-006 | PASS | No edge joins the two merged vertices; endpoint exchanges preserve its unordered endpoints. This proves complementary-token separation with arbitrary cross-frequency identifications. |
| AC-007 | PASS | The analytic operations and graph-count proof permit disconnected multigraphs, parallel edge occurrences, singleton classes, and arbitrary degrees. Local disappearing classes are unused. |
| AC-008 | PASS | Maxima retain the row-independent scalar term correctly; sign reversal is distributional; conditioning is an exact total-expectation identity. No relaxation or unsupported inequality is used. |
| AC-009 | N/A | No hyperplane incidence inequality or local 161/32 estimate appears. |
| AC-010 | PASS | The component exchange is a literal permutation of fixed labelled endpoint tokens with explicitly computed action on q and signs. It is not asserted to preserve score on its own, and no symmetry orbit reduction or row-coordinate change is invoked. |
| AC-011 | PASS | The two-branch identity is established directly from finite conditional probability, without a global compatibility assertion or the target bound as a premise. |
| AC-012 | PASS | Dyadic weights, normalization, and score identities are exact. The analytic induction covers all admissible partitions; no finite test is used to infer universality. |
| AC-013 | N/A | No target counterexample or refutation is claimed. |
| AC-014 | N/A | No matching lower-bound partition, optimum equality, or game-value consequence is claimed by this theorem. |
| AC-015 | PASS | The exact versioned dependencies are the manifest above; there are no promoted mathematical dependencies. The candidate's separate discussion of a later source-bound assembly is not used as a premise here, and this audit does not elevate claim status. |
| AC-016 | N/A | The reconstruction brief was explicitly excluded from the hostile auditor's inputs and was not read. Its format/leakage compliance is neither certified nor assumed by this mathematical audit. |
| AC-017 | N/A | No positive statewise maximizing-row incompatibility is asserted. The normalization nevertheless handles zero/full and singleton-active states pointwise as checked above. |
| AC-018 | N/A | No deficit-plus-incidence-slack inequality or target-equivalent quantitative assertion is used. |
| AC-019 | N/A | No activation-space weight enumerator is used; the complete function on the original rows is preserved in the conditional-law proof. |
| AC-020 | N/A | No minimum-exponent extraction or polynomial averaging is used. |
| AC-021 | PASS | Endpoint b-orientation is explicitly retained and its exchange is computed. Unordered edges are used only for connectivity/separation, never to determine sharpness. |
| AC-022 | PASS | Although no forbidden-pattern theorem is proposed, its universal graph coverage includes low-class dense multigraphs and the thirty-singleton partition; the extremes and terminating construction are checked analytically. |
| AC-023 | PASS | Conditional cubes are counted by explicit bijections, proving the full joint independent-sign law rather than just its covariance. |
| AC-024 | PASS | The proved relation is an exact average of two specified constructions; neither individual class coarsening is assumed monotone. |
| AC-025 | PASS | Expansion yields `A_4=15/2+(1/4) E max F` with frequency coefficient `epsilon_(c(a,0))-epsilon_(c(a,1))`. No factor is lost in either conditioning branch. |

## Final version-bound finding

There are no blocking mathematical findings for COMPONENT-AVERAGING-001 contract v1 under the four exact input hashes above. The proof supplies the required finite construction, correct joint class-bit laws, preservation of separation, connected leaves, and sixteen-class limit. This verdict is invalidated by a substantive change to any audited claim/proof input until that revision is audited. Reconstruction-brief compliance, leakage checking, promotion, different-family review, and the campaign's original upper bound remain outside this verdict.
