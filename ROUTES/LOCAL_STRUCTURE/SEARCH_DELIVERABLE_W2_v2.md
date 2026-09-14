# LOCAL_STRUCTURE independent W2 deliverable — v2

Frozen extension of v1: exact local maxima, attaining orientations, stronger sufficient global criterion, and an exact overlap obstruction. All new claims have status **candidate**. The named registered computation corroborates the paper proof but does not confer verifier-backed, independently audited, or promoted status. The full S-0001 target remains unresolved.

## 1. Exact new local theorem

Among all nonsharp orientations of each transported catalog-template graph, the exact maximum local score is

| Graph type | Maximum A_3 | An attaining swap mask q on the literal S-0001 template |
|---|---:|---:|
| T0 | 39/8 | 16 |
| T1 | 75/16 | 1 |
| T2 | 75/16 | 1 |
| T3 | 77/16 | 1 |
| T4 | 157/32 | 0 |

Every endpoint orientation is covered, including orientations in the same nonzero balanced-parity syndrome with different scores. In particular the sharpness syndrome alone does not determine the T0 score. The proof sums every class assignment and does not count only one defect event.

### Universal range lemmas

For a selected subset S of C local classes, let R(S) be its score range over all eight rows. Complementary selections satisfy f_(S^c)=7-f_S. For one representative from each complementary pair,

    A_3 = [7*2^(C-1) + sum R(S)] / 2^C.                    (1)

Internal cut edges add a constant, so R depends only on the selected affine endpoints of the crossing frequencies. For any two distinct rows, exactly four nonzero frequencies can change their evaluations, each contributing at most one to the change of the selected-class score. Thus every R(S)<=4, even for a cut with more than four edges.

The ranges for crossing-frequency sets of sizes zero, one, and two are respectively zero, one, and two. An independent triple has range three, while a dependent triple has range two. A balanced four-set (four distinct frequencies with XOR zero) is a rank-three circuit and has range four for even selected-endpoint parity and two for odd parity. An unbalanced four-set has exactly one dependent triple and a frequency independent of that triple, so has range three. For the last assertion, if no triple in a four-set were dependent, choosing three as a basis forces the fourth to be their sum, making the set balanced. Two different dependent triples among four distinct vectors are impossible because they would share two vectors and force the same third vector.

**Five-frequency lemma.** If A is any five-frequency set, put c=XOR(A) and B=A minus {c}. Then c belongs to A, B is its unique balanced four-subset, and the exact range is

    R(A) = 4 - p_B,                                         (2)

where p_B is the parity of the selected endpoint constants on B, interpreted as zero or one.

Proof: the complement of A in the seven nonzero frequencies consists of two distinct vectors u,v. Since all seven XOR to zero, c=u+v, which is distinct from u,v and belongs to A. A four-subset has XOR zero precisely when its omitted vector equals c, giving uniqueness. The four affine outputs on B run over all words of parity p_B. When p_B=0, both the all-zero and all-one words occur. Their rows differ by a z with a dot z=1 for every a in B; B is the affine four-set of all such frequencies. Since c is outside B, c dot z=0, so the extra output at c agrees at those two rows. Their score difference is four, attaining the universal bound. When p_B=1, the four-bit word has weight one or three. The vector c is the sum of two members of B: translation by c pairs the four elements of B. Hence its affine output is the XOR of two of these four output bits, plus a fixed constant. Among the four weight-one words, this bit is zero twice and one twice, and the same holds among the four weight-three words. Consequently the full five-bit weight has minimum one and maximum four, proving range three.

**Six-frequency lemma.** Every set of six distinct nonzero frequencies has range exactly four for every orientation.

