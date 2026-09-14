# Immutable hostile audit v1 — NINE-SEED-EXTENSION-001 v1

**Exact mathematical verdict: PASS.** This verdict applies only to `CANDIDATE_PROOF_v1.md` SHA256 `0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff` and `CLAIM_CONTRACT_v1.md` SHA256 `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c`, together with their explicitly allowed version-bound computational appendices. The nine literal fixed-seed extension inequalities survive hostile mathematical checking. No counterexample, invalid prune, omitted final class count, score discrepancy, source/output discrepancy, or mathematical gap was found.

This is a proof-aware hostile audit, not proof-blind independent reconstruction, leakage review, promotion, or external-family review. The candidate's mathematical label remains **candidate** until the prescribed cadence and root promotion. This does not prove that arbitrary partitions have one of these nine restrictions, does not settle the all-low-local branch, and does not resolve S-0001's universal conjecture or infinite-game bound.

## Isolation and exact inputs

The assignment was the first file read. Its actual hash was `bce2dbc7b721fa51fbe394d9bee4ae39e51e448142e66cdcef119a019c504db0`. All allowed input hashes were recorded immediately, before reading the checklist or other mathematical inputs, in `HOSTILE_INPUT_MANIFEST_v1.md`, SHA256 `7da3cef9caa6446dc47cae3f432ea50110d26355ad1556b4f7a22261c12edd8b`. The actual checklist hash was recorded as `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`, revision AC-0009, before its text was read. All named source and output files were inspected; the checklist's references were not followed.

No author/search discussion, brief, author-input manifest, leakage verdict, other audit/reconstruction, original source plan, pilot, original executable, route record, REGISTRY, FAILED, PROVED, web source, or child agent was used. Root communication was limited to role instructions, registration, and progress/outcome reporting. The allowed source's original runner was read, never imported or executed. All frozen input hashes were checked again after the authorized execution and remained unchanged.

## Authorized hostile evidence

Before any compiler or mathematical program was executed, this role saved the new source, runner and plan under `EVIDENCE/NINE_SEED_HOSTILE_v1`. Root reported that it had fully read them and registered their exact hashes, scope, costs, outputs and timeouts in R-0013, and authorized the following invocation once. This role did not read REGISTRY itself.

`python3 EVIDENCE/NINE_SEED_HOSTILE_v1/hostile_runner_v1.py`

The invocation occurred once and created only the new `run_v1` directory. The driver includes the allowed, hash-checked candidate source, adds new independent checking routines, and invokes the candidate full entry point inside the newly compiled executable for its replay phase. The original executable and runner were not executed. Compilation, independent checks, full replay, and reconciliation all completed successfully. Subprocess stdin was DEVNULL; the compile and mathematical logs were empty. No cap, timeout, exception, incomplete result, or residual occurred.

| New immutable artifact | SHA256 |
|---|---|
| EVIDENCE/NINE_SEED_HOSTILE_v1/hostile_check_v1.cpp | b33bdff7bca6b1ab1511bd14e2816fe2bfd9356da054c77cb670c7268730e538 |
| EVIDENCE/NINE_SEED_HOSTILE_v1/hostile_runner_v1.py | 84d80deb142fb12c339f0781181ed2e935c29af7d6b67647f14c881e0659d636 |
| EVIDENCE/NINE_SEED_HOSTILE_v1/hostile_plan_v1.md | 284e15002a9d69dc19d19bdfe3c2d003a4eea923920995c428b63fdca8f939e4 |
| EVIDENCE/NINE_SEED_HOSTILE_v1/run_v1/hostile_check | ab893d69284b7541c5818a4aaa3f8f4f360a52ea5e1e9f7341f4e28747be9db6 |
| EVIDENCE/NINE_SEED_HOSTILE_v1/run_v1/checks.jsonl | 8d6eb96092bb6ab02617d0715fc6e6e9a7efb5c4c9e35e9f2f319970a8aba7c5 |
| EVIDENCE/NINE_SEED_HOSTILE_v1/run_v1/replay.jsonl | 5aa23bbae04e9b5a970005ef796e1ec23bb0a81fd767791cfe475fb3bdc6289a |
| EVIDENCE/NINE_SEED_HOSTILE_v1/run_v1/report.json | 6bd273d7309dd9935893718385b9b4c4bb07be64291a28b9b80b2387175ea009 |
| EVIDENCE/NINE_SEED_HOSTILE_v1/run_v1/certificate.json | 519bd599f7ff819463b570779102791946348f2f0a8cd1815bf9a4c0eb46387b |
| run_v1/compile.log, run_v1/checks.log, run_v1/replay.log (each) | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |

The new certificate records the exact compile and execution commands, input/source/output hashes, zero return codes, and timeouts of 120 seconds for compilation, 300 seconds for independent checks, and 1560 seconds for replay. Measured independent-check time was 1.1574231658596545 seconds; replay time was 41.695075125200674 seconds; reconciliation took 0.011240625055506825 seconds. The runner's exact verdict was `HOSTILE_CHECKS_AND_FULL_REPLAY_PASS`.

## Mathematical checking and attempted failure modes

### 1. Literal objective, orientation and normalization

For p=a dot x, a separated pair contributes e_u p+e_v(1-p). In the active cases (e_u,e_v)=(0,1) and (1,0), its maximizing demand is respectively p=0 and p=1, exactly p=e_u with u the endpoint-b=0 class. Thus no endpoint reversal is hidden in the mismatch convention. The constant contribution has expectation 1/2 per pair; activity has expectation 1/2, without requiring independence between distinct frequency pairs. Consequently the exact averaged identity is A_S=3|S|/4-E delta_S, and the full threshold is E delta>=45/4-171/16=9/16. The integer certificate includes equality: 16D>=9*2^u.

The hostile direct-original routine separately enumerated every original class assignment and every literal row, calculating the original token score without the candidate score routine, Gray-code update, or complement pairing. It checked 347 seed/one-outside-pair prefixes, including all nine seeds and all legal first-pair extensions, and matched the loss normalization exactly. Seed numerator pairs were (161,7)/32 for every M seed, (322,14)/64 for N3 and N7, and (642,30)/128 for U. This corroborates the analytic identity; these finite examples are not its proof for arbitrary prefixes.

### 2. Full shared-bit law and complementary assignments

Fixing e_0=0 selects one representative of each two-element pair {e,1-e}. The proof does not assume delta(e)=delta(1-e). Activity is unchanged under complement, while every active demand flips; therefore at each identical row the complementary mismatch count is k-c_x. Its minimum is k-max c_x. Adding min c_x+k-max c_x recovers both losses, and summing representatives is exactly the original full 2^u-state sum.

The hostile checker exhaustively evaluated all 14,348,907 ternary words with an independent odometer that maintains separate original and complemented costs at every one of the sixteen rows. It used neither the candidate active/demand masks, its popcount row formula, nor its min+k-max expression. Every entry matched. This independently checked 229,582,512 word-row cases and the resulting sum 59,704,376. The checksum alone is not treated as proof. Zero-activity and one-activity states are in this exhaustive domain and require no positive incompatibility assumption.

### 3. Shared class identities, birth, undo and domain limits

Restriction equalities and inequalities are permanent. A descendant can enlarge seed classes and create new classes, but cannot merge distinct seed classes or split a seed class while still satisfying the contract. At a birth, copying the old pattern array to the new half exactly repeats the old prefix over a new independent bit. Two births require two such copies. An already assigned frequency is never changed to another frequency; adding a pair adds its ternary digit at a previously unused position. Recursive return removes that same digit with the same endpoint labels. Only the first 2^(used-1) entries are live; stale entries above that range are overwritten on later births. This gives a complete induction establishing the pattern invariant down and back up the traversal.

The hostile token-by-token recursion independently generated every prefix through two outside pairs and compared every live pattern to an independently encoded class-bit word. It also followed the all-fresh path for every seed to C=21,22,23, checking every representative at every stage. In total it checked 14,662 prefixes and 20,451,520 representative patterns. This specifically exercises class 22, the twenty-third actual bit, and both birth operations. It does not claim to test every deep mutation separately; the general guarantee is the preceding induction and complete source inspection.

The largest representative array index is 2^22-1. In expand(used), used never exceeds 22, so source and destination blocks fit the 2^22-entry allocation and do not overlap. Class arrays have 23 entries; count arrays have 24 entries. Ternary values stay below 3^15<2^24, and undo cannot underflow because the exact digit being removed is present at its distinct place. Table entries and row costs are at most 15. Literal score/loss sums are at most 15*2^23; threshold products fit uint64. The bounded work counters also fit uint64. No floating point determines a score, count, or prune.

