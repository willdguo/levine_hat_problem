# Immutable hostile audit record — R-ZEROSHARP-COMP fixed-plane classification v4

**Audit version:** `R-ZEROSHARP-COMP-fixed-plane-classification_v4_hostile_audit_v1`  
**Verdict:** **PASS**  
**Scope:** exact intrinsic v4 contract only. This verdict does not prove the universal affine-partition conjecture or the `V_2` consequence.

## Authenticated inputs and isolation

The auditor read no campaign ledger, prior audit, reconstruction brief, search transcript, route commentary, or other candidate/evidence. Each allowlisted input was authenticated before its content was read:

| input | SHA-256 | result |
|---|---|---|
| `STATEMENT.md` | `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` | match |
| v4 contract | `a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b` | match |
| v4 candidate proof | `f1bad7dcd831f1840c5cde932387d8211714752063f4aa6bf67dba7e97b6b616` | match |
| v3 evidence tar | `398fc130c784fb9be822184ceef2bf77c61545cf1d7c5e5ef8c8138fbd0c2c63` | match |
| v3 evidence manifest | `51549e42b282637563584df1e477e6e94ece958cda8b0abbdddd4d4db5085f24` | match |
| `AUDIT_CHECKLIST.md` revision AC-0036 | `9e117983d94dc759f4ad862dd0e1b28e783e4deef57170719ff4adc921e61862` | match |

The tar has exactly 26 unique, safe, regular-file members. Every member name, byte count, SHA-256, mode `0444`, uid/gid zero, empty uname/gname, and mtime zero agrees with the manifest. No member was inspected before this authentication completed.

## Exact claim tests

1. **Domain and quantifiers — PASS.** The paired-RGS recurrence independently gives `65,766,991` words and exactly the contract's class histogram for every active-class count 2 through 14. The enumeration is bijective: `(0,1)` is forced, and each later ordered separated pair is partitioned into `k(k-1)` old/old, `2k` one-new, and one two-new choices. The rerun checks generated rank against the sequential index at every leaf. Disconnected endpoint graphs, repeated class pairs, parallel frequency edges, either orientation, and every separated fourteen-token relation are included. Loops are excluded by the definition of `X`, not silently pruned.

2. **Loss identities and polarity — PASS.** An independent implementation evaluated all 16,384 endpoint masks and all 16 rows. Literal loss equals the direct cut-disagreement loss mask by mask. Opposite polarity at `m` equals direct polarity at the fourteen-bit complement of `m`. Both histograms are `0:10776, 1:5432, 2:168, 3:8`. The unnormalized Walsh complement-sign identity holds at every mask. The fourth row bit is deliberately unused, so all eight three-bit functionals occur twice among the required sixteen rows, including row zero.

3. **Exact expectation — PASS.** For class-constant masks, the primal average and the Walsh/orthogonal-complement expression are exact applications of character orthogonality. The implementation selects the smaller enumeration but uses no approximation. The threshold test is the integer comparison `16*numerator` versus `9*denominator`; equality remains a separate bucket.

4. **Effective action and sharp catalog — PASS.** Independent generation found 168 elements of `GL(3,2)` and eight translations, hence 1,344 distinct effective token actions. The archived source also reconstructs the same action from 21,504 four-dimensional actions with kernel 16 and checks both loss polarities on all `1,344 × 16,384` action/mask pairs. The five template images are pairwise disjoint with sizes `1,344, 672, 112, 448, 1,344`. All 3,920 sharp words have exact loss `3/16`. Complete action expansion gives exactly the eight stated numeric canonical representatives and orbit sizes `336,336,1344,112,224,672,224,672`.

5. **Complete intrinsic census — PASS.** Recompiling the authenticated C++ source and running it on the authenticated archive input reproduced the census output byte-for-byte at `ef227b65dbd75c60a9e52d25ad2bdb610dcf631fe92b6e6201202aa4ae32a323` and the additions byte-for-byte at `5dd950890a167696291fce4ddf521250ed416abbe6e42b365565e2822f3f5025`. All certificate fields except elapsed time and peak RSS match exactly. The intrinsic collapse is:

   | sharp | `<9/16` | `=9/16` | `>9/16` |
   |---:|---:|---:|---:|
   | no | 65,615,083 | 124,124 | 23,864 |
   | yes | 3,920 | 0 | 0 |

   The six cells sum to `65,766,991`. Shortcut membership is not assumed to certify loss: every interface representative is re-evaluated with the correct-polarity kernel, its entire action orbit is authenticated and proved invariant, every sharp word is evaluated by both exact routes, and every word outside both verified sets is evaluated directly by the exact primal-or-dual formula.

