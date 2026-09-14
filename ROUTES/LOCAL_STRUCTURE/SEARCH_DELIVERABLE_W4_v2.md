# LOCAL_STRUCTURE W4 — complete high-cycle classification above five, v2

Frozen deliverable v2. This version retains the v1 theorem, proofs, six templates, overlaps, and evidence unchanged, and adds the explicit low-cycle threshold boundary in Section 11 after root requested that distinction. No further mathematical execution occurred. All new mathematical claims have status **self-audited**. The finite classification is supported by complete, registered, reproducible integer computations and the coverage proof below. No independent reconstruction, hostile audit, verifier-backed promotion, or cross-family review has run. This is a matured continuation, not new independent-wave credit. S-0001 remains unresolved.

## 1. Exact local theorem

Let rho be a separated rank-three partition. Its seven frequency edges join the two distinct endpoint classes at each frequency. Write C for its nonempty class count, k for its class-graph component count, and beta=7-C+k for its binary cycle rank.

**Theorem LS-W4-1 (finite classification).** If beta>=3, rho is nonsharp, and A3(rho)>5, then C=5, k=1, beta=3 and A3(rho)=161/32. More precisely, this happens if and only if rho is obtained from one of the following six ordered templates by a class renaming, an invertible linear frequency transport, and endpoint swaps at a set of frequencies whose XOR is zero:

| Name | Ordered endpoint classes at frequencies 1,...,7 | Number of distinct labelled partitions in its orbit |
|---|---|---:|
| M1 | (01,01,02,03,04,31,41) | 1344 |
| M2 | (01,01,02,03,13,43,23) | 2688 |
| M3 | (01,01,02,03,31,41,04) | 1344 |
| M4 | (01,01,23,02,12,13,42) | 2688 |
| M5 | (01,02,03,04,12,24,34) | 2688 |
| M6 | (01,02,12,03,13,24,04) | 2688 |

Every displayed ordered pair is literally `(c(a,0),c(a,1))`; reversed pairs such as 31 or 42 must not be sorted. The six orbits are disjoint and contain exactly 13,440 partitions in total, with the seven frequency labels fixed and class names canonically replaced by first appearance in the fourteen-token scan.

The permitted swap masks, with bit a-1 corresponding to frequency a, are exactly

`0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127`.

Equivalently they are the sixteen q satisfying `XOR_(a:q_(a-1)=1) a=0`. This is an explicit orientation action, not permission to forget endpoint constants. Apply one common frequency transport and one common swap mask to the whole local partition, including all seven overlaps.

The exhaustive classifier also shows that all other beta>=3 partitions with A3>5 have score 81/16 and are therefore sharp by S-0001's literal definition. Thus LS-W4-1 covers every nonsharp high-cycle partition above five, including disconnected graphs, parallel edges, and every class count. In particular every nonsharp beta>=3 partition with C>=6 satisfies A3<=5.

The theorem is computationally established with the complete coverage argument in Sections 4–7; it is not a new paper-only proof of the finite exclusions. The score 161/32 for each base is supplied by the exact original-score computation, its separate literal-token recheck, and the verified orbit transport. No external rank-three gap theorem or W3 classification is a premise.

## 2. A universal rank-three orientation symmetry

For every rank-three partition, swapping endpoints at any XOR-zero set of frequencies preserves its expected score. This is special to rank three and must not be extended to arbitrary XOR-zero swaps in rank four.

To prove it, first let E be the three-dimensional evaluation code consisting of the masks `(a dot t)_(a=1,...,7)` for t in F2^3. Adding such a mask to the endpoint orientation replaces x by x+t in the maximum, preserving the score. Swapping every endpoint also preserves expected score. If f_e is the original score and T_e is the total number of selected tokens, the reversed score is T_e-f_e. Class complementation gives f_(1-e)=7-f_e, so E min f_e=7-A3 and E T_e=7. Hence E max(T_e-f_e)=A3.

Let J be the all-one mask. The map F:F2^7->F2^3 that XORs the selected frequencies has rank three, so ker F has dimension four. Every nonzero evaluation mask selects an affine four-set, whose frequency XOR is zero; J also has XOR zero. The code E has dimension three and all its nonzero words have weight four, while J has odd weight seven. Therefore `ker F=E+span{J}`. Every XOR-zero mask is thus a row translation, possibly followed by common endpoint reversal, proving the assertion and the displayed sixteen-mask rule.

