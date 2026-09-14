# PREFIX_EXTENSION matured W3 — complete nine-seed extension certificate

Frozen substantive deliverable v1, 2026-09-11. Mathematical status: **self-audited**. All nine fixed-seed extension domains were completely certified by the registered exact run below. Cross-family review, independent reconstruction and promotion have not run. **The all-low-local branch, and therefore S-0001 as a whole, remain unresolved.** No new independent-wave credit is claimed.

## 1. Completed theorem and literal domain

**Theorem W3.1.** For each of the following nine ordered seed partitions on frequencies 1,...,7 of H={a:a_4=0}, every all-separated extension to all thirty rank-four tokens satisfies A4<=171/16. No condition on any other sharp plane is imposed. Every final class count r,...,r+16 is included.

| Seed | Literal ordered endpoint pairs | r | Original local score sum / denominator | Local loss sum / denominator |
|---|---|---:|---:|---:|
| M1 | (01,01,02,03,04,31,41) | 5 | 161/32 | 7/32 |
| M2 | (01,01,02,03,13,43,23) | 5 | 161/32 | 7/32 |
| M3 | (01,01,02,03,31,41,04) | 5 | 161/32 | 7/32 |
| M4 | (01,01,23,02,12,13,42) | 5 | 161/32 | 7/32 |
| M5 | (01,02,03,04,12,24,34) | 5 | 161/32 | 7/32 |
| M6 | (01,02,12,03,13,24,04) | 5 | 161/32 | 7/32 |
| N3 | (01,02,03,04,14,24,35) | 6 | 322/64 | 14/64 |
| N7 | (01,02,35,04,14,24,03) | 6 | 322/64 | 14/64 |
| U | (01,02,12,03,14,15,06) | 7 | 642/128 | 30/128 |

Pair order is (c(a,0),c(a,1)). Only class names are canonicalized; N7's old names 4 and5 exchange canonical labels at first appearance. Every original tuple and renaming is emitted. Reversed pairs such as31 and42 are never sorted.

This fixed-seed theorem does not need catalogue completeness or the selected-sharp theorem. The source reconstructs its seed numerators directly on the literal original score and certifies every extension using only the score law and finite coverage below.

## 2. Complete score and pruning proof

At a separated pair a with classes u,v and chi_a(x)=(-1)^(a dot x), the original score contribution is

`(e_u+e_v)/2+(e_v-e_u)chi_a(x)/2`.

An active pair e_u!=e_v prefers a dot x=e_u. For assigned frequencies S, let delta_S(e) be the minimum number of active equations violated by one of the sixteen original rows. Every row, including zero, is included. The maximal signed sum is the number of active pairs minus twice delta_S. Each separated pair is active with probability1/2, independently of any correlations with other pairs. Linearity of expectation therefore gives

`A_S=3|S|/4-E delta_S`; in particular `A4=45/4-E delta_full`.

The desired upper bound is exactly `E delta_full>=9/16`.

A legal extension never merges or splits an existing class; it only adjoins independent bits for genuinely new classes. At any fixed enlarged bit assignment, adding pair penalties increases each row cost and therefore cannot decrease its minimum. Averaging irrelevant fresh bits leaves the old expectation unchanged. Hence a prefix with u classes and exact full-bit numerator D certifies every descendant whenever

`16D>=9*2^u`.

This monotonicity includes equality, arbitrary disconnected components, parallel edges, shared endpoints, singleton classes and later reuse of fresh classes.

## 3. Full-bit computation, with no false gauge

The source groups the original2^u assignments into pairs {e,1-e}, represented by e_0=0. It adds both losses, without asserting that they agree. Each assigned frequency has ternary digit0 if inactive,1 if active with tail demand0, or2 if active with tail demand1. Unassigned pairs have digit0.

For all3^15=14,348,907 words, the source literally evaluates the mismatch cost c_x at all sixteen rows. If k frequencies are active, the complemented assignment has cost k-c_x at the same row. Thus the exact contribution of the complement pair is

`min_x c_x+k-max_x c_x`.