Proof: the binary evaluation code C on these six coordinates has dimension three. Its nonzero words have weights three or four, since the full seven-frequency evaluation has weight four at every nonzero row and one coordinate was removed. Thus its minimum distance is three. Its eight cosets consist of the zero coset, six distinct cosets of the unit vectors, and the all-one coset. These eight are distinct: no unit vector, difference of two unit vectors, all-one vector, or all-one vector plus a unit vector belongs to C, by their weights one, two, six, or five. The zero coset has minimum zero and maximum four. Its complement, the all-one coset, has minimum two and maximum six. Complementation permutes the other six cosets, each of minimum one, so each also has maximum five. Every coset therefore has weight range four. Adding the endpoint constants selects one of these cosets, proving the lemma.

### Balanced parity and complete cut accounting

Use the W1R2 v2 candidate theorem exactly as stated: on each template graph, endpoint parity is a linear functional on balanced class cuts modulo component indicators; vanishing is equivalent to literal sharpness. The quotient dimension is two for T0,T1,T2 and three for T3,T4. All nonzero quotient cuts have four frequencies. Therefore a nonzero syndrome makes exactly two of three, or four of seven, such cuts odd. The three-cut total range is eight; the seven-cut total is twenty. All remaining selections are counted below.

For T0,T1, choose the eight complementary representatives

    empty, {0}, {1}, {2}, {3}, {0,1}, {0,2}, {0,3}.

For T2, omit vertex 2 and select arbitrary subsets of {0,1,3,4}, giving sixteen representatives. For T3 omit vertex 4, selecting arbitrary subsets of {0,1,2,3}. For T4 omit vertex 4, selecting arbitrary subsets of {0,1,2,3,5}, giving thirty-two representatives. These choices include all class assignments through (1), including the disconnected T2 component.

### T0: exact orientation formula and attained maximum

Write

    alpha = par(q & 75),     beta = par(q & 51),
    h = 1 XOR par(q & 85),   k = par(q & 45).

The cuts {0},{1},{0,1} are balanced four-sets with parities alpha,beta,alpha XOR beta. The cuts {2},{3} are independent triples. The remaining cuts {0,2},{0,3} have five frequencies. Their unique balanced four-subsets have masks 85 and 45, with base selected-endpoint parities one and zero, respectively. Thus their ranges are 4-h and 4-k by (2). Since 85 XOR 45=120=75 XOR 51,

    h XOR k = 1 XOR alpha XOR beta.

Writing D=alpha+beta+(alpha XOR beta) as an integer, the full range sum is 26-2D-h-k, and

    A_3(T0,q) = (82-2D-h-k)/16.                             (3)

If alpha=beta=0 this is 81/16. For a nonzero syndrome, D=2. If alpha=beta=1, h+k=1 and the score is 77/16. For syndromes 01 or 10, h=k and the score is either 39/8 or 19/4. The largest is 39/8, attained by q=16: alpha=0,beta=1,h=k=0. This proves the exact maximum and accounts for score variation within a syndrome.

### T1 and T2: exact score 75/16 for every nonsharp orientation

For T1, {1},{3},{0,2} are the three balanced four-cuts; {2} is a one-frequency cut. The other three cuts have five frequencies, all including frequency 3. Removing frequency 3 yields respectively the balanced cuts {0,2}, the complement of {3}, and the complement of {1}, with the same endpoint parities. Therefore the three five-cut ranges sum to 12 minus the number of odd balanced cuts. For any nonzero syndrome that number is two, so the full range sum is 8+1+10=19, giving A_3=(56+19)/16=75/16.

For T2, the triangle on {0,1,4} has three doubled-edge four-cuts and is disjoint from the frequency-3 edge on {2,3}. The sixteen representatives yield two empty cuts, two one-frequency cuts, six four-cuts, and six five-cuts. Each triangle cut occurs twice in each of the last two categories. Its four-range is 4-2p, while adding the disjoint frequency-3 edge gives five-range 4-p by (2). A nonzero syndrome has two odd triangle cuts. Hence the six four-ranges total sixteen, the six five-ranges total twenty, and the singleton ranges total two. The full sum is 38, giving A_3=(112+38)/32=75/16. The swap mask q=1 has nonzero syndrome for both T1 and T2 and attains these exact values.

### T3: exact score 77/16 for every nonsharp orientation

