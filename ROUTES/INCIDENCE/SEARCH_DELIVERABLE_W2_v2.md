# INCIDENCE W2 — a complete six-class family theorem and exact expectation test

Immutable output: `SEARCH_DELIVERABLE_W2_v2.md`, assignment INCIDENCE-W2-0001. This corrects v1 without overwriting it and earns no new independent-wave credit.

All new mathematical claims and computational conclusions below have status **self-audited only**. They are not verifier-backed, promoted, or independently audited. This is a substantive bounded W2 deliverable; it does not resolve S-0001. No cross-family review or independent reconstruction has run.

## Precise v1 correction record

The frozen v1 sentence **“Every sharp template in S-0001 has a connected graph.” is false and is retracted.** In particular, T2 has components on classes `{0,1,4}` and `{2,3}`. Thus disconnectedness alone does not exclude a local partition from the sharp catalog. The same false premise appeared in the live `WORKING_W2_v1.md`; its erratum is recorded separately and that historical text is not an additional valid premise.

The corrected argument uses both class count and connectedness: every K6 restriction here has six surviving classes and graph K2 disjoint K4. The template class counts are four for T0 and T1, five for T2 and T3, and six for T4. Only T4 has six classes, and T4 is connected. All catalog actions preserve class count and graph connectedness. This proves the desired catalog exclusion. The direct local-score proof IW2-3 independently proves nonsharpness, so the numerical conclusions and their self-audited status are unchanged. No independent audit or new wave is claimed for this correction. Root identified the error using only the already allowed S-0001 catalog.

## Outcome and exact remaining gap

This wave proves the quantitative assertion `E Delta>=21/32` for every orientation of an explicitly specified six-class K6 family. It also calculates every possible local score in that family: each is `19/4` or `79/16`. Consequently the entire family has `D>=45/32`, and is outside the genuinely unresolved region `D<21/32`. Combining the two new bounds gives the stronger family-specific inequality `A4<=671/64`.

A separately registered exact computation gives the singleton partition's scores: every local score is `2507/512`, its global score is `41887943/4194304`, and its expected mismatch is `14844559/4194304`. This is greater than21/32. Its deficit `1035/512` is also greater than21/32.

Thus the stronger expectation assertion has been proved on one new complete family and tested exactly on another admissible partition; it has **not** been proved or refuted throughout the target family. No partition with `D<21/32` is established in this W2 deliverable. The exact terminal obligation remains to prove `E Delta>=21/32-D` for every admissible partition in that region, or to give a valid S-0001 counterexample. The stronger `E Delta>=21/32` remains an open auxiliary assertion here. Neither numerical test closes any full route.

## Definitions and dependencies

Use Delta and D exactly as in KD-INCIDENCE-0001 and W1R2. The identity is reconstructed directly: every frequency belongs to seven hyperplanes, so for a shared global class-bit assignment e,

`Delta(e)=sum_H max_x S_(H,e)(x)-7 max_x S_e(x)>=0`.

Evaluation at a global maximizing row proves nonnegativity. Every local functional extends to the ambient space, so all maxima may be evaluated on the sixteen global rows. Taking expectations under the original independent class bits gives

`E Delta=sum_H A3(pi|H)-7 A4(pi)`.

Consequently `D+E Delta=2415/32-7 A4`. The external admitted rank-three gap in P-0001 gives D>=0 for nonsharp restrictions; that theorem is an explicit external assumption wherever this deliverable uses the target reduction. It was not reverified. The new K6 expectation proof below is direct and does not depend on an unproved promotion of W1's circuit certificate. It is consistent with that self-audited certificate.

## New claim IW2-1: a fully specified admissible family

Let the six class labels have vertex vectors

`v_0=0, v_1=1, v_2=2, v_3=4, v_4=8, v_5=15`

in low-bit-first F2^4. For each unordered pair i,j, label its K6 edge by frequency `a=v_i+v_j`. Assign the two tokens `(a,0),(a,1)` to endpoint classes i,j in either orientation, independently for all fifteen edges.

The edge frequencies biject the fifteen nonzero vectors. Indeed edges from0 give four weight-one vectors and15, basis-vector pairs give all six weight-two vectors, and edges from15 to a basis vector give all four weight-three vectors. Thus this prescription is an exact partition family covering all2^15 orientations, with no orbit reduction. Every class is nonempty and every complementary pair is separated.

The six vertex vectors sum to0. No nonempty proper even subset of them sums to0: size two is excluded by distinctness; size four is excluded because its complementary size-two subset would then sum to0. Therefore every four vertices are affinely independent.

