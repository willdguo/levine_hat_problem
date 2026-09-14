# LOCAL_STRUCTURE W5 — complete separated rank-three catalogue above five

Frozen deliverable v1. All new mathematical claims are **self-audited**. The high-cycle classification is inherited from W4 at its existing **self-audited** status. No independent reconstruction, hostile audit, verifier-backed promotion, or cross-family review has run. This is a matured continuation, not a new independent-wave credit. The exact S-0001 target remains unresolved.

## 1. Complete local result and the newly attained intermediate score

For a separated rank-three partition rho, let C be its number of nonempty classes, k its class-graph component count, and beta=7-C+k its cycle rank. All fourteen tokens and all original class bits are retained.

**Theorem LS-W5-1.** Every separated rank-three partition with A3>5 has one of exactly three scores:

| Exact score | Distinct labelled partitions, after class renaming | Complete families |
|---:|---:|---|
| 81/16 | 3920 | The literal sharp catalogue in S-0001 |
| 161/32 | 16128 | M1–M6 and N3,N7 below |
| 321/64 | 1344 | U below |

There are 21392 such labelled partitions altogether. Frequency labels and endpoint constants are fixed when counting; only class names are canonicalized by first-token appearance.

The entire nonsharp catalogue above five is the following nine disjoint orbits. In every row, pairs are ordered `(c(a,0),c(a,1))` at the actual frequencies a=1,...,7. Do not sort reversed pairs such as 31 or 42.

| Family | Ordered endpoint classes | A3 | C,k,beta | Orbit size |
|---|---|---:|---|---:|
| M1 | (01,01,02,03,04,31,41) | 161/32 | 5,1,3 | 1344 |
| M2 | (01,01,02,03,13,43,23) | 161/32 | 5,1,3 | 2688 |
| M3 | (01,01,02,03,31,41,04) | 161/32 | 5,1,3 | 1344 |
| M4 | (01,01,23,02,12,13,42) | 161/32 | 5,1,3 | 2688 |
| M5 | (01,02,03,04,12,24,34) | 161/32 | 5,1,3 | 2688 |
| M6 | (01,02,12,03,13,24,04) | 161/32 | 5,1,3 | 2688 |
| N3 | (01,02,03,04,14,24,35) | 161/32 | 6,1,2 | 1344 |
| N7 | (01,02,35,04,14,24,03) | 161/32 | 6,1,2 | 1344 |
| U | (01,02,12,03,14,15,06) | 321/64 | 7,1,1 | 1344 |

Each orbit consists of all class renamings, all GL(3,2) frequency transports, and swaps at precisely the universal XOR-zero masks

`0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127`.

Bit a-1 swaps the two endpoints at frequency a. The mask condition is `XOR_(a:q_(a-1)=1) a=0`. Apply one common frequency map and one common swap mask to the full fourteen-token partition. These operations are not performed independently on its overlaps.

The new U orbit is also represented by the canonical base `(01,02,03,04,14,54,64)`, the lexicographically least tuple in orbit 14 of the saved full output. The displayed U base belongs to that exact same saved orbit. Its triangle uses frequencies 1,2,3; four leaf edges join two leaves to class 0 and two to class 1. Its graph degrees are `(4,4,2,1,1,1,1)`.

**The threshold distinction is material:** `5 < 321/64 < 161/32 < 81/16`. The intermediate interval left by W3/W4 is nonempty. At beta=1 its complete >5 family is U and its actual score is 321/64. At beta=2 the interval `5<A3<161/32` is empty; its >5 families are N3,N7 and the six-class sharp family. At beta=0 every graph is excluded below five. At beta>=3 W4's six nonsharp families and its sharp records are the complete inherited classification. In particular, every separated nonsharp partition with C>=8 has A3<=5.

This theorem completes the local >5 classification. It does not classify the scores at or below five, prove any global restriction profile compatible, or prove the S-0001 bound.

## 2. Exact low-cycle finite coverage, including C=14

The new W5 classifier covers every loopless seven-edge graph with beta<=2, without a preliminary small-class assumption. Each vertex is a nonempty token class; there are at most fourteen. Disconnected graphs, parallel edges, singleton classes and high-degree classes remain admitted.

Frequencies are processed in fixed order. At each edge the recursion chooses two distinct existing vertices, one existing vertex and the next new vertex, or the next two new vertices. Relabel any graph's vertices by first incident frequency to place it in this recursion. Its sole naming ambiguity consists of the two vertices first appearing together at an edge. Their pairs are disjoint; W5 allows all seven pairs and all 128 possible independent exchanges. Comparing full edge vectors and retaining their lexicographic minimum removes exactly class-renaming duplicates. No degree hash or frequency quotient decides equality.