Of its sixteen representatives, one is empty and seven nonempty even subsets of {0,1,2,3} give all seven balanced four-cuts. Among the eight odd subsets, {1},{2},{3} have two-frequency cuts, {0},{0,1,2},{0,1,3},{0,2,3} have unbalanced four-frequency cuts, and {1,2,3} has a six-frequency cut. Their exact range total is 3*2+4*3+4=22. Nonzero balanced parity gives the other total twenty. Thus A_3=(112+42)/32=77/16, attained for example by q=1.

### T4: exact syndrome formula and attained maximum

Let a,b,c,d,e indicate selected vertices 0,1,2,3,5, with vertex 4 omitted. The seven crossing indicators are

    (a+b, a+c, a+d, a, b, c, e) over F_2.

Balancedness means d=e and a+b+c+e=0. The eight balanced selections consist of the empty cut and seven four-cuts. Define the actual balanced parities

    alpha = 1 XOR par(q & 75),
    beta  = par(q & 45),
    gamma = par(q & 30).

These correspond respectively to the selected sets {0,3,5},{0,2},{0,1}. For a nonzero syndrome the balanced ranges total twenty.

The cut-size inventory for all thirty-two representatives is

| Crossing size | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Number | 1 | 2 | 3 | 8 | 11 | 6 | 1 |

Indeed the crossing size is 2b+2c+d+e for a=0 and 4-d+e for a=1. Seven of the eleven four-cuts are balanced and the other four have range three. All eight triples are independent: four have sets {1,3,5},{1,5,7},{2,3,6},{2,6,7}; the other four have {4,r,s} with r in {1,5} and s in {2,6}. Each triple has nonzero XOR, proving independence. The two one-cuts, three two-cuts, eight triples, four unbalanced four-cuts, and one six-cut consequently total 2+6+24+12+4=48 in range.

The six five-cuts have unique balanced four-subsets whose parities, including multiplicity, are

    beta XOR gamma, beta XOR gamma,
    alpha, beta, gamma, alpha XOR beta XOR gamma.           (4)

For an explicit check, two five-cuts have a=0,b=c=1,d+e=1 and reduce to the balanced cut {1,2}. The other four have a=1,d=0,e=1 and arbitrary b,c. When b=c, removing frequency 3 gives the balanced subsets with indicators d=e=1; when b differs from c, removing frequency 7 gives the balanced subsets with d=e=0. Their parities are exactly the last four entries of (4). The selected constants on each retained four-subset agree with the stated balanced class cut.

Interpret bits as integers in

    w = 2(beta XOR gamma) + alpha + beta + gamma
        + (alpha XOR beta XOR gamma).

By (2), the six five-ranges total 24-w. Thus for every nonzero syndrome

    A_3(T4,q) = (316-w)/64.                                 (5)

The values are

| Actual syndrome (alpha,beta,gamma) | A_3 |
|---|---:|
| 011 or 100 | 157/32 |
| 001,010,101,110,111 | 39/8 |

For the zero syndrome the balanced range sum is twenty-eight and w=0, giving 81/16. The literal base orientation q=0 has actual syndrome 100, so attains the nonsharp maximum 157/32. This completes the proof for all five graph types.

Invertible frequency transport permutes the rows, and class renaming permutes assignments. Both preserve these calculations. The graph types are distinct by class count, degree multiset, or connectedness. No partition with a graph outside all five orbits is claimed to have one of these stronger bounds.

## 2. Stronger sufficient global criterion

Let pi satisfy all separated and all fifteen nonsharp hypotheses in S-0001. Let n_i count the restrictions with transported T_i graph type. Then

    A_4(pi) <= 345/32
               - [5n_0+11(n_1+n_2)+7n_3+4n_4]/224.         (6)

In particular the target A_4(pi)<=171/16 follows whenever

    5n_0+11(n_1+n_2)+7n_3+4n_4 >= 21.                      (7)

Six restrictions of any template graph type suffice; two restrictions of type T1 or T2 suffice. Five template restrictions also suffice unless all five have type T4.