6. **Orbit decomposition and frontier — PASS.** The complete source rerun verifies all frontier orbit sizes, disjointness, and coverage, with orbit-size sum `65,615,083` and exactly `53,186` nonsharp strict-loss orbits. Independently, all 53,186 serialized representatives were parsed as fourteen-integer tuples, checked RGS/separation/class count, recomputed under both polarities, confirmed nonsharp and strictly below `9/16`, and sorted numerically. A separate reconstruction of the bytes from the authenticated producing sets exactly equals the archived frontier. The first three lines, final summary, LF-only newlines, byte count, and SHA-256 `146707f005df3d598e53d608257cd7b805eceec7f0ed5c0fe4e4953b55b0dff6` all match. Orbit sizes are used only for coverage totals, never as loss weights.

7. **Exception and historical repair — PASS.** The preserved decimal-order failure remains authenticated. The numeric repair is real, not cosmetic. The smallest exception `0,1,0,1,0,1,0,2,0,2,0,3,0,3` is separated, RGS-canonical, outside the sharp catalog and the canonical interface orbit list, and has exact loss `3/8` under both endpoint polarities. The retained/omitted/addition arithmetic reconciles separately: five retained sharp orbits and 3,136 relations are removed; 8,263 nonsharp orbits and 8,961,652 relations are added.

8. **Intrinsic versus interface scope — PASS.** `X`, `S`, `rho_U`, the intrinsic census, `F`, and its canonical frontier are all defined without the auxiliary interface. The interface is used only by the producing computation as an authenticated acceleration set; its false historical omission sentence is parsed for file identity but never used as a coverage premise. Full-domain enumeration supplies coverage. Thus v4 has no forbidden auxiliary file-defined theorem object and makes no `G8`, selected-one, terminal, universal-bound, or infinite-game claim.

9. **Circularity, citations, and integer safety — PASS.** There is no promoted mathematical dependency and no external cited theorem used to establish the finite classification. `STATEMENT.md` supplies ambient definitions only. The proof is a bounded enumeration with explicit bijections and exact loss formulas, not a restatement of the target. Reviewed ranges fit the declared types: labels and mask losses fit 8 bits; token masks fit 16 bits; ranks/counters fit 64 bits; Walsh coefficients and dual sums fit signed 64 bits; threshold products use unsigned 128 bits; bitset accesses are bounds checked.

10. **Reproducibility — PASS.** Apple clang 17 rebuilt the exact archived source with the specified C++20/O3/warning flags. The complete run finished successfully with closed stdin and no network, reproduced both deterministic outputs exactly, and reproduced all non-runtime certificate fields. The location-bound historical Python helper is not needed as a replay premise; an audit-authored independent implementation reproduced the intrinsic mathematical identities and frontier bytes from the authenticated archive objects.

## AC-001 through AC-178 disposition

Legend: **P** = applicable and passed; **S** = scope guard passed; **N** = irrelevant to this exact fixed-plane v4 claim (and no inference from it was used).