For disconnected graphs the classifier additionally uses whole-component endpoint reversal. For an edge uv of a reversed component, its score after reversal differs from the score with both component class bits complemented by e_u+e_v-1. Summing over that component is row-independent and has expectation zero. Complementing its class bits is a bijection of the fair assignment cube, so expected score is preserved. This proof includes all component gauges; it does not replace them by independent copies across restrictions.

Invertible linear frequency transport also preserves score: replacing a by M a sends the new row expression to the old one at M^T x, a bijection of all eight rows. Class renaming simply permutes the fair class-bit assignments.

## 3. Exact labelled overlaps and distinctions

The next tables give each six-token restriction as three ordered class pairs, in the displayed frequency order. The same class symbol in different rows refers to the same local class. No row of these tables is independently renamed or reoriented.

| Frequency line | M1 | M2 | M3 |
|---|---|---|---|
| 1,2,3 | (01,01,02) | (01,01,02) | (01,01,02) |
| 1,4,5 | (01,03,04) | (01,03,13) | (01,03,31) |
| 1,6,7 | (01,31,41) | (01,43,23) | (01,41,04) |
| 2,4,6 | (01,03,31) | (01,03,43) | (01,03,41) |
| 2,5,7 | (01,04,41) | (01,13,23) | (01,31,04) |
| 3,4,7 | (02,03,41) | (02,03,23) | (02,03,04) |
| 3,5,6 | (02,04,31) | (02,13,43) | (02,31,41) |

| Frequency line | M4 | M5 | M6 |
|---|---|---|---|
| 1,2,3 | (01,01,23) | (01,02,03) | (01,02,12) |
| 1,4,5 | (01,02,12) | (01,04,12) | (01,03,13) |
| 1,6,7 | (01,13,42) | (01,24,34) | (01,24,04) |
| 2,4,6 | (01,02,13) | (02,04,24) | (02,03,24) |
| 2,5,7 | (01,12,42) | (02,12,34) | (02,13,04) |
| 3,4,7 | (23,02,42) | (03,04,34) | (12,03,04) |
| 3,5,6 | (23,12,13) | (03,12,24) | (12,13,24) |

The complete orbit member payload stores every one of the 13,440 full fourteen-token tuples. The orbit summary stores the six representatives, their overlaps, and the exact original classifier record IDs they cover. The original classifier payload additionally retains each graph's unordered edges, orientation representative, full group basis, numerator, denominator, and overlaps. All labels are recoverable.

The underlying frequency-labelled graphs of these six bases are already distinct under GL and class renaming; the orientation labels do not conceal an abstract-graph identification. The degree multisets separate the pairs {M1,M3}, {M2,M4}, {M5,M6}: they are respectively (5,4,2,2,1), (4,4,3,2,1), and (4,3,3,2,2). Within the first pair, the unique degree-four vertex has incident-frequency XOR 2 in M1 and zero in M3. Within the second, the vertex adjacent to the unique leaf has incident-frequency XOR zero in M2 and 5 in M4. Within the third, the unique degree-four vertex has incident-frequency XOR 4 in M5 and zero in M6. Linear transport preserves zero versus nonzero, proving each distinction without a graph hash or degree-only identification.

## 4. Coverage of every high-cycle graph

Every vertex is a nonempty class, and every class contains a token, so the seven-edge graph has no isolated vertices. Separation excludes loops but permits parallel edges. Every component has at least two vertices. Hence

`beta>=3 ==> C-k<=4`, and `k<=C/2 ==> C<=8`.

The graph recursion processes frequencies in their fixed order 1,...,7. At the next edge it chooses one of: two distinct existing vertices; one existing vertex and the next new vertex; or the next two new vertices. Renaming every vertex by its first incident frequency puts every graph into this recursion. If two vertices first appear at the same edge, their relative names can be exchanged; otherwise their order is determined.