Before execution, the raw leaf counts were derived from

`g(m+1,C)=binom(C,2)g(m,C)+(C-1)g(m,C-1)+g(m,C-2)`, `g(0,0)=1`.

At depth six, the counts for C=2,...,12 are `1,242,4423,19248,32482,26196,11373,2800,395,30,1`. At depth seven, the counts for C=2,...,14 are

`1,728,27265,210414,587893,764256,534298,217980,54348,8400,791,42,1`.

Their total is **2406417**. The program and runner separately assert the exact final array and total. No beta reduction occurs before leaf counting. Exactly 2100942 raw leaves have beta<=2. Their complete canonical inventory is:

| C | beta=0 | beta=1 | beta=2 |
|---:|---:|---:|---:|
| 2–5 | 0 | 0 | 0 |
| 6 | 0 | 0 | 147000 |
| 7 | 0 | 118716 | 67242 |
| 8 | 32768 | 71708 | 14385 |
| 9 | 24843 | 20132 | 1820 |
| 10 | 8701 | 3360 | 140 |
| 11 | 1820 | 350 | 0 |
| 12 | 245 | 21 | 0 |
| 13 | 21 | 0 | 0 |
| 14 | 1 | 0 | 0 |
| Total | 68399 | 214287 | 230587 |

The component count is k=C+beta-7 in every nonzero entry. There are 513273 canonical low-cycle graphs in total.

Every vertex-indexed disjoint-set, permutation and score-weight array has fourteen entries. The class-subset score array has 16384=2^14 rows and eight score columns. Count arrays have fifteen entries, indexed by C including fourteen. Arrays with seven or 128 entries represent frequency domains, and arrays with eight entries represent row domains; none substitutes for a fourteen-class domain. Integer score numerators are at most 7*2^14=114688 and fit in signed 32 bits. The C=14 disjoint-edge case is actually visited and counted.

## 3. Safe filtering and full original scoring

For a class selection S, write f_S for its score on the eight rows and R(S) for its range. Since all complementary frequency pairs are present, `f_(S complement)=7-f_S`. Consequently

`A3 = 7/2 + (1/2) E_S R(S)`.

Internal selected edges contribute a row-constant integer. For a crossing-frequency set A, define r0(A) as its largest range over all choices of endpoint constants. W5 computes r0 directly for each of all 128 frequency subsets, every assignment of its constants, and all eight rows. No imported numerical gap or W3 specialized graph exclusion is used.

The class-to-cut map has kernel precisely the k component indicators: a class assignment has no crossing edge exactly when it is constant on each component. Uniform original class bits therefore give a uniform cut space of dimension d=C-k. Fixing one root bit per component enumerates each cut once. In W5, d is five, six or seven, and the exact safe upper bound is

`A3 <= 7/2 + sum_(A in cut space) r0(A)/(2*2^d)`.

A graph is discarded only if this bound is at most five. Component gauges and endpoint constants are forgotten solely in this upper-bound direction. No envelope, including 321/64, is declared the actual score merely because it is an upper bound.

The filter retains exactly 19432 graphs. The passing (C,k) counts are `(6,1):5544`, `(7,1):7203`, `(7,2):1302`, `(8,2):4165`, `(8,3):70`, `(9,3):1015`, `(10,4):126`, `(11,5):7`. No forest passes. The earlier paper forest bound 1271/256<5 retains its W3 self-audited status; W5's safe filter excludes every forest without relying on that specialized claim.

For every passing graph, the orientation group is generated by row-translation masks and each component's full edge mask. The symmetry proof in Section 4 justifies taking the least mask in every coset; there are at most eight cosets. The original score of every representative is then computed over **all 2^C original class assignments and all eight rows**, with no component root fixed. Per-class row weights and integer subset sums evaluate the literal S-0001 maximum. The zero row and zero assignment are included. Every numerator strictly above `5*2^C` is emitted.

The completed calculation evaluated 127547 orientation representatives and produced:

| C | k | beta | Exact score | Emitted records |
|---:|---:|---:|---:|---:|
| 6 | 1 | 2 | 81/16 | 84 |
| 6 | 1 | 2 | 161/32 | 168 |
| 7 | 1 | 1 | 321/64 | 84 |

Every one of the 336 records was checked again by a separate naive routine looping over all fourteen tokens, every class assignment and every row. All numerators agree. Each record stores the numerator, denominator, orientation mask, full group basis, unordered graph edges, full fourteen-token tuple and all seven actual labelled rank-two overlaps. This recheck is corroboration within the same authored source, not independent certification.

