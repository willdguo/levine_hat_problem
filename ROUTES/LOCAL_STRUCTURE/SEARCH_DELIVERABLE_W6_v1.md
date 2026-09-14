# LOCAL_STRUCTURE W6 — exact mixed-profile refutation of the auxiliary bound

Frozen deliverable v1. All new claims are **self-audited**. The separately implemented literal rechecks and complete finite certificate below are same-author corroboration; independent reconstruction, hostile audit, cross-family review and promotion have not run. This is a matured continuation, not new independent-wave credit. Only the proposed auxiliary inequality is refuted; neither S-0001 nor the entire LOCAL_STRUCTURE route is closed.

## 1. Exact result

The proposed assertion

`sum_(z=1,...,15) A3(pi|H_z) <=2397/32`

for every all-separated none-sharp partition is false. The following actual six-class partition has local sum75, exceeding2397/32 by3/32. Equivalently, its total local deficit is15/32, below the proposed9/16 by3/32.

At low-bit-first frequencies a=1,...,15, its ordered class endpoints `(c(a,0),c(a,1))` are

`pi = (05,42,12,15,10,15,45,04,01,02,53,43,13,23,05)`.

Pairs such as42,10 and53 are ordered and must not be sorted. All six class names0,...,5 occur. Every displayed pair has distinct entries, proving separation at all fifteen complementary pairs. There is exactly one fair bit per global class.

The actual global value of this partition is

`A4(pi)=670/64=335/32 <171/16`,

with gap7/32. Thus this construction is explicitly **not a refutation of S-0001**.

## 2. All fifteen exact restrictions

The table gives the actual global frequencies in each H_z, its surviving class count, its original-score sum over all64 shared global class assignments, and its exact expected score. Low-bit-first labels mean `H_z={a:a dot z=0}`. For a local graph with five surviving classes, the absent sixth global bit duplicates every local assignment twice, so division by64 gives precisely the original local expectation.

| z | Actual frequencies in H_z minus0 | Local C | Sum of maxima over64 global assignments | A3 |
|---:|---|---:|---:|---:|
| 1 | 2,4,6,8,10,12,14 | 6 | 320 | 5 |
| 2 | 1,4,5,8,9,12,13 | 5 | 316 | 79/16 |
| 3 | 3,4,7,8,11,12,15 | 6 | 322 | 161/32 |
| 4 | 1,2,3,8,9,10,11 | 6 | 322 | 161/32 |
| 5 | 2,5,7,8,10,13,15 | 6 | 322 | 161/32 |
| 6 | 1,6,7,8,9,14,15 | 6 | 320 | 5 |
| 7 | 3,5,6,8,11,13,14 | 6 | 322 | 161/32 |
| 8 | 1,2,3,4,5,6,7 | 5 | 316 | 79/16 |
| 9 | 2,4,6,9,11,13,15 | 6 | 320 | 5 |
| 10 | 1,4,5,10,11,14,15 | 5 | 316 | 79/16 |
| 11 | 3,4,7,9,10,13,14 | 6 | 322 | 161/32 |
| 12 | 1,2,3,12,13,14,15 | 6 | 320 | 5 |
| 13 | 2,5,7,9,11,12,14 | 6 | 320 | 5 |
| 14 | 1,6,7,10,11,12,13 | 6 | 322 | 161/32 |
| 15 | 3,5,6,9,10,12,15 | 6 | 320 | 5 |

Each exact score differs from81/16; hence all fifteen restrictions are nonsharp by the fixed literal score definition. The local score vector contains six161/32 entries, six5 entries, and three79/16 entries. Therefore

`sum_H A3 = 6*(161/32)+6*5+3*(79/16)=75`,

and

`D=sum_H(161/32-A3)=6*0+6*(1/32)+3*(3/32)=15/32`.

Every induced equivalence relation is obtained by restricting the one displayed global partition. Thus its overlaps agree automatically on the actual six shared tokens. No independent local choices, free class relabeling between overlapping restrictions, or unproved gluing assertion enters this construction.

## 3. Exact finite proof and reproducible certificate

The certificate directly evaluates the defining finite expression. For the displayed pairs `(u_a,v_a)`, every shared assignment m=0,...,63 determines `e_c=(m>>c)&1`. For every row x=0,...,15, including zero, the actual local score is

`f_(z,m)(x)=sum_(a in H_z minus0) [e_(u_a)*parity(a&x)+e_(v_a)*(1-parity(a&x))]`.