These two-vertex birth pairs are disjoint, with at most four pairs. The code compares the complete seven-edge vectors under all at most sixteen independent exchanges and retains the lexicographic minimum. This is an exact isomorphism test: an isomorphism preserving each frequency necessarily preserves the first incident frequency of each vertex, so it can only exchange members of these pairs. Conversely each tested exchange is a genuine class renaming. Equality is on full edge vectors, not on a graph invariant or digest. No GL or arbitrary frequency quotient is used in this initial classifier.

The recursion's raw counts obey

`g_(m+1,C)=binom(C,2)g_(m,C)+(C-1)g_(m,C-1)+g_(m,C-2)`,

starting at g_(0,0)=1. The predicted seven-edge leaf counts for C=2,...,8 are 1,728,27265,210414,587893,764256,534298, totaling 2,124,855. The program asserted these exact counts on completion. The bound C<=8 was proved before being used, and larger intermediate class counts cannot later decrease.

The completed graph inventory is:

| C | k | Canonical labelled graphs with beta>=3 |
|---:|---:|---:|
| 2 | 1 | 1 |
| 3 | 1 | 364 |
| 4 | 1 | 11284 |
| 4 | 2 | 63 |
| 5 | 1 | 70700 |
| 5 | 2 | 2303 |
| 6 | 2 | 22750 |
| 6 | 3 | 301 |
| 7 | 3 | 3500 |
| 8 | 4 | 350 |

There are 111,616 graphs in total. This inventory covers every disconnected and parallel-edge case; no small-class shortcut is assumed.

## 5. Safe filtering and full original-score computation

For a class subset S, internal selected edges contribute a row-independent integer. Its row range depends on its crossing-frequency set A and the actual selected endpoint constants. Let r0(A) be the largest possible such range over all constant choices. The code computes r0 by explicitly enumerating every subset A, every one of its endpoint assignments, and all eight rows. It imports no W2/W3 range table or cycle-space bound.

For every S, f_(S complement)=7-f_S. Thus

`A3 = 7/2 + (1/2) E_S range(f_S)`.

The map from class indicators to edge-crossing indicators has kernel precisely the component indicators: zero crossing means constant class bits throughout each connected component. Uniform class bits therefore induce a uniform cut space of dimension d=C-k<=4. Fixing one class bit to zero in each component enumerates its 2^d cuts exactly once. The safe upper bound is

`A3 <= 7/2 + [sum_(A in cut space) r0(A)] / (2*2^d)`.

A graph is discarded only when this rational upper bound is at most five. Actual endpoint constants and component gauges are forgotten solely in this upper-bound direction. After filtering, they are restored in the exact score calculation.

For each remaining graph, the source forms the span of its three row-translation masks and every component-edge indicator. Section 2 proves each generator preserves expected score. The span has at least sixteen elements: the three-dimensional evaluation code has only even-weight words and the sum of all component-edge masks is J, of odd weight seven. Thus at most eight orientation coset representatives need direct scoring. Each is the least integer mask in its coset, and the recorded basis recovers all omitted orientations.

Direct scoring is the S-0001 sum itself: for each of all 2^C class assignments and each of all eight rows, count the selected affine tokens and take the maximum, then sum those maxima. The implementation uses integer subset sums of per-class row weights, with denominator 2^C. Zero row and zero assignment are included. A record is emitted exactly when its integer numerator exceeds 5*2^C.

Every emitted representative is then checked by a separate naive routine that explicitly loops over all fourteen tokens, every class assignment, and every row. This verifies the original numerator without reusing the subset score routine. It is a same-source corroboration, not an independent audit. The class-to-cut and orientation reductions remain mathematical proof obligations even when these scoring checks pass.

## 6. Exact output and orbit decomposition

The safe upper-bound filter retained 63 graphs with C=4, 2499 with C=5, and 511 with C=6. It retained none with other class counts. The source evaluated 22,512 orientation representatives and emitted exactly 1001 records, with 1001 successful separate literal-token numerator checks:

| C,k | Score 161/32 records | Score 81/16 records |
|---|---:|---:|
| 4,1 | 0 | 126 |
| 5,1 | 840 | 28 |
| 5,2 | 0 | 7 |

No other score above five occurred. These are orientation representative counts, not a claim that every record corresponds to the same number of class-labelled assignments in disconnected graphs.