### 4. Complete universe and canonical branching

For a given seed, the permanent r classes are distinct vertices. Sixteen outside tokens impose precisely eight complementary-pair conflicts and no cross-frequency conflict. The graph K_r disjoint 8K_2 therefore encodes the partition universe exactly, rather than a simplified class-interaction graph. It allows outside tokens to join any existing class, including seed classes, subject only to complementary separation.

The source loops first endpoint u=0,...,used, and second endpoint v=0,...,middle excluding u, where middle accounts for a first-endpoint birth. The next-class calculation handles old-old, new-old, old-new and two-new possibilities exactly. Every target extension has a unique such path after newly appearing classes are named in first-token order. Different paths cannot coalesce into the same equivalence relation. Conversely each path preserves all seed relations and complementary separation. There is no row-coordinate or frequency symmetry quotient. N3 and N7 are distinct literal problems, and N7's sole renaming is [0,1,2,3,5,4,-1], not a frequency or endpoint transformation.

### 5. Monotone pruning and complete charging

For every enlarged class-bit assignment and fixed row, descendant mismatches equal the prefix mismatches plus nonnegative new-pair penalties. Taking minima over the same sixteen rows preserves the inequality. Averaging added independent coordinates leaves the prefix expectation unchanged. This proves the direction needed for the threshold prune for every descendant; it does not use class coarsening, component averaging, local independence, rank reduction, or a common maximizing row across different states.

The count recurrence follows from u(u-1), 2u and one child with respectively zero, one and two births. Its truncation at class index 23 loses no reachable continuation because used+2*remaining<=r+16<=23 for every queried state. A completed path is charged at its first safe prefix or at an unsafe terminal. First-safe prefixes form an antichain, and canonical path uniqueness makes their descendant sets disjoint. Thus the per-C charges cover the entire domain if and only if no pending count remains. Counts by themselves would not establish the soundness of a prune; the monotonicity proof establishes that separately.

The hostile runner independently expanded the graph coloring polynomial (q)_r(q^2-q)^m in the falling-factorial basis via q(q)_k=(q)_(k+1)+k(q)_k, and separately computed its surjection/inclusion-exclusion coefficients with arbitrary-precision integers. They agreed for r=5,6,7 and every prefix depth m=0,...,8. All final-class vectors in the original output and fresh replay matched these counts, separately for every seed and every C, including C<10 and the maximal C=21/22/23. No other-sharp-plane or minimum-class prune occurs in full mode.

Every actual nonterminal has at most 21 classes and 463 children; the stated loose raw-tree bound is valid. The largest truncated recurrence branching sum is 506, and each eight-level count is below 2^72. Unsigned 128-bit descendant and safe-count arithmetic is sufficient. Inclusion-exclusion arithmetic is unbounded Python integer arithmetic. Counter/timeout failures cannot yield a complete accepted report: the source distinguishes capped status, pending counts and error records, and the new runner explicitly requires complete records and zero residual counts.

### 6. Full replay and exact output binding

The fresh replay completed all nine seeds, with safe=total and unsafe=pending=0 at every final class count. For each seed, its entire deterministic `seed`, `result` and `residual` records exactly matched the frozen source output, including all node, class, threshold, lookup and update fields. The independent runner checked a unique end record at exact parsed EOF, mode=full, nine completed seeds, zero errors, exact literal seed tuples and renamings, zero residual markers, source work caps, summary result records and aggregate arrays. It also checked all permitted original certificate input/output hash bindings.

| Seed | Replayed exact-loss prefixes | Replayed full leaves | Maximum evaluated prefix classes | Final class domain |
|---|---:|---:|---:|---|
| M1 | 44,165,079 | 186,932 | 14 | 5 through 21 |
| M2 | 60,376,825 | 241,198 | 14 | 5 through 21 |
| M3 | 48,113,320 | 241,978 | 14 | 5 through 21 |
| M4 | 55,340,949 | 241,602 | 14 | 5 through 21 |
| M5 | 38,740,775 | 125,912 | 14 | 5 through 21 |
| M6 | 44,280,493 | 151,872 | 14 | 5 through 21 |
| N3 | 147,356,699 | 372,036 | 15 | 6 through 22 |
| N7 | 176,076,818 | 402,442 | 15 | 6 through 22 |
| U | 226,560,360 | 734,896 | 15 | 7 through 23 |