For any nonzero z of Hamming weight w, the six values `v_i dot z` contain `w+(w mod2)` ones. This is two or four. An edge lies in H_z exactly when its endpoint values agree, so the induced class graph is disjoint K2 and K4. Every one of its six classes survives, because both clique components have at least two vertices. In S-0001 the template class counts are four for T0 and T1, five for T2 and T3, and six for T4. Therefore only T4 could have the same class count. T4 is connected: its edges 01, 02, 03, 04, 14, 24, and 45 join all six vertices. Endpoint swaps, class relabeling, and linear frequency permutation preserve both class count and graph connectedness. Thus K2 disjoint K4 is excluded from every catalog template, and every local restriction is nonsharp. The numerical local calculation below independently confirms strict inequality from 81/16.

## New claim IW2-2: the quantitative expectation bound

Every star of K6 is a five-frequency circuit of rank four. Its five frequencies sum to0 because the six vertex vectors sum to0. To show no proper nonempty star subset has zero sum, let its edges run from i to a set J of k other vertices,1<=k<=4. For k even, a zero sum would give the zero sum of the k vertices in J. For k odd, it would give the zero sum of the k+1 vertices in `{i} union J`. Both are forbidden proper nonempty even subsets. Thus the star is a circuit.

For a fixed vertex i, consider the two class-bit assignments with only i active or only i inactive. The five star edges are exactly those with differing endpoint bits. Every other edge contributes a constant. At each star frequency a, its active affine term is maximized precisely by the equation

`a dot x=e_(c(a,0))`.

Complementing all six class bits complements the right-hand side at all five star frequencies. Since five is odd, exactly one of the two assignments has right-hand sides whose xor is one. That assignment is inconsistent on the five-frequency circuit, while every four desired equations are consistent. Its global nonconstant maximum is therefore four.

No hyperplane contains this rank-four circuit. Every hyperplane meets it in a proper independent subset, so the local nonconstant maximum equals the number of star frequencies in the hyperplane. Summing these maxima gives35 by sevenfold incidence. Constants cancel by the same incidence. Hence the selected assignment has

`Delta=35-7*4=7`.

The six selected assignments, one for each vertex, are distinct: they have a single active class or a single inactive class, and six is greater than two. Each has probability1/64 under the original class bits. Nonnegativity permits all other assignments to be discarded, proving

`E Delta >= 6*7/64 =21/32`.                                      (IW2-2)

This proof preserves the shared global bits and allows all endpoint orientations. It proves a numerical lower bound without assuming incompatibility in every state. More generally, the same argument applies to any six-class all-separated partition whose incident frequency set at each class is a five-circuit; additional target hypotheses would have to be checked separately for that larger class.

For comparison with W1, K6 is connected with q=5. Its nontrivial cuts have sizes5,8,9; only the six size-five stars can be frequency circuits. Thus W1's feature gives exactly `B_circ=6*7*(1/2)/32=21/32`, agreeing with the direct proof.

## New claim IW2-3: exact local scores and the family's deficit

Fix one induced K4 plus K2. Write `u_1,...,u_4` for its clique vertices and `w_1,w_2` for the other two. For a row x put `p_i=u_i dot x`. Since the six vertices sum to zero, the isolated edge frequency evaluates as

`q=(w_1+w_2) dot x=p_1+p_2+p_3+p_4`.

The four clique vertices are affinely independent, so all eight p-patterns modulo common complementation occur. The isolated-edge value q is invariant under that complementation. Thus the following maximization uses exactly the local rows, without adding any infeasible row.

Condition on the four clique class bits. Let s be their number of ones, and average the maximum over the two independent isolated-edge class bits f,g. Edges joining two active clique vertices contribute the constant `binom(s,2)`; inactive-inactive edges contribute zero. Every crossing edge contributes a desired binary equation on the p_i. Endpoint orientations change only the desired right-hand sides.

* For s=0, the expected maximum is `E max(f,g)=3/4`.
* For s=4, it is `6+3/4=27/4`.
* For s=1, the three crossing star equations are independent. Their xor fixes q when all are satisfied. If f=g the isolated edge is constant; among the two f!=g states, one agrees with that q and the other costs one satisfied crossing equation if its q is forced. The four maxima average to `3+1/2=7/2`.
* For s=3, the same star argument plus the three active-active constants gives `6+1/2=13/2`.
* For s=2, the four crossing edges form K2,2. Let r be the xor of their four desired right-hand sides. Their only equation relation is the four-cycle sum. If r=0, all four crossing demands can be met and q is fixed. Changing q requires at least two crossing failures, so a gain of at most one on the isolated edge cannot improve the score. The expected maximum is `1+4+1/2=11/2`. If r=1, exactly three crossing demands can be met. Either value of q can occur with a single failure: q is the xor on either of the two disjoint perfect matchings, and the failed edge can be chosen from either matching. The expected maximum is therefore `1+3+3/4=19/4`.