The registered postprocess reads the exact digest-pinned payload and selects all 840 records of score 161/32. It explicitly asserts (C,k,beta)=(5,1,3) for every selected record, verifies its orientation group equals the sixteen masks in Section 1, and expands all those masks. Replacing class names by first-token appearance gives exactly 13,440 distinct full partition tuples.

All 168 invertible linear maps are generated by selecting ordered basis images: seven choices for the first nonzero vector, six outside its span for the second, and four outside the plane for the third. The source verifies that every resulting eight-element map is a permutation and that all 168 are distinct. Linear transport preserves the orientation-mask kernel from Section 2. Thus the 168 maps and sixteen masks give the entire orbit under these combined actions.

For the lexicographically least unassigned tuple, the source constructs every such transformed tuple and canonicalizes its actual class names. It asserts that the full orbit lies in the classifier's expanded universe and is disjoint from previously removed orbits. It then removes that exact orbit and repeats. Full tuples determine equality; a language hash table is only an index and never identifies objects solely by a hash. The six resulting orbits have the sizes and representatives in Section 1 and exhaust all 840 original record IDs. Every full orbit member is saved.

This establishes both directions of LS-W4-1: every admissible object survives the coverage reductions or is rigorously bounded by five; every remaining nonsharp object is in the emitted score-161/32 universe; the six full orbits are exactly that universe. Conversely every listed orbit member is a separated connected five-class graph, has beta three, and has score 161/32 by original scoring and proved symmetry. Since 161/32 differs from 81/16, every member is nonsharp by the fixed definition.

## 7. Registered executions, failure record, and evidence

Before each runner was executed, root read its complete source and plan and confirmed advance registration. Root's operational review did not certify the mathematical result independently.

The first registered attempt used W4_high_cycle_classifier_v1.cpp and W4_high_cycle_runner_v1.py. It failed during compilation because the selected Homebrew compiler could not locate system string.h. No mathematical executable ran. The exact failed W4_high_cycle_run_v1.log and W4_high_cycle_certificate_v1.json are preserved; nothing was overwritten.

The compiler-only retry used the identical mathematical source and W4_high_cycle_runner_v2.py, with the observed system compiler and explicit SDK path. The planned mathematical timeout was 600 seconds and compilation timeout 120 seconds. It completed in approximately 0.517 seconds of mathematical execution, 1.420 seconds including compilation and result checks. The estimate of 5–120 seconds was conservative; it was not used as mathematical evidence. Its pre-execution count/runtime proof is in W4_high_cycle_execution_plan_v1.md, with the compiler change recorded in v2.

The separately registered W4_high_cycle_orbits_runner_v1.py ran W4_high_cycle_orbits_v1.py with a 120-second hard timeout. It completed in approximately 0.189 seconds. Its plan bounded the expansion by 13,440 tuples and at most 840 orbit constructions of 2688 transforms each. Its estimate and complete symmetry/coverage proof were saved before execution.

All evidence paths below are relative to EVIDENCE/LOCAL_STRUCTURE; these are exact immutable versions:

| Artifact | SHA256 |
|---|---|
| W4_high_cycle_classifier_v1.cpp | ab88589041007126163ca9c3f524c8acd7a8880525939d24410fa71ff2bc90ea |
| W4_high_cycle_runner_v2.py | 0da542ef63002286fcccda44873c49727e0e36b8233c30ca9188d9e91cc1cf41 |
| W4_high_cycle_summary_v2.json | e3f810a82a60c333f4ed10125768a6116e687f8c2976d6dc4097a9c38a112ee7 |
| W4_high_cycle_witnesses_v2.jsonl | ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94 |
| W4_high_cycle_orbits_v1.py | caaf24f5617cea618eb5107411eb284fe650b4d8020d7db7174cf9f5d59b34c3 |
| W4_high_cycle_orbits_runner_v1.py | 24660adc5f9f1531fa0d4ff919dbe9b127006ef2b42ccae70ff7bec6ed3b98f7 |
| W4_high_cycle_orbit_summary_v1.json | d41025ed38c84855009bea3e201583fc58d674ad472775ff107b9df82dcdb551 |
| W4_high_cycle_orbit_members_v1.jsonl | f5aae3d6c48a80d464a4d633086b56e24b69e3fbaa8c75cbae3029d584db23ff |

