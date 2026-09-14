# LOCAL_STRUCTURE W5 working proof

Status: candidate working document. The fixed target remains unresolved.

We will extend the existing fixed-frequency seven-edge graph recursion through all class counts C<=14, retaining only beta<=2 for the new local classification. Every class is a nonempty vertex, loops are forbidden by separation, and disconnected and parallel-edge graphs remain in scope. The complete raw recursion leaf counts will be calculated before the classifier executes and asserted by its output.

The safe bound is the average orientation-free crossing-set range over the full cut space. The exact score is always the original fourteen-token, eight-row sum over all 2^C class assignments. Component gauges may be omitted only in the upper-bound filter or via proved score-preserving orientation actions; exact scoring retains every original class bit.

W3 excludes forests below five at its self-audited status. W4's explicit range filter can independently exclude these without treating its envelope as an exact score. W3 leaves a real threshold gap above five and below 161/32, including dependent triangles with envelope 321/64. The goal is to classify this actual interval, not infer its emptiness from an envelope.

The intended result is a precise local catalog with exact rational scores, labelled full token tuples, and recoverable frequency/orientation orbits. Such a catalog alone does not resolve global overlap compatibility or the shared-bit maximum-of-sum problem.

The complete proposed classifier and exact proof obligations are now in EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_execution_plan_v1.md. The raw counts were derived before execution and total 2,406,417. All fourteen-class domains were explicitly expanded. The first-incidence ambiguity can have seven two-vertex birth pairs in this full scope, so 128 exchanges are admitted; W4's four-pair bound must not be imported. No early cycle-rank prune affects the raw leaf assertion.

The score numerator implementation has eight row columns and fourteen class-weight rows; its subset array has 16384 rows. Exact scoring retains every class assignment. The separate direct witness check loops over all fourteen tokens and all eight rows for every class assignment. Only the orientation-free range filter drops component root bits, justified by uniformity of cut space and the upper-bound direction.

The proposed orientation reduction uses graph-specific component reversal as well as row translation. Later full-tuple orbit output must expand the entire recorded graph-specific group before using the universal sixteen XOR-zero masks together with GL(3,2). Using only sixteen masks to expand disconnected output records could omit valid tuples. This check remains explicit until the actual component counts of emitted records are known.

## Explicit symmetry proof retained for final reconstruction

For one separated edge joining classes u,v with affine value L for its b=0 endpoint, the original contribution is e_u L+e_v(1-L). Endpoint reversal gives e_v L+e_u(1-L). Complementing both class bits in the original contribution gives (1-e_u)L+(1-e_v)(1-L). Their difference is e_u+e_v-1, independent of the row and with expectation zero. Reversing an entire graph component therefore preserves expected maximum after the bijection that complements its class bits. All class bits remain part of one original assignment cube.

For any row-translation vector t, reversing endpoints at the mask (a dot t) changes every row x to x+t, preserving its maximum for each assignment. The seven nonzero frequency vectors XOR to zero, and every nonzero evaluation mask is an affine four-set of XOR zero. The evaluation masks form a three-dimensional even-weight code E. The all-seven mask J has odd weight and is the sum of the component-edge masks; E+span(J) has dimension four. The frequency-XOR map F:F2^7->F2^3 is onto and has kernel dimension four, containing E and J. Hence E+span(J)=ker(F), precisely the sixteen universal score-preserving orientation masks.

For GL transport a->Ma, the new affine evaluation at x equals the old one at M^T x, so all eight rows are permuted. Canonical class renaming permutes fair-bit assignments. These are the complete actions intended in the readable orbit catalog; arbitrary endpoint swaps or arbitrary frequency permutations are not used.

## Exact completeness logic

Every separated partition determines one loopless frequency-labelled graph, and a seven-bit orientation after sorting its endpoints. A class renaming takes its unordered graph to the first-incidence recursion, followed by one of the explicitly compared birth-pair exchanges. If beta<=2, that graph is in the new retained scope. If the range filter excludes it, its actual score is at most five by the complement/range identity and uniform cuts. Otherwise some enumerated coset representative has the same expected score by the symmetry proof. If the score exceeds five its full token record is emitted. Expanding the recorded orientation group and canonicalizing class names recovers every original fixed-frequency partition above five in that scope. Thus exact orbit decomposition of this expanded universe is sufficient for a complete local theorem; the emission threshold must remain strict >5.

For graph d=C-k=7 (forests), every seven-bit edge cut occurs. Therefore the independently calculated r0 table directly certifies the forest filter; no statement that an envelope is attained is needed. For beta=1,2 all endpoint and component effects are restored by the original-score evaluation after filtering. A completed output with no values in 5<A3<161/32 would prove emptiness at the computational self-audited status, whereas the older envelope 321/64 alone would not.

