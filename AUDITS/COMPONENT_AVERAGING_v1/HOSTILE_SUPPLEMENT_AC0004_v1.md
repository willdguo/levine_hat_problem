# COMPONENT-AVERAGING-001 — hostile supplemental audit AC-0004 v1

Date: 2026-09-11.
Auditor: fresh child agent `/root/supplement_component_v1`.

**Exact version-bound verdict: PASS, restricted to AC-026 through AC-032 of AC-0004, for COMPONENT-AVERAGING-001 contract v1 and CANDIDATE_PROOF_v1.md at the hashes below.**

This is a supplemental hostile proof audit, not a full-checklist verdict, an independent reconstruction, a claim promotion, or a proof of S-0001's target. Earlier checklist items were outside this assignment. No result of any earlier audit was supplied or read. This same-family audit does not confer the status “independently audited.”

## Actual-input manifest and isolation record

The following permitted files were read in full. Their SHA-256 hashes were obtained at intake and checked again before writing this report; all four were unchanged. Reading the full checklist exposed the text of AC-001 through AC-025 as well as AC-026 through AC-032. Those earlier items were not assigned a verdict here.

| Actual mathematical input | Exact version | SHA-256 |
|---|---|---|
| `STATEMENT.md` | S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md` | candidate proof v1 | `0fe57e33a462501f7ddbeb0a91f2f8d7405d05133c1cabe3b8b0fb97b5a3d9bb` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | COMPONENT-AVERAGING-001 contract v1 | `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` |
| `AUDIT_CHECKLIST.md` | through revision AC-0004 | `ceae2b3ab7a0bab84f1b17416352f9f74dc9aee078bf6745401d9d5c6b77fd9b` |

Promoted mathematical dependencies: **NONE**. All source-route names and source-document paths occurring within the permitted inputs were treated as references, not as additional mathematical premises; none was opened. In particular, no `SRC-SELECTED` artifact was read or used.

Additional actual inputs were the parent assignment, system/developer/tool instructions, inherited plugin and environment catalog, and a working-directory response identifying `/Users/williamguo/Documents/codex/Levine Hat Problem`. No parent derivation beyond the permitted candidate, prior outcome, registry, reconstruction, or other search-family material was supplied or consulted. No web, executable mathematical computation, or subagent was used. Tool operations were limited to identifying the working directory, reading the permitted files, computing file hashes, and creating these records.

An early record was saved immediately after intake, before substantive audit analysis, at `AUDITS/COMPONENT_AVERAGING_v1/HOSTILE_SUPPLEMENT_AC0004_v1_INPUT_RECORD.md`, SHA-256 `709e9f8c845111d29c1fd261c8da33eee8ed830a3e72f90363b520ec790e916f`. It is an auditor-created record, not an additional mathematical premise. Both that record and this report were created with exclusive file creation and must not be overwritten.

## Exact claim under review

For every all-separated partition of the same thirty labelled tokens, the candidate claims an exact finite convex representation of its score by scores of all-separated partitions with connected class graphs and at most sixteen nonempty classes. The weights are nonnegative rationals summing to one. The contract makes **no sharpness-preservation assertion** and does not claim to settle the campaign target.

The candidate's mechanism is an equality of distributions of the complete sixteen-row process after conditioning on equality or opposition of two independent class signs in different graph components. Repetition produces a mixture. This distinction matters: the proof is not asserting that either specified merge is individually score-improving or that any prescribed leaf is nonsharp.

## Item-by-item findings

### AC-026 — pairwise maximizing-row compatibility versus triple loss

Applicability: relevant as a possible hidden failure in composing several component mergers. Result: **PASS; the prohibited inference is absent**.

The proof never deduces a common maximizing row from pairwise intersections of maximizing-row sets. For two chosen components it equates the conditional law of the whole vector `(F(x))` over all sixteen rows with the corresponding leaf process. Applying the single deterministic functional `max_x` to identically distributed vectors is valid regardless of whether three or more component contributions have a common maximizing row.

A hostile test is to allow three components whose preferred row sets pairwise meet but have no common intersection. The first merge still follows by conditioning the full vector, without replacing a maximum of a sum by a sum of maxima. Each child is a new literal partition to which the same argument applies. The induction therefore does not introduce the pairwise-to-global step warned against here. No maximizing-row compatibility premise is used.

### AC-027 — static weights, state-dependent optimization, packing, and transversal

Applicability: relevant to the static nature of the claimed convex representation; the specialized packing/transversal objects themselves are absent. Result: **PASS**.

For a fixed current partition, choose the two components and their marked vertices before the random signs are sampled. The events `epsilon_u=epsilon_w` and `epsilon_u=-epsilon_w` have probability one half. The two resulting partitions are determined by the current partition and that branch choice, not by optimizing over the remaining sign values or their maximizing rows. Thus equation (2) has fixed coefficients one half.

After `k-1` rounds along a branch, where `k` is the original number of graph components, the graph is connected. With repeated leaves retained, every path has the fixed rational weight `2^(-(k-1))`; identifying duplicate leaves only adds their rational weights. Dependence of a later deterministic merge choice on the preceding branch partition does not make these weights depend on a sampled activation state. This supplies the static finite mixture required by the contract. No circuit packing, integral transversal, or replacement of a static optimization by an expectation of statewise optima occurs.

### AC-028 — exact token equalities and transitivity in gluing

Applicability: directly relevant to whether the purported merged leaves are actual partitions; no local-patch reconstruction is being attempted. Result: **PASS**.

For `pi_plus`, replace the two disjoint nonempty blocks `u` and `w` by their union and leave every other block intact. These blocks remain pairwise disjoint and cover all thirty labelled tokens, so they define a transitive equivalence relation by literal set membership. No local agreement hypothesis is needed.

For `pi_minus`, let `tau` exchange `(a,0)` and `(a,1)` exactly for edges of component `W`. This is a bijection of the original token set. Applying `tau` to every partition block produces pairwise disjoint blocks covering that same set. Every token incident to a vertex in `W` belongs to an edge in `W`, so a block in `W` has precisely its endpoint tokens exchanged. The unordered endpoint pair at each frequency remains the same pair of class names. Now merge the image of `w` with `u`, again by literal union of blocks. The marked vertices were in different components, so no edge previously joined them and no loop is created.

The attempted failure from nontransitive local compatibility cannot occur: every step starts with an actual partition and uses a global token bijection followed by one union of disjoint blocks. Iterating these operations preserves actual equality relations. The argument does not infer transitivity from pairwise patch data.

### AC-029 — quadratic endpoint parity and polarization

Applicability: the particular kernel/parity failure mode is **not applicable**; endpoint changes nevertheless require checking. Result: **PASS for this supplemental item**.

There is no endpoint-parity function on a selection kernel, no claim that basis tests certify a quadratic constraint, and no polarization argument. The proof instead gives an identity for every full sign assignment. For a class `c` in `W`, exchanging endpoints yields `q_c^tau(x)=-q_c(x)` for every row `x`; outside `W` it yields the original `q_c(x)`. On the opposition event set `epsilon'_c=-epsilon_c` in `W` and leave other signs unchanged. Then `epsilon_c q_c(x)=epsilon'_c q_c^tau(x)` for every class and every row. Since `u` is outside `W` and `w` is inside it, the conditioned opposition relation becomes `epsilon'_u=epsilon'_w`, allowing the actual merge.

This is an explicit whole-cube bijection, rather than a check on a collection of basis assignments. It covers all signs and retains endpoint orientation in the changed partition. The quadratic-parity shortcut warned against in AC-029 is not being used.

### AC-030 — sharpness changes under component averaging

Applicability: **direct and central**. Result: **PASS within the contract's expressly limited scope**.

The opening claim, contract, and final “Exact remaining gap” paragraph all state or respect the absence of sharpness preservation. Endpoint exchange and class merging may change a rank-three restriction's sharpness; this audit makes no assertion that they preserve it. A mixture beginning with a none-sharp partition is therefore not asserted to stay in that subcase.

The candidate explicitly says that sharp leaves require the source bound in a later assembly, and it does not execute that assembly. Its mention of `SRC-SELECTED` is a description of a future needed input, not a premise establishing the convex representation. With no promoted dependencies available here, this audit grants no derived universal upper bound.

For clarity, a later assembly would need to bound every connected leaf: connected none-sharp leaves by a proved remaining-subcase theorem and every connected leaf having a sharp restriction by a valid admitted theorem of the exact required scope. Only after both kinds are covered could the convex average bound be taken. This report neither assumes those inputs nor supplies them.

The candidate's conditional statement that a full-bound violation would produce some connected leaf with at least the original score follows from a finite convex average. It does not, on its own, classify that leaf as none-sharp. The text does not claim such a classification. Thus the exact claim survives the sharpness objection; a stronger none-sharp-preserving reduction would not be supported by this proof.

### AC-031 — saturated sums of range bounds and orientation consistency

Applicability: the specialized equality-case inference is **not applicable**. Result: **PASS for this supplemental item**.

The argument uses no saturated sum of range inequalities, no termwise saturation conclusion, and no rank/image cardinality calculation. Its score averaging comes from equality of complete conditional process laws, not from equality in an upper bound. In particular, it never infers that separate row ranges can be attained simultaneously.

Actual endpoint orientation remains in each `q_c(x)` through the coefficient difference for `b=0` and `b=1`. The `W` swap negates these coefficients explicitly, and the opposing class-sign change compensates exactly. Thus there is no hidden replacement of oriented endpoint data by an unoriented equality-case configuration. The absence of rank or range assertions is substantive: none is needed to conclude the conditional-law identity.

### AC-032 — affine eight-set support uniqueness

Applicability: **not applicable**. Result: **PASS for this supplemental item**.

There is no cut-support cardinality bound, affine eight-set argument, distinct-normal intersection calculation, or claimed uniqueness of a row difference. All sixteen rows remain present in `max_x F(x)` throughout. Graph connectedness is obtained by merging distinct components, and the sixteen-class conclusion uses a spanning tree in a graph with fifteen edge occurrences; it does not use a geometric uniqueness claim concerning frequencies or rows. No statement of the type warned against in AC-032 enters the proof.

## Substantive refutation attempts and limitations

The most plausible new-item attacks were (a) a multi-component loss invisible to pairwise row compatibility, (b) a state-dependent selection hidden inside the convex weights, (c) failure of literal token equivalence after endpoint swaps and repeated unions, and (d) invalid propagation of the none-sharp hypothesis. The vector-law identity defeats (a), deterministic branch partitions and fair binary conditioning defeat (b), global token bijections and disjoint-block unions defeat (c), and the explicit contract exclusion of sharpness preservation defeats (d) for the stated claim. Items AC-029, AC-031, and AC-032 do not supply omitted prerequisites because their parity, saturation, and affine-support mechanisms are absent from this argument.

No counterexample or proof gap arising from AC-026 through AC-032 was found. This conclusion is about the hash-bound candidate and its exact limited claim only. It is not a new verdict on AC-001 through AC-025, a sharpness-preserving theorem, a completed target assembly, or an authorization to promote any mathematical claim. Any modified candidate or broader use requires its own review.