The full table covers229,582,512 row cases and has paired-value sum59,704,376. A prefix numerator sums this table over its entire2^(u-1) representative cube. Class births duplicate the old table over the new independent coordinate before adding the new pair. Two births require two doublings. The class domain reaches23, the paired state capacity is2^22, and the corresponding original cube is2^23. No class bit is replaced by an independent edge bit or by a per-plane copy.

The maximal **actually evaluated** prefix class counts were14 for M1–M6 and15 for N3,N7,U. This is a consequence of safe-prefix pruning, not a restriction on final classes: every final class count through23 is charged by the exact descendant recurrence. Unborn bits remain covered by the proved averaging lift.

## 4. Complete canonical births and exact counts

Fix the scan of outside frequencies8,...,15, with endpoint0 before endpoint1. At u existing classes, a pair has u(u-1) ordered distinct old-old choices,2u choices with exactly one fresh class, and one choice with two fresh classes u,u+1. These choices are all present. A newly born class can receive any later token, and different existing classes never merge.

Given any final extension, assigning each new class its name at its first scanned token produces exactly one path. Conversely every legal path produces a separated partition extending the seed. Two paths cannot represent the same partition because their first differing token imposes a different equivalence relation permanently. Thus the extension conflict graph is exactly K_r disjoint8K_2, with no additional compatibility assumption.

Let F_m(u,C) count m-pair completions to final class count C. Then

`F_0(u,C)=1[u=C]`,

`F_m(u,C)=u(u-1)F_(m-1)(u,C)+2uF_(m-1)(u+1,C)+F_(m-1)(u+2,C)`.

A safe prefix at depth j charges F_(8-j)(u,C) to each final class C. Safe prefixes form an antichain, so their descendant sets are disjoint; an unsafe full leaf would charge one to its own class count. Complete traversal therefore reconciles safe+unsafe=F_8(r,C), separately for every seed and C.

The runner independently expresses the count using the chromatic polynomial of K_r disjoint8K_2:

`F_8(r,C)=(1/C!) sum_(q=0,...,C) (-1)^(C-q) binom(C,q)(q)_r[q(q-1)]^8`.

It evaluates this formula in arbitrary-precision integers, separately computes a forward recurrence, and requires both to equal the source's full per-class totals. This is a same-authored mathematical cross-check, not independent audit.

## 5. Completed traversal and all-class reconciliation

The registered full run evaluated841,011,318 pair-boundary prefixes. Every seed completed; no cap, timeout, error or residual occurred.

| Seed | Evaluated prefixes | Paired lookups | Pattern updates | Evaluated full leaves |
|---|---:|---:|---:|---:|
| M1 | 44,165,079 | 4,995,217,360 | 11,050,652,112 | 186,932 |
| M2 | 60,376,825 | 7,394,363,984 | 16,336,527,152 | 241,198 |
| M3 | 48,113,320 | 5,367,144,528 | 11,876,502,064 | 241,978 |
| M4 | 55,340,949 | 6,807,076,944 | 15,037,393,264 | 241,602 |
| M5 | 38,740,775 | 4,690,801,104 | 10,365,270,064 | 125,912 |
| M6 | 44,280,493 | 5,006,128,464 | 11,074,708,592 | 151,872 |
| N3 | 147,356,699 | 27,979,194,208 | 61,437,244,256 | 372,036 |
| N7 | 176,076,818 | 32,902,895,456 | 72,263,011,040 | 402,442 |
| U | 226,560,360 | 61,723,645,888 | 134,976,275,136 | 734,896 |

Every evaluated full leaf was safe. For every row of the next table, **safe=total**, and **unsafe=pending=0**, for each applicable seed individually. The first column of counts applies to each of M1–M6; the second applies to each of N3,N7; the third to U.