Completeness follows directly: every separated low-cycle partition reaches a canonical graph; it is either safely bounded by five or has the same score as an explicitly scored orientation representative. Every score above five is emitted. Expanding each record's complete orientation group and canonicalizing class names recovers every original fixed-frequency partition in this scope.

## 4. Orientation and frequency actions retain the exact score

On an edge with ordered classes u,v and b=0 affine value L, endpoint reversal changes its contribution to `e_v L+e_u(1-L)`. Complementing both endpoint class bits in the original contribution gives `(1-e_u)L+(1-e_v)(1-L)`. Their difference is `e_u+e_v-1`, independent of the row and of expectation zero. Summing over a whole component and complementing all its class bits is a bijection of the fair assignment cube. Hence reversing that entire component preserves the expected maximum. This argument retains every component gauge.

Swapping endpoints at the mask `(a dot t)` translates every row x to x+t, preserving its maximum. These evaluation masks form a three-dimensional even-weight code E. The all-seven mask J is odd and is the sum of the component masks. The map F:F2^7->F2^3 that XORs the selected frequencies is onto. All nonzero evaluation masks are balanced four-sets, and J is also XOR-zero. Therefore `E+span(J)=ker(F)`, since both sides have dimension four. These are exactly the sixteen masks displayed in Section 1.

A GL frequency map a->Ma replaces the row evaluation at x by the old evaluation at M^T x, a bijection of all eight rows. Class renaming permutes the original fair-bit assignments. These statements justify every action in the output catalogue. They do not justify arbitrary frequency permutations, arbitrary endpoint swaps, or XOR-zero swaps in rank four.

## 5. Paper attainment and orientation proof for U

Use the displayed base `U=(01,02,12,03,14,15,06)` and assign its seven classes the potentials `(0,1,2,4,4,7,7)` in F2^3. Every edge frequency is the XOR of its endpoint potentials. Its cut space is the six-dimensional space of frequency subsets having even intersection with the triangle {1,2,3}.

The XOR-zero code ker(F) has dimension four. The triangle's vector lies in ker(F) but has odd self-intersection, so the triangle cut equation is nonzero on ker(F). The balanced cuts therefore have dimension three. They contain the evaluation code E and hence equal E. All seven nonempty balanced cuts are the seven balanced four-sets.

Write the potential selections as `(0,x,y,z,z,w,w)`, with w=x+y+z. For an ordered crossing edge with selected class bits s_u,s_v, its selected b=1 parity contribution is `s_v(s_u+s_v)`. Summing for U gives

`x+y+(xy+y)+z+(xz+z)+(xw+w)+w = x+xy+xz+xw = 0`.

Thus every balanced four-cut has even selected-endpoint parity. All-class complementation leaves that parity unchanged because its size is even, so both gauges are covered.

Every five-set has exactly one balanced four-subset: its XOR g is the XOR of the two omitted frequencies, lies in the five-set, and is the unique frequency whose removal leaves XOR zero. For a five-cut of U, that balanced four-set is also a cut by the preceding paragraph. Their difference is the single edge g, so it is a one-edge cut, here necessarily a leaf edge. Toggling that leaf class changes no retained endpoint selections. The relevant four-subset parity of every five-cut is therefore also even.

The allowed W3 exact range table says that the only orientation penalties are two units for an odd balanced four-cut and one unit for a five-cut with odd retained-four parity. Both penalties vanish here. This range-table identity is an explicit inherited self-audited dependency of this paper calculation; the W5 original-score computation independently corroborates the resulting numerator.

U's cut-size inventory at sizes zero through seven is `(1,4,9,16,19,12,3,0)`, obtained by choosing zero or two triangle edges and any leaf subset. All sixteen triple cuts are independent: the triangle itself has odd intersection, and every other frequency line meets it in one point and also has odd intersection. The nineteen four-cuts contain seven balanced and twelve unbalanced four-sets. Thus

`sum r0 = 4+18+48+(7*4+12*3)+48+12 = 194`,

and the actual score is `A3(U)=7/2+194/128=321/64`.

For the same unordered graph, a swap mask q adds `F(q) dot (x,y,z)` to the balanced-cut parity. If F(q) is nonzero, four balanced four-cuts become odd. Their penalty alone gives

`A3 <= 7/2+(194-8)/128 = 317/64 < 5`.