Proof: every frequency belongs to seven rank-three hyperplanes. For any fixed global class assignment, its global score function is one seventh of the sum of its restricted local score functions, evaluated at the corresponding row functionals. Therefore max of the global score is at most one seventh of the sum of local maxima. Expectations preserve this inequality, and each restriction uses precisely the uniform marginal bits of its surviving global classes. No independence between restrictions is invoked. Thus A_4<=(1/7)sum_H A_3(pi|H).

Use the admitted external numerical nonsharp theorem A_3<=161/32 on all remaining graph types. The exact bounds in Section 1 improve it by 5/32,11/32,11/32,7/32,4/32 on T0 through T4, respectively. Substitution proves (6). The improvement required from 345/32 to 171/16 is 3/32, corresponding to weight twenty-one in (7).

This remains a sufficient special-case theorem. Its unresolved complement has weighted count at most twenty, hence at most five template restrictions and at most one T1/T2 restriction. It includes partitions with no template-graph restrictions at all.

## 3. Fully compatible coincident-defect obstruction

The obstruction in v1 is retained and summarized self-containedly here. On frequencies 1 through 11 use ordered endpoint classes

    (10,01,23,02,12,13,03,02,12,13,03).

At each frequency 12 through 15 use two fresh singleton classes, all eight distinct from one another and from 0,1,2,3. This is a specified twelve-class all-separated global partition.

Let L=span{1,2}, H=span{1,2,4}, K=span{1,2,8}. The H and K restrictions have the same four global classes and are T0 with only frequency 1 swapped, transported by 4 to 8 for K. Both have exact score 77/16 by (3), hence are nonsharp. The third hyperplane through L contains all four frequencies 12 through 15 and has at least eight classes. Every other hyperplane meets 12+L in two frequencies, giving four singleton classes. If r is its sole nonzero frequency in L, its two frequencies in 4+L differ by r. For r=1 their edges are 02,12 or 13,03; for r=2 they are 02,13 or 12,03; for r=3 they are 02,03 or 12,13. Every such pair uses at least three base classes. These other restrictions therefore have at least seven classes and are outside the sharp catalog. This proves all fifteen nonsharp hypotheses.

The local event selecting exactly {0} or its complement {1,2,3} is the same event for H and K, since they use the same global classes. This balanced cut is odd in both restrictions. Hence

    E_H=E_K,  P(E_H)=P(E_K)=P(E_H intersect E_K)=1/8.

The only other odd balanced-cut pair is {1} and its complement. The complete events B_H,B_K of all odd balanced selections consequently also coincide, with probability and intersection probability 1/4. All absent singleton bits are free.

This refutes the precise auxiliary assertion that distinct restrictions of the required kind must have independent defect events, or must satisfy a strict intersection bound below the smaller marginal, or must gain positive union probability merely from being distinct. It does so inside the full all-fifteen-nonsharp target class, with exact labelled overlaps and shared global bits. It does not refute the summed-expectation inequality underlying (6), or the target itself.

Minimality limits: two restrictions are necessary for a pairwise-overlap obstruction; ambient rank four is the smallest permitting distinct rank-three linear hyperplanes; and four local classes are the smallest count among the catalog-template graphs. No minimality of the twelve global classes, or of any global score, is claimed. No global score for this construction has been computed or asserted. No smaller obstruction to the exact local theorem is known, and its proof is universal within its stated five graph types.

## 4. Registered finite corroboration

Before execution, the source, plan, explicit timeout runner, runtime estimate, complexity estimate, log, and output names were supplied to root. Root explicitly confirmed registration of the exact run before it was executed. The only mathematical execution was

    python3 EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_runner_v1.py

The runner imposed a thirty-second subprocess timeout and saved the named log. The run completed in approximately 0.6 seconds with exit code zero. It covered all 640 pairs of template type and orientation, all 2^C class assignments, and all eight local rows, using integer sums and exact fractions. For every case it checked that the direct sum of maxima equals the complete complementary-range formula. No extra run was made.

