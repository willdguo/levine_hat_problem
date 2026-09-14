# Candidate proof — NINE-SEED-EXTENSION-001 v1

Status: **candidate**, pending verification cadence. This is a self-contained proof for the nine literal fixed-seed implications in `CLAIM_CONTRACT_v1.md`, supported by the complete exact run identified below. No catalogue theorem, selected-sharp result, all-low-local assertion, or promoted mathematical dependency is used. The source has no archive/project includes.

## 1. Exact score normalization

For a separated frequency a, let u and v be the classes of its tokens (a,0) and(a,1). Put `chi_a(x)=(-1)^(a dot x)` and `I_a(e)=1[e_u!=e_v]`. Its original two-token score is

`(e_u+e_v)/2+(e_v-e_u)chi_a(x)/2`.

When active, the second term is maximized exactly by the equation `a dot x=e_u`. For any completed set S of frequencies, define

`delta_S(e)=min_(x in F_2^4) sum_(a in S) I_a(e) 1[a dot x!=e_(c(a,0))]`.

All sixteen rows, including zero, occur. At a fixed assignment, the maximal signed sum equals the number of active pairs minus twice delta_S. Since the two classes at each pair are distinct, their bits are independent and the activity probability for that pair is1/2. This does not require independence between different pairs. Averaging gives

`A_S=3|S|/4-E delta_S`.

In particular, for the full fifteen-frequency partition,

`A4=45/4-E delta_full`.

It therefore suffices to prove `E delta_full>=9/16` on each contracted extension domain.

## 2. Prefix monotonicity on the actual shared bits

A prefix assigns complete complementary pairs and fixes the equivalence relation of their tokens. Every already born class keeps one original fair bit. In a legal descendant, those classes neither split nor merge; only genuinely new classes adjoin independent coordinates.

At each enlarged bit assignment and every fixed row, the descendant's mismatch count is the prefix count plus nonnegative penalties. Taking the minimum over the same sixteen rows preserves the inequality. Averaging the extra coordinates leaves the prefix expectation unchanged. Consequently every descendant Q of a prefix P has

`E delta_Q>=E delta_P`.

If P has u classes and exact numerator `D(P)=sum_(e in {0,1}^u) delta_P(e)`, the integer test

`16D(P)>=9*2^u`                                      (1)

certifies all descendants of P, with equality included. Disconnected components, parallel edges and singleton classes are retained; one row must serve the complete prefix, and no componentwise additivity is assumed.

## 3. Exact full-bit evaluation

Every original assignment belongs to exactly one pair {e,1-e} with representative e_0=0. This merely reorders the full sum: it does not identify the two losses. For an assigned frequency, use ternary digit0 if inactive,1 if active with demand e_tail=0, and2 if active with demand e_tail=1. Unassigned frequencies use digit0. The resulting code is an integer in[0,3^15).

The source constructs a table for every one of the3^15 words. If A is its active mask and R its demand-one mask, the mismatch count at each literal row x is

`c_x=popcount(A & (row_ones[x] XOR R))`,

where row_ones[x] records parity(a&x) at each of the fifteen frequency positions. The source loops over every x=0,...,15. If k=|A|, the globally complemented assignment has cost k-c_x at the same row. Therefore the table value

`min_x c_x+k-max_x c_x`

is exactly `delta_P(e)+delta_P(1-e)`. Summing it over all2^(u-1) representatives gives D(P) on the entire original2^u cube.

The table has14,348,907 entries and its construction evaluates229,582,512 row cases. Its measured value sum is59,704,376. These are complete domains and an ancillary checksum, not substitutes for the preceding literal table law.

In the representative encoding, class0 has bit0 and class c>0 has bit `(state>>(c-1))&1`. When a class is born, copy the old pattern array into the second half indexed by its new independent bit. The old prefix does not depend on that bit, so this doubling is exact. Two births require two doublings. Adding a pair adds its nonnegative ternary digit at a previously unused frequency position; undoing it subtracts that same digit. Induction down the recursion proves that every current pattern is its exact prefix code. All original class identities and their repeated token uses remain intact.