The source retains the maximum over all sixteen x. This equals the rank-three maximum because restriction of the sixteen row functionals to H_z covers its eight distinct row functionals, each twice. The source also evaluates all fifteen frequencies for the global score. It never fixes a component gauge or splits a global bit into local copies.

The full64-by16 table of maxima is saved in `EVIDENCE/LOCAL_STRUCTURE/W6_counterexample_table_v1.md`. Its first fifteen columns sum to

`(320,316,322,322,322,320,322,316,320,316,322,320,320,322,320)`,

and its global column sums to670. The exact JSON payload retains every maximum and every range for every original assignment. These are complete finite witnesses, not rounded averages or sampled assignments.

An additional check uses `f_(z,63-m)=7-f_(z,m)`, giving

`A3=7/2+(1/128) sum_(m=0,...,63) range(f_(z,m))`.

The complete range histograms, grouped only after calculation, are:

| Planes z | Counts of ranges0,1,2,3,4 among64 shared assignments | Sum of ranges | A3 |
|---|---|---:|---:|
| 3,4,5,7,11,14 | (2,4,6,28,24) | 196 | 161/32 |
| 1,12,13 | (4,0,12,24,24) | 192 | 5 |
| 6,9,15 | (4,4,8,20,28) | 192 | 5 |
| 2,8,10 | (4,0,16,24,20) | 184 | 79/16 |

The full table plus the literal source permits reconstruction without any prior local classification theorem or admitted numerical gap. The computational claim has exact finite scope:960 local assignment cases and64 global cases, all sixteen rows each, totaling16384 row evaluations and122880 edge contributions.

Before this certificate, the first registered search had already rechecked the witness with a different literal-token implementation, independently canonicalizing every surviving local class set and deriving its local frequency basis. That implementation used all original local assignments and all sixteen global rows. Both exact numerator vectors agree. Since the two implementations have one author, this is corroboration rather than independent audit.

## 4. Use of the complete nine-orbit catalogue and actual mixed profiles

The first registered runner read the digest-pinned full W5 above-five catalogue and compared every emitted high local restriction as a complete14-token tuple after one actual linear identification of H_z. Its six high restrictions all belong to W5 orbit11, which the W5 summary identifies as **N3**. Their full labelled tuples and frequency transports are retained in `W6_mixed_profile_rechecks_v1.json`, in the record with discovery capacity label8. That record's actual global partition has six classes; capacity8 must not be reported as its class count.

The search permitted every local score by direct evaluation. Its high-score comparison used the full nine-orbit nonsharp catalogue, including U; no orbit was removed in advance. U does not occur in this particular witness. The catalogue's inherited self-audited completeness is a structural corroboration, not a premise needed to prove the counterexample's scores.

This is precisely the mixed-profile obstruction that an all-high feasibility test misses: six realizable N3 restrictions coexist with six exact-five restrictions and three79/16 restrictions. Thus even perfect exclusion of profiles with all fifteen scores above five could not establish the requested9/16 deficit bound. This paragraph refers to the explicit actual partition, not a hypothetical numerical profile.

The compact obstruction uses six nonempty global classes and64 shared assignments. No claim that six is the minimum possible counterexample class count is made; the heuristic search did not exhaust all smaller global partitions.

## 5. Additional bounded paper lemmas retained

The early proof, saved before any mathematical execution in WORKING_W6_v1.md, establishes the auxiliary bound for every globally bipartite class graph. Each local bipartite graph has cut-space dimension d<=7 and satisfies `A3<=5-2^(-d)<=5-1/128`. Therefore its fifteen-score sum is at most9585/128, below2397/32 by3/128. The proof pairs complementary cuts, whose possible row ranges total at most six; the empty/full pair totals four. It preserves all original class bits.

WORKING_W6_v2.md gives a separate paper theorem for the explicit six-class K6 frequency graph from potentials0,1,2,4,8,15. Every local graph is K4 disjoint union K2. Its three unordered2+2 K4 cut parities p1,p2,p3 have odd sum, and exact range accounting gives

`A3=161/32-(3/32)(p1+p2+p3)`.

Thus every local score is79/16 or19/4, and every orientation has total at most1185/16. The proof uses the W3 range table at its existing self-audited status. The separately registered enumeration of all32768 orientations corroborated this and found3840 orientations attaining1185/16, with all fifteen local scores79/16. This complete branch concerns only that explicit cap graph.