Each M seed covers 54,842,962,680,385 extensions; each N seed covers 286,551,104,244,401; U covers 1,363,729,957,204,481. These totals summarize, and do not replace, the verified per-class vectors. Higher final class counts are certified by the prefix monotonicity and exact descendant charges, not excluded by the observed evaluated-prefix maxima.

## AC-0009 checklist disposition

“PASS — not invoked” means the candidate does not use that failure-prone inference, with the concrete scope explanation given below. Leakage-only items are explicitly reserved; this mathematical verdict does not decide them.

| ID | Disposition and concrete evidence |
|---|---|
| AC-001 | PASS. The contract bounds each partition in nine exact seed domains. It does not identify one score with the global optimum or claim a target refutation. |
| AC-002 | PASS. All thirty labelled tokens appear on full paths; all sixteen literal rows occur in both evaluation methods; all final C=r,...,r+16 are independently count-checked. |
| AC-003 | PASS. Every token reads its actual class bit; class birth adds a coordinate without modifying existing identities. No restriction independence is asserted. |
| AC-004 | PASS for contracted scope. Only the fixed H restriction is prescribed. Its classes neither split nor merge, and other fourteen planes are unrestricted. The theorem requires no assertion of global none-sharpness. The unused residual diagnostic computes surviving local classes afresh. |
| AC-005 | PASS — not invoked. No sharp catalog, numerical/catalog equivalence, catalog cardinality, or catalog transport is a premise or pruning condition. |
| AC-006 | PASS. Seed pairs are separated and every branch rejects equal endpoints; all cross-frequency identifications allowed by the literal seed persist. |
| AC-007 | PASS. Canonical token partitions include parallel edges, disconnected class graphs, singleton classes and unrestricted degree. No graph component is removed or scored separately. Local class disappearance does not enter the proof. |
| AC-008 | PASS. The only monotone inference is pointwise addition of nonnegative mismatch costs, then minimum, then expectation with extra coordinates averaged. Its direction is proved in section 5 above. |
| AC-009 | PASS — not invoked. There is no incidence averaging or inference that a local 161/32 bound alone suffices globally. The 9/16 global loss certificate is checked directly. |
| AC-010 | PASS. Only class-name canonicalization is used. No frequency, row, constant-term or affine symmetry reduction is made; the complement operation sums both original losses. |
| AC-011 | PASS. The global desired inequality is converted to a normalized exact loss inequality, then established by separately proved safe pruning and complete execution. No equivalent compatibility lemma is assumed. |
| AC-012 | PASS. Exact integer tests, complete full-mode traversal, independent per-C counts, and zero pending/unsafe records establish finite universal coverage on the contracted domains. |
| AC-013 | PASS — no refutation claimed. No auxiliary counterexample is presented as a refutation of S-0001; the registered execution found no unsafe contracted leaf. |
| AC-014 | PASS — conclusion not claimed. There is no equality, matching partition, or V_2 consequence asserted by this candidate. |
| AC-015 | PASS. Exact contract/proof/source/output versions are hash-bound. No promoted mathematical dependency is assumed; this audit confers no promotion or external-family status. Original plan/binary provenance limits are explicit below. |
| AC-016 | RESERVED to separate leakage role. No reconstruction brief was read or judged; no mathematical PASS is inferred from a leakage disposition. |
| AC-017 | PASS. No positive incompatibility is required in zero/full or one-active states. The complete ternary oracle includes these states and the source permits zero prefix loss. |
| AC-018 | PASS — incidence mechanism not invoked. The quantitative mechanism is the exact 9/16 prefix certificate plus monotone extension and complete accounting. |
| AC-019 | PASS. Ternary positions retain every actual frequency label and active endpoint demand. No ordinary activation-weight enumerator replaces the row geometry. Every ternary entry was independently checked. |
| AC-020 | PASS. Each state takes its own row minimum before averaging; paired entries sum two separately justified minima. There is no pre-averaging polynomial minimization. |
| AC-021 | PASS. Every seed and outside pair has literal endpoint b-orientation. Ternary demand reads the b=0 class; direct original-token checks and literal-record matching validate this orientation. |
| AC-022 | PASS for the exact domain. No universal forbidden-pattern theorem is asserted. The extension universe includes its smallest-class dense cases and every fresh outside singleton case. The thirty-singleton partition does not have any contracted seed and is not claimed covered. |
| AC-023 | PASS. The full independent class-bit cube is retained, modulo exact pairing of complementary states; covariance or pairwise independence is never substituted for its law. |
| AC-024 | PASS. No merge monotonicity is assumed. Existing classes never merge during extension; only new independent coordinates are added. |
| AC-025 | PASS. Original-token normalization is derived directly, giving A4=45/4-E delta. No unverified Fourier-width scaling is imported; 347 exact original-score comparisons independently corroborate it. |
| AC-026 | PASS. All active demands are minimized simultaneously over the same sixteen rows within each global state. No pairwise intersection argument replaces the simultaneous minimum. |
| AC-027 | PASS — not invoked. No circuit packing, fractional packing, state-dependent weight relaxation or integral transversal is used. |
| AC-028 | PASS. Global class labels give a genuine token equivalence relation at every step; unique restricted-growth paths prove coverage. No gluing of pairwise-compatible local partitions is used. |
| AC-029 | PASS — basis reduction not invoked. The evaluator checks full global bit assignments and preserves actual demands. No parity identity is inferred from basis tests or an unproved polarization claim. |
| AC-030 | PASS — component reduction not invoked. The candidate neither averages components nor excludes descendants on the basis of another sharp leaf. |
| AC-031 | PASS — saturated-range argument not invoked. No termwise-equality or rank/image-count assumption replaces the actual sixteen-row evaluation; orientation is retained. |
| AC-032 | PASS — not invoked. No affine eight-set support uniqueness or row-difference uniqueness is asserted. |
| AC-033 | PASS — catalog exclusion not invoked. The proof makes no claim that sharp template graphs are connected and does not discard disconnected seed/extension class graphs. |
| AC-034 | PASS. N3 and N7 remain separate literal frequency/endpoints problems; their complete deterministic output records are independently bound to their respective seed arrays. Only N7's actual class renaming is performed. |
| AC-035 | PASS — not invoked. No coefficient feasibility, prescribed mean/cell-mass feasibility, total-variation contraction or common-output realization is used. |
| AC-036 | PASS. The claim is exactly nine fixed-seed implications, with no completeness assertion for a higher-than-five catalog and no all-low-local consequence. Intermediate local score ranges are not silently absorbed. |
| AC-037 | PASS for contracted scope. The fixed seed class counts are computed from literal surviving seed tokens. No constant class count across all planes is claimed. The residual helper's class-remapping loop is source-inspected but that unused branch is not represented as independently runtime-tested. |
| AC-038 | RESERVED to separate leakage role. The proof-blind contract's permitted information boundary is not adjudicated here. No brief, leakage report or reconstruction artifact was read. |

## Explicit evidentiary limits and final disposition

The finite claims independently checked here are the entire ternary loss table; all tested literal original-score sums; all tested pattern states, including maximum-class paths; graph-polynomial/surjection counts at every r and depth used; every completed seed and final-class accounting record; and the allowed hash bindings. The complete traversal was freshly replayed using the reviewed candidate algorithm, not rewritten independently. Its pruning and mutation invariants were audited analytically and supplemented with independent component implementations. Neither the original runner's internal cross-checks nor this source-aware replay is called proof-blind reconstruction.

The original plan and original executable are outside the input allowlist. Their hashes and historical execution commands were visible as claims inside the allowed candidate/certificate; their underlying files and historical registration were not independently verified by this role. The new registered compilation and complete replay establish a fresh source-to-execution-to-output binding and reproduce all mathematical result records, so this provenance limitation does not leave an unchecked finite mathematical conclusion behind this PASS. Exact historical original-plan/binary provenance, leakage disposition, independent reconstruction, later exact comparison, and any external-family review remain outside this verdict.

**Final exact verdict: PASS for the mathematical correctness of NINE-SEED-EXTENSION-001 v1 on its nine literal contracted domains.** No candidate file was changed, no stronger theorem was inferred, and no promotion was made.