Let m count the six s=2 assignments with r=0. There are three complementary 2+2 splits. Complementing the clique class bits complements four right-hand sides, so r is unchanged. The xor of the three split parities is always one. To see this, fix vertex order1,2,3,4, and take representatives S={1,2},{1,3},{1,4}. Each endpoint-orientation bit appears in exactly two crossing cuts and cancels from the total xor. With token0 assigned to the smaller endpoint, the three parities are respectively0,1,0. Their xor is one for every orientation. Accordingly the number of even split parities is zero or two, and m is zero or four.

Averaging the sixteen clique assignments now gives

`A3 = [3/4+27/4+4*(7/2)+4*(13/2)+m*(11/2)+(6-m)*(19/4)]/16`

`   =19/4+3m/64`,

so every local score is exactly

`A3 in {19/4,79/16}`.                                           (IW2-3)

Both are strictly below81/16. If h of the fifteen planes have the lower value, then

`D=(45+6h)/32 >=45/32 >21/32`.

In particular, the transitive global orientation (token0 goes to the smaller vertex index) has transitive orientation on every induced clique, so m=4 on every plane: all fifteen local scores equal79/16 and D=45/32. No global score for this individual orientation is asserted.

Combining `sum_H A3<=15*(79/16)` with IW2-2 gives

`7 A4 <=15*(79/16)-21/32=2349/32`.

There are six class bits, so64 A4 is an integer. The last bound says `64 A4<=4698/7=671+1/7`, hence

`A4<=671/64<171/16`                                             (IW2-4)

for every member of this entire explicitly covered family. This result uses the new local calculation directly; no rank-three gap theorem is needed for this family-specific conclusion.

## Exact singleton expectation test

Use the exact partition `c(a,b)=2*(a-1)+b`, for a=1,...,15 and b=0,1. Every token has its own class. The partition is separated, and every restriction has fourteen singleton classes, versus at most six classes in the fixed sharp catalog. Thus it satisfies every target hypothesis.

Here is the exact finite-sum reduction used by the registered source. For rank d let n=2^d-1 and `chi_a(x)=(-1)^(a dot x)`. If `u_a=e_(a,1)-e_(a,0)`, then

`S_e(x)=(1/2)sum_a(e_(a,0)+e_(a,1))+(1/2)sum_a u_a chi_a(x)`.

The first term is row-independent and has expectation n/2. The u_a are independent with weights1,2,1 on -1,0,+1 and total denominator4 per frequency. Consequently

`A_d=n/2+(1/(2*4^n)) sum_(u in {-1,0,1}^n) 2^(number of zero entries) max_x sum_a u_a chi_a(x)`.

The named C++ source recursively enumerates these3^n vectors, maintaining all8 or16 row sums. It adds the exact integer-weighted maximum at every leaf. The row average of each Fourier sum is zero, so its maximum is nonnegative. Its exact total weights are checked against4^n. No floating-point quantity enters a score, comparison, or certificate; elapsed time alone is displayed as a decimal.

The source returned:

| Rank | Leaves | Total weight | Weighted maximum numerator |
|---|---:|---:|---:|
| 3 | 2187 | 16384 | 45760 |
| 4 | 14348907 | 1073741824 | 5340499456 |

Substitution gives

`A3=(7*16384+45760)/(2*16384)=2507/512`,

`A4=(15*1073741824+5340499456)/(2*1073741824)=41887943/4194304`.

Every hyperplane restriction is the same singleton rank-three partition. Thus all fifteen local scores are explicitly2507/512, and

`E Delta=15*(2507/512)-7*(41887943/4194304)=14844559/4194304`,

`D=15*(161/32-2507/512)=1035/512`.

For exact comparison,21/32 has numerator2752512 on the expected-loss denominator4194304;14844559 is greater. Also `1035/512>336/512=21/32`. This calculation therefore does not obstruct either the stronger expectation assertion or the joint bound; it is not evidence about small-deficit coverage.

## Computation registration and execution record

Before execution the following versioned source, plan, and runner were saved and sent to root:

* `EVIDENCE/INCIDENCE/singletons_w2_v1.cpp`.
* `EVIDENCE/INCIDENCE/PLAN_singletons_w2_v1.md`.
* `EVIDENCE/INCIDENCE/run_singletons_w2_v1.py`.