Source and runner:

* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_v1.py`.
* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_runner_v1.py`.
* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_plan_v1.md`.

Produced evidence:

* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_certificate_v1.json`: every cut's frequencies, XOR, endpoint parity, and row range, and every orientation's exact score.
* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_summary_v1.json`: exact score multiplicities within each actual balanced-parity syndrome.
* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_run_v1.log`: captured summary, completion statement, and exit status.

The summary and log were read and agree with all exact formulas in Section 1. The full certificate was generated but not manually opened. This is same-author finite corroboration, with candidate status; no independent verifier or cross-family audit has run. The complete analytical proof above does not replace arbitrary global objects by the finite template family.

## 5. Exact gap and decisive next test

The quantitative local loss is now established exactly for every template graph. Its overlap events can nevertheless coincide even in a fully admissible global partition. The remaining global gap is all compatible none-sharp families satisfying weighted template count at most twenty. A proof must handle their at least ten graph-outside-template restrictions, and must obtain either sufficient extra local deficits or enough slack between the maximum of a sum and the sum of maxima. No universal lower bound on the weighted template count is asserted.

The next decisive test is to characterize the highest-scoring graph-outside-template restrictions together with their exact labelled rank-two overlap equivalence relations, then prove or refute their ability to coexist across the at least ten uncovered planes. Any theorem claiming incompatibility must concern these complete labelled relations and produce either a definite forbidden configuration or a quantitative deficit. A defect-event independence shortcut cannot be retried without a new hypothesis excluding the explicit construction above. Any further executable exploration requires a new advance source/plan/timeout/output registration. This is substantive W2 progress but no closing verdict on the family or target.

## 6. Dependencies, actual inputs, and exact output versions

S-0001 supplies the definitions, templates and literal catalog. SRC-CATALOG retains only its inherited promoted status from pinned P-0001. The balanced-parity quotient and sharpness characterization are candidate dependencies from W1R2 v2. The new range lemmas, exact formulas, bounds and overlap construction remain candidate. Section 2 explicitly also uses the admitted external numerical nonsharp rank-three theorem 161/32, not a newly verified theorem. No new claim is assigned a stronger label than its premises.

Actual imported mathematical inputs, and no others:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/LOCAL_STRUCTURE/SEARCH_BRIEF_W2_v1.md` — LOCAL_STRUCTURE-W2-0001.
3. `ROUTES/LOCAL_STRUCTURE/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/LOCAL_STRUCTURE/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/LOCAL_STRUCTURE/BASELINE_PROVED_P0001.md` — P-0001.
6. `ROUTES/LOCAL_STRUCTURE/KILL_BRIEF_v1.md` — KB-0001.
7. `ROUTES/LOCAL_STRUCTURE/KILL_DELIVERABLE_v1.md` — KD-LS-0001-v1, candidate.
8. `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W1R2_v1.md` — candidate.
9. `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W1R2_v2.md` — candidate.

Administrative root assignment and registration confirmation are additional inputs. Personally created W2 work, source/runner/plan, and the generated summary/log are also actual inputs to this extension. No sibling route, root registry, current baseline, source archive, CANDIDATES, AUDITS, external source, agent conversation, or subagent was accessed. No web search was made.

Exact route output versions:

* `ROUTES/LOCAL_STRUCTURE/INPUT_MANIFEST_W2_v1.md` — immediate input manifest.
* `ROUTES/LOCAL_STRUCTURE/WORKING_W2_v1.md` — candidate working draft with early saved range lemma.
* `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W2_v1.md` — frozen first complete paper upper bounds and overlap construction, before execution.
* `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W2_v2.md` — this frozen extension with exact maxima, full paper proof, stronger global condition, and registered corroboration.

The six exact evidence paths are listed in Section 4. No frozen mathematical deliverable was overwritten. Any later correction requires v3 or higher. Wave credit is for root to assess; no maturity or campaign success is self-awarded.