| Final C | F_8(5,C) | F_8(6,C) | F_8(7,C) |
|---:|---:|---:|---:|
| 5 | 25600000000 | 0 | 0 |
| 6 | 630500000000 | 656100000000 | 0 |
| 7 | 4198025998208 | 9026551996416 | 9682651996416 |
| 8 | 11602009264128 | 39004053790592 | 87034659577600 |
| 9 | 16284666749632 | 76740676262656 | 269226082578560 |
| 10 | 13060440951936 | 81586871509312 | 403088162299904 |
| 11 | 6455416795968 | 51792941727744 | 340551580148032 |
| 12 | 2068747053056 | 20936646167360 | 177412818731904 |
| 13 | 444775734224 | 5626952926848 | 60325316655296 |
| 14 | 65572941600 | 1034932208624 | 13906410595840 |
| 15 | 6706476464 | 132637706240 | 2228671564784 |
| 16 | 476622720 | 11949326384 | 252130970080 |
| 17 | 23311176 | 756356832 | 20269251536 |
| 18 | 765072 | 33257112 | 1155442176 |
| 19 | 16008 | 989184 | 46116504 |
| 20 | 192 | 18888 | 1253616 |
| 21 | 1 | 208 | 22008 |
| 22 | 0 | 1 | 224 |
| 23 | 0 | 0 | 1 |

These totals include54,842,962,680,385 extensions for each r=5 seed,286,551,104,244,401 for each r=6 seed, and1,363,729,957,204,481 for U. All exact per-seed depth/safe/equality counts, actual class-domain counts and per-class safe/unsafe/pending vectors are retained in the full output and summary.

Each seed's residual record is exactly `no_residual_terminal`; the aggregate smallest residual is null with completed-domain scope. If any residual had existed, the source would retain the smallest literal thirty-token tuple and separately recompute its original global score and all fifteen local scores. No witness was dropped for having an additional sharp plane.

## 6. Execution history, bounds and evidence

The immediate input manifest and early derivation were saved before source authoring. Root read the whole self-contained source, runner and plan, then expressly registered each exact invocation before execution. The first invocation was the C>=10 `high_pilot`, which stopped all nine seeds at one million nodes apiece and retained all pending counts. Its verdict and immutable evidence remain `INCOMPLETE_PILOT`; the complete run does not rewrite that history.

After reading its full outcomes, root separately registered the unchanged `--mode full` invocation. This full run includes C<=9 and C>=10. No `high` run, source edit, unregistered postprocessing or additional mathematical execution occurred.

The declared complete-run limits were one billion nodes, two trillion paired lookups and eight trillion pattern updates per seed,1500 seconds internally and1560 seconds externally, with a separate120-second compilation bound. The largest observed counters were safely below those caps. There were three workers; the principal allocated payload was below65 MiB, with an explicit128-MiB payload budget and2-GiB requested OS ceiling. All recurrence/count arithmetic was128-bit unsigned with proved bounds; the alternating count formula used arbitrary precision. Exact loss/threshold decisions used64-bit integers. No floating arithmetic decided a mathematical inequality.

The full source elapsed time was41.552998 seconds and the runner's mathematical elapsed time was41.74571733386256 seconds. Compilation and the mathematical subprocess both returned zero. Empty compile/math logs are preserved. The exact verdict is `NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE`.

All evidence paths below are relative to EVIDENCE/PREFIX_EXTENSION:

| Artifact | SHA256 |
|---|---|
| W3_nine_seed_extension_v1.cpp | 5cb3905dec6f8e00df0e4debd82eaf93f4be28600c5859acb063351c23a3d6d8 |
| W3_nine_seed_runner_v1.py | f435876ee66d3e920f9c680c13c00bb45ffa8730b298485593396e9d2b087dbc |
| W3_nine_seed_execution_plan_v1.md | e32fd64471946978804f3cf738e655966d0939f536071c9005daacc351a65531 |
| W3_nine_seed_full_v1/extension | 7c00060b6bb8b09115d01eb93454d41d5527e75d0f3f147be2567bbc58b1eb52 |
| W3_nine_seed_full_v1/output.jsonl | 277f58bca69ce57d02ed61ce4828d31f437df366ff070241e26e1761460ed4f9 |
| W3_nine_seed_full_v1/summary.json | a6f4da1007ab3fdfdf61eec352105a2e79bca923b452b943b9e4e726e03907a7 |
| W3_nine_seed_full_v1/certificate.json | 215a6a454150cbfa24b5f05d1789eea8ac9011161170c7704bdfc3bac4375806 |
| W3_nine_seed_high_pilot_v1/output.jsonl | 096f1124e5b9cd7a43fef55ea416f71bb73c95acfad3bd6c7aea0948c91a27ae |
| W3_nine_seed_high_pilot_v1/summary.json | 07b8b2e1ee06b8929831ada0489a72105e3db1234612c0dcf5221534c54498f3 |
| W3_nine_seed_high_pilot_v1/certificate.json | 47c72a7e6479821bbcdb4667d30337cebd1a8bda51cda50045eed0d665ff6850 |