The maximum contracted global class count is23; the source allocates2^22 representative patterns, corresponding to all2^23 original assignments, class-indexed arrays of size23, and count arrays indexed0,...,23. It does not import a twenty-two-class bound. All sixteen rows are used regardless of the prefix rank.

## 4. Complete extension universe

Fix one literal seed and rename its classes by first token appearance, yielding labels0,...,r-1. The fourteen seed-token equivalences and inequivalences are permanent. There are sixteen outside tokens, at frequencies8,...,15. The only further constraint is that each complementary pair has distinct endpoint classes. Thus the exact extension conflict graph is a clique K_r on the permanent seed classes and eight disjoint two-token edges, with no other conflicts.

Process outside frequencies in increasing order, endpoint0 before endpoint1. With u existing classes, the first endpoint may use any old class or the next new label u. If it is old, the second endpoint may use any other old class or label u. If the first is fresh u, the second may use any old class or another fresh label u+1. These are exactly:

- u(u-1) ordered distinct old-old choices;
- 2u choices with one new class;
- one choice with two new classes.

New classes remain available to all later tokens. Existing classes never merge.

For existence, take any final extension and name every class absent from the seed when its first token is encountered. Its equivalence relation forces one legal choice at every step. For uniqueness, two paths representing the same partition have identical prior states at their first purported divergence; that partition forces the same old or fresh name for the next token, a contradiction. Conversely every complete legal path is one all-separated extension. This proves bijective coverage without any symmetry quotient or class-graph simplification.

## 5. Exact descendant count and charging proof

Let F_m(u,C) count the extensions through m remaining ordered pairs to exactly C final classes. The child list gives

`F_0(u,C)=1[u=C]`,

`F_m(u,C)=u(u-1)F_(m-1)(u,C)+2uF_(m-1)(u+1,C)+F_(m-1)(u+2,C)`.    (2)

An independent expression is available. The number of labelled q-colorings of K_r disjoint8K_2 is `(q)_r[q(q-1)]^8`, since the seed vertices have distinct colors and the two endpoints of every outside edge have different colors. Inclusion-exclusion on omitted colors, followed by division by C! for color-name permutations, gives

`F_8(r,C)=(1/C!) sum_(q=0,...,C) (-1)^(C-q) binom(C,q)(q)_r[q(q-1)]^8`.  (3)

The source recursively evaluates every unsafe prefix. If test(1) succeeds at depth j, it stops that branch and charges the exact vector F_(8-j)(u,C). If the node is full and unsafe, it charges one unsafe leaf and retains its literal relation. Otherwise it visits every legal child from Section4.

Safe prefixes form an antichain, and every completed path either first meets one of them or ends at an unsafe full leaf. Unique canonical paths imply the charged descendant sets are disjoint. Thus complete traversal accounts for exactly all F_8(r,C) objects, separately for each seed and every C. An interrupted traversal cannot claim completion: its uncharged count remains pending.

The runner evaluates(3) using arbitrary-precision integers, computes a forward version of(2) separately, and checks that both equal every source total. It requires safe+unsafe+pending=total for every seed and C. A complete seed status additionally requires pending=0. The accepted full certificate requires all nine completed statuses and unsafe=0 for every class. The runner reads the final end record to exact EOF and checks that no source error/fatal record occurred.

## 6. Complete exact run

The named full invocation was registered by root after complete source/runner/plan review and before execution. It used the unchanged self-contained source and runner, with command

`python3 EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_runner_v1.py --mode full`.

The source's full mode sets no minimum-class restriction. It retains all C from r throughr+16 and never prunes based on another sharp plane. A prior separate pilot is not a proof premise or part of the completed traversal.

All nine source statuses were complete. Every pending count and every unsafe count was zero. The final source end record gives completed_seeds=9 and errors=0; the runner verdict is exactly `NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE`.

| Seed | Visited exact-loss prefixes | Complete leaves visited | Maximum prefix classes actually evaluated |
|---|---:|---:|---:|
| M1 | 44165079 | 186932 | 14 |
| M2 | 60376825 | 241198 | 14 |
| M3 | 48113320 | 241978 | 14 |
| M4 | 55340949 | 241602 | 14 |
| M5 | 38740775 | 125912 | 14 |
| M6 | 44280493 | 151872 | 14 |
| N3 | 147356699 | 372036 | 15 |
| N7 | 176076818 | 402442 | 15 |
| U | 226560360 | 734896 | 15 |