The successful certificates are W4_high_cycle_certificate_v2.json and W4_high_cycle_orbits_certificate_v1.json. They bind the exact commands, runners, sources, payloads, logs, statuses, timings, and timeouts. Their associated logs are W4_high_cycle_run_v2.log and W4_high_cycle_orbits_run_v1.log. Complete source and runner files remain available for reconstruction. No random sampling or unregistered mathematical postprocessing was used.

## 8. Additional paper theorem: bipartite graphs are strictly below five

**Theorem LS-W4-2.** For any separated rank-three partition with bipartite class graph, write d=C-k. Then

`A3 <= 5 - 2^(-d) < 5`.

This theorem is proved analytically and does not depend on the finite classifier, a catalog identification, or an external numerical rank-three bound.

For every crossing set A, r0(A)<=min(|A|,4), the second bound following because two rows differ at exactly four nonzero frequencies. Consequently r0(A)+r0(A complement)<=4,5,6 when |A|=0,1,2, respectively. For a three-set A, either it is a frequency line, in which case its affine outputs have fixed XOR and range two, or it is independent. In the independent case its four-set complement is unbalanced, because the XOR of all seven frequencies is zero. Such a four-set contains a frequency line: if no triple were dependent, choosing three as a basis would force the fourth, distinct from them and their pair sums, to be their sum, making the set balanced. The remaining frequency lies outside the line's span. The line contributes range two and the extra bit contributes at most one, so the four-set has range at most three. In both cases the complementary pair of ranges totals at most six.

Thus `r0(A)+r0(A complement)<=6` always, while the empty/full pair totals four. The full seven-set attains range four in the zero orientation and never exceeds four, so this last value is exact.

A bipartite graph has the all-seven-edge vector in its cut space, by selecting one bipartition side in every component. Its 2^d cuts therefore pair by complementation. The empty/full pair saves two from the generic pair bound six, yielding

`sum_(A in cut space) r0(A) <= 3*2^d-2`.

Uniform cuts and the exact range identity from Section 5 give LS-W4-2. In the high-cycle setting C=8 forces four two-vertex components, so all eight-class cases are excluded by this paper theorem alone. The argument retains arbitrary component counts and parallel edges.

## 9. Remaining gap and next decisive test

The beta>=3 local classification above five is complete at its stated self-audited computational status. It does not classify all lower scores, prove global overlap compatibility, bound the shared-bit mismatch between local and global maxima, or prove/refute S-0001. Earlier W2/W3 claims retain their existing status and were not silently promoted or used as specialized premises here.

The next concrete test is an exact labelled-overlap compatibility problem. For each of the fifteen named rank-three hyperplanes, transport the full 13,440-member W4 catalog into that plane and impose equality of its induced equivalence relations on every shared six-token rank-two overlap. This tests the specified profile in which every restriction comes from a high-cycle nonsharp maximizer. A broader maximal-profile test can add the two explicit six-class W3 families, while keeping the earlier claim's actual status and reconstructing any completeness assertion separately.

These are actual partition constraints: every pair of frequencies lies in some rank-three hyperplane, and exact overlap agreement makes the proposed pairwise token-equivalence relation well-defined. For transitivity, the frequencies of any three tokens span at most three dimensions and lie in a common hyperplane, where transitivity holds. Thus a consistent local family glues to one unique global partition, and its induced restrictions are exactly the prescribed ones. This reproves the required gluing step rather than treating independent local choices as a global object.

A satisfying assignment would require evaluating the one glued partition with one shared bit per global class, and checking all original hypotheses and the exact A4 score. An unsatisfiability certificate would exclude only the chosen maximal profile, not mixed lower-score profiles or the full target. No such compatibility search or global score calculation was run in W4. Even if every local restriction merely had score at most five, the incidence average gives only 75/7, which exceeds 171/16; a global compatibility or maximum-of-sum argument remains necessary.

Before this result supports a promoted theorem, the decisive referee checks are the graph-recursion orbit coverage, the direction and full component-gauge treatment of the range filter, the universal rank-three XOR-zero orientation symmetry, independent reconstruction of the complete original-score output, and exact comparison of the six labelled orbits and overlaps. Cross-family review has not run.