These special cases do not repair the refuted universal auxiliary statement.

## 6. Registration, exact evidence and status

The immediate input manifest and early paper proof were saved before computation. Root read the complete source, runner and plan and registered each exact run before execution. No attempts failed, no run artifact was overwritten, and no unregistered computation or inline-stdin program ran. Operational registration is not mathematical certification.

First run:32768 complete cap orientations and exactly100000 bounded heuristic proposals over global class-label capacities5,...,9. It made1229548 local score calls and emitted six best full partitions, each separately literal-rechecked. Mathematical C++ execution took0.9399387079756707 seconds, total runner time2.2812157499138266 seconds. Limits were120 seconds for compilation,240 seconds mathematical execution and120 seconds for rechecks. The heuristic absence of other counterexamples is not a theorem.

Second run: the one hardcoded counterexample, no search, all64 original global assignments and all sixteen rows on each local/global score. It completed in0.03813695884309709 seconds under its60-second internal deadline.

All paths in this table are relative to EVIDENCE/LOCAL_STRUCTURE:

| Exact artifact | SHA256 |
|---|---|
| W6_mixed_profile_search_v1.cpp | 6541dbb912e2cb8c39c5f379c6f456f8cdd1c50ef487c3f4cae0a802351a6966 |
| W6_mixed_profile_runner_v1.py | be857dc9cb3245e451741e7463e9a156d4e15505356a72ef38137dc6be9e5b49 |
| W6_mixed_profile_plan_v1.md | bd3109adad263704f1e352e6a623880a7955f298c860f5bd06ce33752cdbed31 |
| W6_mixed_profile_summary_v1.json | 258beb29970ec8cfd62145d596211dce3e02283cd57104555e8d14c47301957e |
| W6_mixed_profile_witnesses_v1.jsonl | ee1329011fd21d515fa3ee7418b2999c2f55b8f610efaca8037fbf1f7140ada3 |
| W6_mixed_profile_rechecks_v1.json | 6d1799fb03bdfe3f3438d5767be992e7debe5e452d807c66bb931d05ef9a4fd4 |
| W6_counterexample_certificate_v1.py | 6f20562cf8abc7772577fd70c28482211496347319aa299c2901f9b95f4bdced |
| W6_counterexample_plan_v1.md | 63f42568c13eda177626e37ad9822bf44167ef7c2fc7571af49e5de45a809a64 |
| W6_counterexample_payload_v1.json | d499e75c6d19bf6ec5bc07ff17241d5d61900f68f958334cfbedb6c21ca70a65 |
| W6_counterexample_table_v1.md | f2f0c880cb414fdff82899c8baec3a5661b81e0dded9e3adfd96fb384b79e93c |

The first execution record is W6_mixed_profile_certificate_v1.json; its log is W6_mixed_profile_run_v1.log and it also pins the exact binary. The second execution record is W6_counterexample_execution_v1.json; its log is W6_counterexample_run_v1.log. Both records bind exact source, plan and output digests, execution limits and completion status. All files remain available for reconstruction.

The final actual-input manifest is INPUT_MANIFEST_W6_v3.md, preserving v1 and v2. No current mutable root records, other live route, CANDIDATES, AUDITS, public solution searches or child agents were accessed. W3/W4/W5 remain self-audited. The main counterexample relies only on S-0001's literal definition and its own finite certificate.

## 7. Exact remaining gap and decisive next test

The local-only target sum<=2397/32, or D>=9/16, cannot hold. Any valid universal upper bound on the local sum must be at least75. This says nothing yet about whether75 is the optimum local sum.

For this witness the actual incidence slack is

`sum_H A3 -7*A4 =75-7*(335/32)=55/32`.

The slack needed to make local sum75 compatible with the target171/16 is only `75-7*(171/16)=3/16`; the witness supplies much more. Thus its obstruction is to the proposed isolated local-deficit lemma, while its shared-row behavior remains entirely compatible with S-0001.

The immediate decisive test is fresh verification of this exact six-class partition, all fifteen local numerators and the global numerator670, from the literal definition without importing the search implementation. If that check succeeds at the required campaign status, subsequent local/shared-row work must admit this profile and obtain the required compensation from actual shared maximizing rows. Repeating an all-high incompatibility test cannot fix the disproved bound. No replacement universal theorem or route closure is asserted here.