| ID | result | disposition |
|---|---|---|
| AC-001 | P/S | Local theorem correctly uses fourteen plane tokens and all sixteen rows; it makes no thirty-token root claim. |
| AC-002 | S | No universal-partition claim; quantification is exactly over all separated local relations `X`. |
| AC-003 | N | No restriction of global class bits or merging of surviving global classes. |
| AC-004 | P | Exact finite averages/minima only; no invalid max/expectation exchange. |
| AC-005 | N | No global plane-incidence averaging coefficient. |
| AC-006 | N | No local-to-global compatibility inference. |
| AC-007 | P | Action coverage, equality of constructions, invariance, stabilizers, and orbit sizes checked. |
| AC-008 | P | All decisive comparisons are integer/dyadic exact. |
| AC-009 | P | Finite enumeration and identities are noncircular. |
| AC-010 | S | No hat-game consequence claimed. |
| AC-011 | N | This is neither a main-conjecture refutation nor a counterexample claim. |
| AC-012 | P | Sharp/nonsharp and `<,=,>` cells are disjoint, exhaustive, and retain equality. |
| AC-013 | P | No promoted mathematical dependency; ambient statement only. |
| AC-014 | P | Finite encodings, parsers, traversal, shortcut validation, and certificate checks audited. |
| AC-015 | N | Pinned PDF was not read or treated as instruction. |
| AC-016 | N | No reconstruction brief audited here. |
| AC-017 | P | Endpoint zero/one and selection polarity checked directly against the literal loss. |
| AC-018 | N | No additive-line inconsistency argument. |
| AC-019 | N | No probabilistic witness charging. |
| AC-020 | N | No `s=12,13,14,15` threshold split. |
| AC-021 | N | No reconstruction-brief authorization decision. |
| AC-022 | N | No graphic-cutspace dimension claim. |
| AC-023 | N | No `M(D)` claim. |
| AC-024 | S | No D-only result is promoted to the main conjecture. |
| AC-025 | P | The applicable RGS clauses pass: ordered endpoints retained, separation exact, leaf count independent. |
| AC-026 | N | No high-rank cutspace shortcut. |
| AC-027 | N | No `s=13` argument. |
| AC-028 | N | No `s=14` plane-cover argument. |
| AC-029 | P | Endpoint relations, orientations, domain count, disjoint sharp images, and exhaustive sharp orbits verified. |
| AC-030 | N | No fifteen-plane overlap inequality. |
| AC-031 | N | No global gluing certificate. |
| AC-032 | S | No global loss inferred from local sharp profiles. |
| AC-033 | N | No global-orientation quotient. |
| AC-034 | N | No pair-completion bound. |
| AC-035 | N | No subtree pruning or memoized completion quotient. |
| AC-036 | N | No seven-plane selection census. |
| AC-037 | N | No sharp-plane gluing/coarsening. |
| AC-038 | N | No local-to-global ceiling. |
| AC-039 | S | No seven-sharp or remaining-stratum claim. |
| AC-040 | N | No rank-four coding solver. |
| AC-041 | N | No seventeen-shape normalization. |
| AC-042 | N | No coding-to-graph equivalence. |
| AC-043 | N | No displayed equality partition. |
| AC-044 | N | No loop-deletion coding inequality. |
| AC-045 | N | No rank-five graph witness. |
| AC-046 | N | No normalized cut-fiber claim. |
| AC-047 | N | No `g(D)`/`M(D)` computation. |
| AC-048 | S | No D-only obstruction is generalized. |
| AC-049 | N | No paired-ceiling local minorant. |
| AC-050 | N | No complement-paired ceiling step. |
| AC-051 | N | No graphic-cutspace distribution claim. |
| AC-052 | S | No auxiliary PC claim or main consequence. |
| AC-053 | N | No five/six-plane-set orbit list. |
| AC-054 | N | No exactly-five/six global layer. |
| AC-055 | N | No global coarsening certificate. |
| AC-056 | N | No fifteen-plane shared-state evaluation. |
| AC-057 | S | No monotonic inference between sharp layers. |
| AC-058 | N | No transport interruption premise. |
| AC-059 | N | No R3 coding certificate. |
| AC-060 | S | No function-rank/graph-rank inference. |
| AC-061 | N | No hyperplane coding refinement. |
| AC-062 | N | No 2,200-shape R4 test. |
| AC-063 | N | No ten-contraction inequality. |
| AC-064 | S | No R4-code or rank extension claimed. |
| AC-065 | N | No paired-ceiling fifteen-plane candidate. |
| AC-066 | N | No paired-ceiling cut witness. |
| AC-067 | N | No `16×15` `g_P` table. |
| AC-068 | N | No exploratory paired-ceiling search premise. |
| AC-069 | S | No PC refutation generalized. |
| AC-070 | N | Superseded paired-ceiling manifest not cited. |
| AC-071 | N | No aggregate-contraction computation. |
| AC-072 | S | No contraction strengthening conclusion. |
| AC-073 | N | No paired-distance change of variables. |
| AC-074 | N | No `E_z/F_z` decomposition. |
| AC-075 | N | No slice-selection lower bound. |
| AC-076 | N | No affine-slice self-dual code. |
| AC-077 | N | No punctured-syndrome formula. |
| AC-078 | N | No inactive-label syndrome charge. |
| AC-079 | N | No four-plane-set orbit census. |
| AC-080 | N | No logical-state global gluing quotient. |
| AC-081 | N | No exactly-four global coarsening. |
| AC-082 | N | No exactly-four shared-state census. |
| AC-083 | S | No inference from three-sharp skeletons. |
| AC-084 | N | No memory-limit transport issue. |
| AC-085 | N | No paired-ceiling reconstruction hint. |
| AC-086 | N | No rank-four weight-geometry incidence sum. |
| AC-087 | N | No `w_5` selected-pair assertion. |
| AC-088 | N | No `S=14` zero-set classification. |
| AC-089 | N | No labeled-placement reduction. |
| AC-090 | N | No weight-geometry v1/v2 citation. |
| AC-091 | N | No vectorial-Walsh constant-state extension. |
| AC-092 | N | No support-function graph interchange. |
| AC-093 | N | No Fourier-energy bound. |
| AC-094 | N | No projective-line geometry inequality. |
| AC-095 | N | No line-free-set orbit classification. |
| AC-096 | N | No 37-branch test. |
| AC-097 | N | No solver result or R4-code witness. |
| AC-098 | S | No necessary condition is treated as a decision theorem. |
| AC-099 | N | No fixed-`C` global coarsening recursion. |
| AC-100 | N | No exactly-three global emissions. |
| AC-101 | N | No global shared-state evaluator. |
| AC-102 | S | No merge monotonicity inferred. |
| AC-103 | N | No external-memory shards. |
| AC-104 | N | No failed `C=6` run premise. |
| AC-105 | N | No R3 equality geometry. |
| AC-106 | N | No thirty-row function reconstruction. |
| AC-107 | N | No UNKNOWN solver branch. |
| AC-108 | S | No local-code gluing inference. |
| AC-109 | N | No two-pair attachment polynomial. |
| AC-110 | N | No `U_2` completion cap. |
| AC-111 | N | No cap shortcut. |
| AC-112 | N | No equality-dominance completion action. |
| AC-113 | N | No thirty-state exact-B domain. |
| AC-114 | N | No 8,000-to-309 normalization. |
| AC-115 | N | No pointwise projection. |
| AC-116 | N | No positive-weight proof tree. |
| AC-117 | N | No mismatch propagation certificate. |
| AC-118 | N | No 309-orbit proof-tree certificate. |
| AC-119 | S | No exact-B lemma or dependent status. |
| AC-120 | N | Candidate does not mislabel a truncated displayed block as exact output; hashes bind full bytes. |
| AC-121 | N | No B-certificate serialization-order claim. |
| AC-122 | N | No `C=8,9` sharded global census. |
| AC-123 | N | No fixed-`C` evaluator specialization. |
| AC-124 | S | No `C>=10` or lower-sharp-layer inference. |
| AC-125 | N | No pair of global minimum witnesses. |
| AC-126 | N | No R3 thirty-state directed-pair domain. |
| AC-127 | N | The 168-map count is independently checked here, but no R3 basis-cost conclusion is used. |
| AC-128 | N | No three-edge multigraph orbit census. |
| AC-129 | N | No truncated R3 dynamic program. |
| AC-130 | N | No R3 theorem/source binding. |
| AC-131 | N | No S14 hyperplane-to-R3 dependency. |
| AC-132 | N | No S14 distinct-pair incidence inequality. |
| AC-133 | N | No S14 coset classification. |
| AC-134 | N | No S14 normalization to promoted patterns. |
| AC-135 | N | No S14 dimension-two/three restriction. |
| AC-136 | S | No S14 exclusion or root consequence. |
| AC-137 | N | No fixed rank-six graph. |
| AC-138 | N | No fixed-graph raw-score identity. |
| AC-139 | N | No seven-class 128-state score. |
| AC-140 | N | No 32,768-orientation enumeration. |
| AC-141 | N | No fixed-rank-six `P` histogram. |
| AC-142 | N | No mask-261 partition. |
| AC-143 | S | No fixed-witness family theorem generalized. |
| AC-144 | N | No global `A_4` class-incidence identity. |
| AC-145 | N | No `s<=14` case split. |
| AC-146 | N | No `s=13` partner argument. |
| AC-147 | N | No nontriangle-line probability. |
| AC-148 | N | No universal seven-edge minorant lemma. |
| AC-149 | P/N | The shared 65,766,991 RGS leaf count is independently reconciled; rank/subspace clauses belong to another theorem. |
| AC-150 | N | No `s=14` eight-plane averaging. |
| AC-151 | S | No `s<=14` theorem or extension to `s=15`. |
| AC-152 | N | No nonadjacent-merge graph. |
| AC-153 | N | No merge-obstruction raw-score identity. |
| AC-154 | N | No nonedge contraction/Fourier coefficient. |
| AC-155 | N | No six-contraction numerical witness. |
| AC-156 | N | No merge-obstruction checker. |
| AC-157 | S | No merge obstruction is treated as a target counterexample. |
| AC-158 | N | No signed-code witness domain. |
| AC-159 | N | No signed-code input/output encoding. |
| AC-160 | N | No signed mismatch certificate. |
| AC-161 | S | No signed-induction invariant conclusion. |
| AC-162 | N | No transformed-ancestor pruning or chain is used. |
| AC-163 | P | Exact image sets distinguish eight sharp orbits from five retained ones; three omitted orbits contain 784 relations. |
| AC-164 | P | Literal one-sided polarity and complement pairing checked separately on all masks and representatives. |
| AC-165 | P | All immutable inputs authenticated before reading; no mismatch or restoration event occurred. |
| AC-166 | P | Numeric tuple ordering checked; preserved decimal-order failure and numeric repair authenticated. |
| AC-167 | P | Every shortcut representative and every sharp word is exact-loss checked; invariance and equality bucket verified. |
| AC-168 | P | Additions are outside both sets, orbit-disjoint, exhaustive, and not promoted to a terminal theorem. |
| AC-169 | P | Interface used only as an expanded finite set; full-domain census, not its header sentence, proves coverage. |
| AC-170 | S | Contract explicitly disclaims global zero-sharp, selected-one, terminal, and universal conclusions. |
| AC-171 | P | Smallest exception identity, separation, canonicality, set exclusions, and both polarities checked. |
| AC-172 | P | Orbit and relation arithmetic reconciled separately; no objective weighting by orbit size. |
| AC-173 | S | Verdict remains only a finite fixed-plane dependency; no conjecture or `V_2` advancement. |
| AC-174 | P | Contract objects are intrinsic; auxiliary interface is producing-proof acceleration only and is not required by the theorem definition. |
| AC-175 | N | No `G7`-to-`G8` quotient transition. |
| AC-176 | N | No `G8` raw-preimage/orbit-size count. |
| AC-177 | N | No repaired `G8` fixed-list certificate. |
| AC-178 | N | No independent-line-cover argument or global compatibility claim. |

All 178 checklist items are accounted for; no applicable item failed.

## Audit evidence

All audit-only source, logs, rerun outputs, certificates, extracted authenticated archive members, and reports are under `AUDITS/R-ZEROSHARP-COMP-fixed-plane-classification_v4_hostile_audit_v1_evidence/`.

The audit-evidence manifest contains 37 members and has SHA-256:

`a2f5c61f6996280c7af70b7c7aca0bce4e61ac64671b2349695b35ccee12e6cc`

## Final exact-version verdict

**PASS — exact contract `R-ZEROSHARP-COMP intrinsic fixed-plane classification v4`, SHA-256 `a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b`, with candidate proof SHA-256 `f1bad7dcd831f1840c5cde932387d8211714752063f4aa6bf67dba7e97b6b616`.**

No shared ledger was modified.