## 10. Inputs and frozen status

The actual inputs and execution history are in INPUT_MANIFEST_W4_v2.md, preserving the initial v1 manifest. The first read was the W4 brief; only its exact mathematical allowlist and personally created W4 artifacts were accessed. The initial combined mathematical read was truncated; full W2 and W3 follow-up reads and the precise visibility limits are disclosed in the manifest. No other route, root mathematical record, registry, audit, candidate, source archive, public exact-problem search, conversation, or subagent was read or used.

Personally authored route outputs are INPUT_MANIFEST_W4_v1.md, INPUT_MANIFEST_W4_v2.md, WORKING_W4_v1.md, WORKING_W4_v2.md, WORKING_W4_v3.md, frozen SEARCH_DELIVERABLE_W4_v1.md, and this frozen SEARCH_DELIVERABLE_W4_v2.md. All named evidence files are W4 outputs under EVIDENCE/LOCAL_STRUCTURE. No frozen mathematical version was overwritten. A later correction requires a new version. The additional administrative input for v2 was root's instruction to distinguish W4's threshold >5 from W3's principal threshold >=161/32; it supplied no new mathematical source.

All new claims remain self-audited. The exact S-0001 target remains unresolved; local classification is supporting progress only.

## 11. Explicit low-cycle threshold boundary

LS-W4-1 classifies **every beta>=3 nonsharp partition at score>5**. It makes no assertion that the six W4 families together with the two W3 families classify every nonsharp partition above five at arbitrary cycle rank. In particular, W3's main theorem uses the threshold >=161/32, and 321/64 is strictly between 5 and 161/32.

The following records exactly what the allowed earlier W3 document leaves for low cycle rank, without promoting or silently importing its specialized reductions into LS-W4-1:

* At beta=0, W3's self-audited orientation-free bound is 1271/256<5.
* At beta=1, W3's self-audited argument says that score>=5 forces the sole graph cycle to be a frequency-dependent triangle, and gives only the upper bound 321/64. Thus the interval `5<A3<=321/64` is not excluded or classified by its stated result.
* At beta=2, W3's principal outside-template theorem identifies the two displayed tail families at score>=161/32. Taken just as stated, this leaves the interval `5<A3<161/32` unresolved. Its subsequent specialized proof eliminates the theta case above five and the diamond case above five except for those tails or a literal template graph, but those are still the earlier self-audited proof, not new W4 promotions.

One can locate the remaining beta-two cases more precisely within that recorded proof. Its orientation-free formula is `(1271+sum W)/256`. If no nonzero cycle vector is a frequency-dependent triple, its three W entries total at most nine, giving at most five. With one such triple, the listed possibilities above five have W totals 13,17,25. The W=17 theta case and W=25 diamond case are the two specialized cases W3 treated. The remaining W=13 support pairs are an independent triple with a six-set, or a four-set with a five-set, together with the dependent triangle. Their orientation-free envelope is `(1271+13)/256=321/64`. Consequently, **conditional on retaining and reconstructing those W3 specialized reductions at their actual status**, the residual beta-two task also lies in `5<A3<=321/64`, rather than extending all the way to 161/32. No orientation classification or attainment in this residual interval is asserted here.

These intervals can also be bounded by their original class-count grids without assuming any value is realizable. For beta=1, C-k=6 and no isolated vertices imply 7<=C<=12, so the unexcluded scores lie among multiples of 1/4096 in the stated interval. For beta=2, C-k=5 implies 6<=C<=10, so they lie among multiples of 1/1024; within the conditional 321/64 envelope these are at most the sixteen increments `5+j/1024`, 1<=j<=16. These are permitted arithmetic grids only, not witnesses or a sharp classification.

The next **local** decisive test is therefore a separate exact classification of the beta-one dependent-triangle case and the beta-two W-sum13 cases above five, restoring all endpoint constants, component gauges, and labelled overlaps. It can use the same direct-score methodology but needs its own new complete source, coverage proof, runtime estimate, runner, and advance registration. W4 did not run it. The **global** decisive test remains the exact compatibility problem in Section 9; passing a local classification cannot replace that global obligation.