Larger final class counts are covered by the exact descendant charges and bit-lift proof. The evaluated-prefix maxima do not restrict final classes. Every seed emits the exact residual marker `no_residual_terminal`.

The per-seed count vectors below were checked against both(2) and(3). Each row has safe=total and unsafe=pending=0 for each applicable seed individually. The r=5 vector applies independently to each of the six M seeds; r=6 applies independently to N3 andN7; r=7 applies to U.

| C | r=5 | r=6 | r=7 |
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

The source also evaluates the original fourteen-token seed score directly over every original class assignment and all sixteen rows, separately from its complement-pair table. Its exact score/loss numerator pairs are(161,7) over32 for the M seeds,(322,14) over64 for N3,N7, and(642,30) over128 for U. These are corroborative source checks, not external local-score assumptions. The original ordered tuples and their actual class renamings are emitted with those checks.

Sections1–5 prove that each safe charge certifies the required original-score inequality on its entire descendant set. The completed, independently count-reconciled zero-unsafe traversal covers every contracted partition. Therefore all nine inequalities in the claim contract follow. ∎

## 7. Arithmetic, execution bounds and immutable evidence

Every actual parent has at most21 classes and at most463 children. The nine raw trees have fewer than10*463^8<2^76 nodes. Even the auxiliary recurrence states truncated to class indices at most23 have branching sum at most506, so each eight-level recurrence count is below2^72. Source descendant counts and sums fit unsigned128-bit integers. The alternating expression(3) uses unbounded integers, so no cancellation overflow is assumed away.

Ternary codes are below3^15<2^24. Original bit masks have at most23 coordinates, row costs and paired table entries are at most15, and original score/loss sums are bounded by15*2^23. Threshold products use64-bit integers. No floating-point operation determines an inequality or count.

Three workers share the table and own one2^22-entry uint32 pattern array each. Principal payload is below65 MiB; class domains are23 and count domains24. The registered full caps were one billion nodes, two trillion lookups and eight trillion pattern updates per seed,1500 seconds internally and1560 seconds externally. Source and runner checked those limits without hitting them. Compilation was limited separately to120 seconds. Source stdin was closed. A failure or cap cannot produce the completed accepted verdict.

The full source elapsed time was41.552998 seconds; the runner measured41.74571733386256 seconds for the mathematical subprocess. Compilation and execution returned zero. These times are operational metadata, not mathematical proof steps.

All following files are real existing immutable artifacts relative to the repository root:

| Artifact | SHA256 |
|---|---|
| EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_extension_v1.cpp | 5cb3905dec6f8e00df0e4debd82eaf93f4be28600c5859acb063351c23a3d6d8 |
| EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_runner_v1.py | f435876ee66d3e920f9c680c13c00bb45ffa8730b298485593396e9d2b087dbc |
| EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_execution_plan_v1.md | e32fd64471946978804f3cf738e655966d0939f536071c9005daacc351a65531 |
| EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/extension | 7c00060b6bb8b09115d01eb93454d41d5527e75d0f3f147be2567bbc58b1eb52 |
| EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/output.jsonl | 277f58bca69ce57d02ed61ce4828d31f437df366ff070241e26e1761460ed4f9 |
| EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/summary.json | a6f4da1007ab3fdfdf61eec352105a2e79bca923b452b943b9e4e726e03907a7 |
| EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/certificate.json | 215a6a454150cbfa24b5f05d1789eea8ac9011161170c7704bdfc3bac4375806 |

The compile and mathematical logs are preserved in the same full-run directory and are empty, each with SHA256e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855. The certificate binds exact commands, inputs, outputs, binary, closed stdin, return codes, bounds and times. Complete per-seed depth/class/threshold telemetry remains in the output and summary; implementation-work counters are not contracted mathematical outputs.

No candidate proof step needs another theorem's promotion. The arithmetic cross-checks and operational source review are not independent verification. The package remains candidate until its own full cadence is completed.