The plan specified O(16*3^15) arithmetic with constant row-update overhead, O(16*15) storage, predicted2–30s runtime, compile timeout30s, and execution timeout120s. Root then explicitly confirmed advance registration in REGISTRY, including its review of the source and unsigned-integer bounds. This worker did not open REGISTRY. Only after that confirmation was the named Python runner invoked. Compilation and execution both succeeded; execution reported0.151579s. No timeout occurred, no source was changed after registration, and no inline stdin program was used.

Exact computational artifacts:

* Binary: `EVIDENCE/INCIDENCE/singletons_w2_v1.bin`.
* Compilation log: `EVIDENCE/INCIDENCE/singletons_w2_v1.compile.log` (empty successful log).
* Runtime log: `EVIDENCE/INCIDENCE/singletons_w2_v1.run.log`.
* Output/witness certificate: `EVIDENCE/INCIDENCE/singletons_w2_v1.output.txt`.

The recurrence proof and code/output inspection are self-audit only. Root's operational approval and source-range review are not independent mathematical verification. The exact finite computation has not been independently rerun or certified by a separate verifier.

## Obstructions, minimality limits, and decisive next test

No new violating partition was found. Therefore no smallest counterexample to the expectation-only assertion or the circuit sufficient criterion is known from this wave, and no minimality claim for either is justified. The K6 example uses six classes and all fifteen frequencies, but minimality of that construction for any extremal property is not claimed. The inherited W1 triangle remains the smallest known pointwise pair-certificate hole in its specified measure of three nonconstant frequencies; its original minimality limits and self-audited status remain unchanged. Increasing pair weights still does not repair that triple incompatibility.

The decisive next test must actually enter `D<21/32`. In units of1/32, the sum of the fifteen local deficits must be less than21; since nonsharpness bounds each local score above by161/32, the average local score must exceed798/160=399/80. The K6 local maximum79/16 is below that required average, which explains why its entire orientation family is excluded. The singleton partition is excluded as well.

Concretely, first establish one fully specified admissible partition whose fifteen exact local scores sum to more than `2415/32-21/32=1197/16`, and then compute its shared-bit expected Delta and explicit circuit feature. An exact `D+B_circ<21/32` would refute that sufficient criterion, leaving the required residual `21/32-D-B_circ`; an exact `E Delta<21/32` would refute the stronger expectation-only assertion without refuting S-0001. A universal structural proof ruling out `D<21/32` would itself settle the target via incidence, but no such exclusion follows from the present family lemma. A finite collection of favorable examples would not establish it.

## Complete actual input and output manifest

External-to-this-W2 mathematical/assignment inputs read in full, and no others:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/INCIDENCE/SEARCH_BRIEF_W2_v1.md` — INCIDENCE-W2-0001.
3. `ROUTES/INCIDENCE/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/INCIDENCE/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/INCIDENCE/BASELINE_PROVED_P0001.md` — P-0001.
6. `ROUTES/INCIDENCE/KILL_BRIEF_v1.md` — KB-0001.
7. `ROUTES/INCIDENCE/KILL_DELIVERABLE_v1.md` — KD-INCIDENCE-0001.
8. `ROUTES/INCIDENCE/SEARCH_DELIVERABLE_W1R2_v1.md`.

Own W2 files created and used: `ROUTES/INCIDENCE/INPUT_MANIFEST_W2_v1.md`, `ROUTES/INCIDENCE/WORKING_W2_v1.md`; the three source/plan/runner files and four binary/log/output artifacts listed above; the retained frozen `SEARCH_DELIVERABLE_W2_v1.md`; `ROUTES/INCIDENCE/ERRATUM_W2_v1.md`; and this immutable v2 deliverable. The output and both logs were read. The runner reads its own generated output; compilation uses ordinary local C++17 headers/runtime. Root's initial assignment and subsequent registration/freeze messages supplied operational instructions, not new mathematical premises. Root's correction identified the already allowed S-0001 fact that T2 is disconnected and supplied the class-count/T4 repair; it supplied no live-route information. Tool outputs from these authorized reads and the named execution were used. The revision performs file edits only and does not execute new mathematical computation or read a new external source.

No referenced source archive was opened. No sibling route, current root audit/failed/proved record, root synthesis, CANDIDATES, AUDITS, other agent conversation, or public mathematical source was read. No subagent was used. No mathematical computation other than the one registered singleton run was executed. The fresh-context and exact-input restrictions were retained.

The exact W2 outputs are the manifest and working record, the evidence files named above, the retained frozen v1 deliverable, `ERRATUM_W2_v1.md`, and this frozen v2 deliverable. The main target remains unresolved; no route closure, new wave credit, maturity, or campaign success is claimed by this worker.