## Registered classifier result

The registered classifier completed in 1.8244478339329362 seconds of mathematical execution, 2.8355090408585966 seconds total. All 2,406,417 raw leaf counts matched. It evaluated 127,547 orientation representatives after the safe filter. Exactly 336 records were emitted and all 336 separate original-token numerator checks passed.

The intermediate interval is NOT empty: 84 records have exact score 321/64, all with C=7,k=1,beta=1. There are also 168 records at 161/32 and 84 at 81/16, all with C=6,k=1,beta=2. No other score above five occurs in the completed low-cycle output. In particular the beta-two intermediate interval is empty, whereas the beta-one envelope is attained.

The witness digest is c750d0b006da0c6dcb2290337d2875f6b7d1b96e2f43708cae0d0d6c33947e42. The output summary digest is ae0edbf88b1bc733b409ad853e238550951acb0a8f0bd315eba62de314d63de2. The full certificate binds every named source/runner/output/log. These results remain self-audited and await exact orbit decomposition before any readable family completeness claim is frozen.

## Paper score check of a new intermediate witness

One literal emitted witness is

`U=(01,02,12,03,14,15,06)`.

Its only cycle has actual frequencies 1,2,3. Its four other edges are leaves, two attached at class 0 and two at class 1. Assign the seven classes the potentials `(0,1,2,4,4,7,7)` in F2^3. Every edge frequency is the XOR of its endpoints. Thus evaluation class selections have edge-cut vectors E, the three-dimensional row-evaluation code.

The graph cut space is defined by even parity on frequencies {1,2,3}, and has dimension six. The frequency-XOR-zero code ker(F) has dimension four. The line vector {1,2,3} lies in ker(F) but has odd self-intersection, so the triangle cut equation is nonzero on ker(F). Hence the balanced cuts have dimension three and equal E. Every nonempty balanced cut is therefore a balanced four-set.

Write the potentials' selected class bits as `(0,x,y,z,z,w,w)` with w=x+y+z. For a crossing edge with ordered endpoint selections s_u,s_v, its selected b=1 parity contribution is s_v(s_u+s_v). Summing over U gives

`x+y+(xy+y)+z+(xz+z)+(xw+w)+w = x+xy+xz+xw = 0`.

This establishes zero selected-endpoint parity on all seven balanced four-cuts. All-class complementation preserves it because the cut size is even, so the component gauge is included.

Every five-set has one balanced four-subset: its XOR g is the XOR of the two omitted frequencies, lies in the five-set, and removing it leaves XOR zero. For a five-cut of U, that balanced four-set is also a cut by the previous paragraph. Their difference g is therefore a one-edge cut, so g is a bridge, here a leaf edge. Toggling that leaf class changes no retained endpoint selections. Thus the relevant balanced-four parity of every five-cut is also zero.

Using the allowed W3 exact range table, the only orientation-sensitive cases are balanced four-sets and five-sets. Both penalties vanish here. The cut-size inventory at sizes 0,...,7 is `(1,4,9,16,19,12,3,0)`, by choosing zero or two of the triangle's three edges and any subset of the four leaves. All sixteen triple cuts are independent: the triangle itself is forbidden, and every other frequency line meets this triangle in one frequency, giving odd intersection. The nineteen four-cuts include all seven balanced four-sets and twelve unbalanced ones. Thus the cut-space r0 sum is `4+18+48+(7*4+12*3)+48+12=194`. Consequently the actual score is

`A3(U)=7/2+194/(2*64)=321/64`.

This is a direct attainment argument, with the inherited W3 range-table identity stated as its dependency. It is corroborated by the new original-score numerator 642/128 and does not substitute for the new classifier's exclusion of all other graph/orientation families. Its score-preserving GL/XOR-zero orbit follows from the universal symmetry proof. The forthcoming exact orbit decomposition will determine whether this one orbit exhausts every intermediate record.

For the fixed unordered graph of U, a swap mask q changes the balanced-cut parity by F(q) dot (x,y,z). If F(q) is nonzero this is odd on four of the seven nonzero rows. The four balanced-four penalties alone reduce the range sum by eight, so `A3<=7/2+(194-8)/128=317/64<5`. Conversely F(q)=0 preserves the score by the universal symmetry. Therefore the exact orientation condition for U itself is precisely the sixteen XOR-zero masks; this orientation assertion has a paper proof independent of the orbit-count result.