Conversely F(q)=0 preserves the score by Section 4. Hence the above-five orientations of this actual graph are precisely the sixteen XOR-zero masks. The finite graph classification is still needed to exclude other graphs; this argument supplies an analytic score and exact orientation condition for the new surviving family.

Its seven overlaps, with the same class names shared across rows, are:

| Actual frequency line | Ordered endpoint triples for U |
|---|---|
| 1,2,3 | (01,02,12) |
| 1,4,5 | (01,03,14) |
| 1,6,7 | (01,15,06) |
| 2,4,6 | (02,03,15) |
| 2,5,7 | (02,14,06) |
| 3,4,7 | (12,03,06) |
| 3,5,6 | (12,14,15) |

## 6. Exact orbit decomposition and literal sharp-catalogue comparison

A separately registered postprocess reads the digest-pinned 336-record W5 output and the permitted 1001-record W4 output. The latter is precisely the inherited beta>=3 computation, which covers every high-cycle graph; W4 proved C<=8 in that scope from C-k<=4 and k<=C/2. It is not rerun or promoted here.

Every graph-specific orientation group is expanded in full, including the component reversal masks for disconnected W4 graphs. The source explicitly checks that every W5 record is connected and its group equals the sixteen universal masks. The expanded low- and high-cycle sets contain 5376 and 16016 full tuples respectively and are disjoint.

The source generates all 168 invertible linear maps by choosing independent ordered basis images and verifies all maps are distinct permutations. For the least remaining full tuple at each score, it constructs all 2688 GL/universal-mask transforms, canonicalizes classes, checks that the complete orbit lies in the same exact-score universe, and removes it. Removed orbits are disjoint. Full tuple equality decides identity; a hash table is only an index. Each resulting base receives a new literal original-score calculation. Every one of the 1337 source record IDs is assigned exactly once, and every full orbit member is saved.

The result has fourteen disjoint orbits: five sharp orbits, eight nonsharp orbits at 161/32 and one at 321/64. The eight older nonsharp base tuples are explicitly tested for full-orbit membership, preserving N3 and N7 separately. U's exact fourteen-token tuple is explicitly present in the sole 321/64 orbit. Thus all nine readable nonsharp families in Section 1 are identified by their full labelled partitions, not graph degree data.

The literal T0–T4 templates and their exact parity constraints from S-0001 are generated separately, followed by all GL transports and class canonicalizations. Their template-set sizes are respectively `1344,672,112,448,1344`, totaling 3920. These five sets are disjoint, and their entire tuple union is asserted equal to the combined output's score-81/16 set. This is an exact catalogue comparison, not merely an inference from the numerical score.

For clarity, these sharp template endpoint lists are the unchanged ones in S-0001:

`T0=(01,01,23,02,12,13,03)`;
`T1=(01,01,02,03,13,13,03)`;
`T2=(01,01,23,04,14,14,04)`;
`T3=(01,02,03,04,14,24,34)`;
`T4=(01,02,03,04,14,24,45)`.

Their q masks obey `par(q&75)=par(q&51)=0` for T0,T1,T2; `par(q&75)=par(q&45)=par(q&30)=0` for T3; and `par(q&75)=1`, `par(q&45)=par(q&30)=0` for T4. In particular, the displayed unswapped T4 is not silently substituted for its required sharp orientation.

## 7. Registered executions and immutable evidence

Root read each complete source, runner and plan and confirmed registration before either named W5 runner was executed. Root's operational review is not independent mathematical certification. No W5 attempt failed, no existing run artifact was overwritten, and no unregistered mathematical postprocessing or inline-stdin execution occurred.

The classifier's pre-execution plan specified the actual 2406417 raw leaf count, a practical 5–180 second estimate, a 120-second compilation timeout and a 600-second mathematical timeout. It completed in 1.8244478339329362 seconds of mathematical execution, 2.8355090408585966 seconds total.

The orbit plan bounded 1337 source records, 171136 candidate tuples and 3593856 universal-orbit transforms, with a 1–20 second estimate and 120-second hard timeout. It completed in 0.4597670000512153 seconds. Runtime estimates were operational limits, not mathematical evidence.

All files below are relative to EVIDENCE/LOCAL_STRUCTURE:

| Artifact | SHA256 |
|---|---|
| W5_low_cycle_classifier_v1.cpp | 307e17d7570dfa6f1953b2d6bcc6109ed8e23ba0a3a65f4ef50bd894d144f48a |
| W5_low_cycle_runner_v1.py | 52960e294d18f38c8ea83f6c67776a95be5a36a3210f198db61317ea14ae49b1 |
| W5_low_cycle_execution_plan_v1.md | b868826689963b4feb06fd89f96be0252e8a5310219dead6168bd0b2a99a7c76 |
| W5_low_cycle_summary_v1.json | ae0edbf88b1bc733b409ad853e238550951acb0a8f0bd315eba62de314d63de2 |
| W5_low_cycle_witnesses_v1.jsonl | c750d0b006da0c6dcb2290337d2875f6b7d1b96e2f43708cae0d0d6c33947e42 |
| W5_complete_local_orbits_v1.py | 76ed7efd7f32544739af96eda506cb9f4e7a2ec79ba6472bb9c4776496869882 |
| W5_complete_local_orbits_runner_v1.py | 320dc915710742b27c02d530d4a4e426d28726b924e505f551c69a86d742ad40 |
| W5_complete_local_orbits_plan_v1.md | 79def5b39d46042f8d309b8ce4c0a7f454353dcf68eb47db5ba6c8246cdeb318 |
| W5_complete_local_orbit_summary_v1.json | 7f46139a1c9900dab38d5eed0242393530fdaaf715f4c0d46966bde194610478 |
| W5_complete_local_orbit_members_v1.jsonl | 58afa559539bd12474763ed55289f9ae37c42b7daf0fbba6dde0b25e63a84fde |

The certificates are W5_low_cycle_certificate_v1.json and W5_complete_local_orbits_certificate_v1.json. They bind exact source, runner, plan, output and log digests, commands, timeouts, statuses and timings; the classifier certificate also binds its executable. The corresponding logs are W5_low_cycle_run_v1.log and W5_complete_local_orbits_run_v1.log. Complete source and runner files remain available for reconstruction. The inherited W4 witness digest is ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94; its full coverage evidence and status remain in SEARCH_DELIVERABLE_W4_v2.md.

## 8. Exact remaining global obligation and next test

Local completeness does not establish the needed global inequality. The immediate compatibility test can now use **all 17472 nonsharp above-five local partitions**, including the 1344 newly retained U partitions, on each of the fifteen rank-three hyperplanes. Impose agreement of the actual equivalence relations on every shared six-token rank-two overlap. A test allowing only the eight 161/32 families would omit the genuine intermediate family and would have a narrower scope.

Compatible local equivalence relations glue to a unique global partition: any pair of token frequencies lies in a hyperplane, and overlap agreement makes its relation well-defined; any three frequencies lie in a hyperplane, so transitivity holds there. The induced restrictions are then the prescribed ones. This establishes only the gluing fact. Equal local classes must use one shared original global bit.

A satisfying profile needs an exact A4 calculation on that one glued partition, with all separation and all fifteen nonsharp hypotheses checked. An unsatisfiability certificate would exclude the profile in which every restriction scores above five; it would not exclude mixed profiles containing lower-scoring restrictions. The remaining target still needs a global compatibility or shared-bit maximum argument that controls those cases.

Numerically, the new U score has deficit `161/32-321/64=1/64`, while a restriction at five has deficit 1/32. Even the hypothetical all-five profile yields only the incidence bound `75/7>171/16`. Hence there is no valid implication from this local catalogue alone to the S-0001 upper bound. No global compatibility search or global A4 computation ran in W5.

## 9. Inputs, dependency status and referee priorities

The first read was the W5 brief, followed only by its exact allowlist and personal W5 files. The final actual-input record is INPUT_MANIFEST_W5_v2.md; the immediate v1 manifest and working drafts are preserved. The initial combined mathematical read was truncated and the relevant W3/W4 files were subsequently read in full. No other route, root mathematical record, candidate, audit, source archive, public exact-problem search, conversation or subagent was accessed. Root messages supplied only operational registration and freezing instructions.

The new low-cycle finite completeness theorem uses S-0001 and the coverage, filter and symmetry proofs given here; it does not rely on W3's specialized triangle/diamond/theta exclusions. W3 supplies the prior names N3,N7 and the explicitly identified range-table dependency for the supplementary paper U proof. W4 supplies the high-cycle completeness branch at its unchanged self-audited status. The new postprocess checks exact union, orbits, scores and sharp-catalogue equality, but does not independently reconstruct W4's original exhaustive graph computation.

The most important outside-referee checks are the fixed-frequency recursion's complete birth-pair quotient through fourteen classes; the uniform-cut upper-bound direction and component reversal proof; independent original-score reconstruction of all low-cycle survivors; exact orbit and sharp-catalogue comparison; and the new U parity argument. Cross-family review has not run. All claims remain self-audited, and neither S-0001 resolution nor promotion is asserted.