The source has no project/archive includes and uses only standard headers. The reviewed selected-sharp program supplied design context, not a runtime or theorem dependency. The complete conditional method proof is also saved as `SEARCH_CERTIFICATE_PROOF_W3_v1.md`.

## 7. Additional analytic family certificate

The separately saved `SEARCH_FAMILY_PROOF_W3_v1.md` proves that k common ordered outside pairs,4<=k<=8, with at least one endpoint absent from the seed give

`L(full)>=l+(k-4)(7/4-l)/8`,

where l is the seed loss. Six such pairs give77/128 for M/N and157/256 for U, with all remaining endpoints unrestricted. This retains every original bit. The proof bounds the zero-row seed excess between zero and four and uses the four-versus-four evaluation split over the outside coset.

Version2 extends the family to old pairs. For multiplicity m of the old pair among seed edges and merged-slice loss l', the exact conditional-bit argument gives

`L(full)>=7/16+l/2+m/16+l'/4`.

If m>=1, nonnegativity suffices. If m=0, the merged partition is still separated; the W5 catalogue's universal rank-three upper bound supplies l'>=3/16. That last analytic family branch explicitly depends on W5 at its actual status. The complete computational theorem in Sections1–6 does **not** use this dependency or need any repeated-pair hypothesis.

## 8. Symmetry transport and the separate global branch

A GL(3,2) map on a selected hyperplane extends to GL(4,2) by choosing an outside basis vector. Transposed row transport permutes all sixteen rows. Class renaming permutes original fair-bit assignments.

W5's local XOR-zero reversal masks are precisely a row-evaluation mask plus optionally the all-seven reversal. Extend the row functional globally; if necessary also reverse all fifteen global endpoint pairs. This global operation restricts to the desired local mask. A common global reversal obeys `delta_reversed(e)=delta_original(1-e)`, so it preserves expected loss. No arbitrary rank-four XOR-zero reversal or pointwise equality of complementary losses is assumed. Outside endpoint changes remain covered because the fixed-seed theorem allowed every outside partition.

Therefore Theorem W3.1 transports to each of the nine stated W5 orbits. **Using W5 catalogue completeness at its inherited self-audited status**, every none-sharp global partition having at least one local score above five is covered. The fixed-seed theorem itself neither assumes nor proves that catalogue completeness.

Such a high-local restriction uses at most seven classes. Only sixteen tokens lie outside it, so it can miss at most sixteen global classes; therefore every high-local global partition has C<=23. In particular C>=24 necessarily belongs to the all-low-local branch. This is a proved domain bound, not an implementation shortcut.

The remaining branch is every separated none-sharp partition with all fifteen local scores<=5, including mixed global class counts. The incidence bound there gives only A4<=75/7, exceeding171/16 by3/112. No statement in this deliverable closes that gap. S-0001, equality, and the infinite-game conclusion are not declared proved.

## 9. Audit boundary and next step

The exact nine-seed extension theorem is complete at self-audited status. The source, runner, outputs, count vectors and residual interface permit reconstruction without an archive dependency. Decisive outside checks are the original-score polarity, complete old/fresh births, complement-pair sum, independent count formula, immutable exact-run bindings and full zero-pending/zero-unsafe scope through23. Same-authored repeated calculations and root operational review do not provide independent certification.

Root requested a separate immutable fixed-seed candidate package after this freeze. Its claim will contain only the nine literal seed extension implications, all final class counts, and the stated upper bound. Catalogue transport, the analytic family dependency and the all-low branch will remain outside that candidate's hypotheses. No new mathematical execution or promotion is authorized by that packaging step.
