# LOCAL_STRUCTURE independent W2 deliverable — v1

Frozen candidate proof and exact obstruction. Response to LOCAL_STRUCTURE-W2-0001. All new claims have status **candidate**, with paper self-check only. The full S-0001 target remains unresolved; no maturity, promotion, verifier, or independent audit is claimed.

## 1. New quantitative lemma

Let rho be a separated rank-three partition whose unordered frequency-labelled class graph is in the transported graph orbit of one of the five templates in S-0001. If rho is nonsharp, then the following upper bounds hold for every orientation:

| Graph type | Class count | Upper bound for A_3 |
|---|---:|---:|
| T0 | 4 | 39/8 |
| T1 | 4 | 77/16 |
| T2 | 5 | 77/16 |
| T3 | 5 | 77/16 |
| T4 | 6 | 79/16 |

These are proved upper bounds; attainability and whether the T0 bound can be improved are not asserted in this version. In particular every nonsharp catalog-template graph satisfies A_3<=79/16, strictly stronger than the admitted external nonsharp bound 161/32.

### Range facts, including all class selections

For a selected subset S of the C classes, let f_S(x) be its local score and R(S)=max_x f_S(x)-min_x f_S(x). Complementary selections satisfy f_(S^c)=7-f_S. Therefore, for any complete set Q of complementary-pair representatives,

    A_3(rho) = [7*2^(C-1) + sum_(S in Q) R(S)] / 2^C.       (1)

No class selection is omitted by this identity. Internal cut edges add constants and do not affect R; only the selected affine endpoints on the cut delta S matter.

For any two distinct rows x,y, precisely four nonzero frequencies have a dot (x+y)=1. A selected class union changes its contribution by at most one at each such frequency, and by zero elsewhere. Hence

    R(S) <= 4                                                   (2)

for every S, regardless of the number of crossing edges or their constants. This bound prevents uncounted gains at larger cuts from overwhelming the balanced-cut losses.

The following further range facts follow from the affine evaluation map on the crossing frequencies:

* An empty cut has range zero; one or two distinct frequencies have range one or two.
* Three independent frequencies have range three. Three dependent distinct frequencies have one parity relation and range two for either endpoint parity.
* Four distinct frequencies with XOR zero form a rank-three circuit. Their range is four for even selected-endpoint parity and two for odd parity.
* Four distinct frequencies with nonzero XOR have a unique dependent triple and a fourth frequency outside its span. Their range is three for every choice of constants. To see existence of that triple, if no triple were dependent then any three would be a basis, and the fourth vector could neither be a basis vector nor a sum of two basis vectors. It would have to be their sum, contradicting nonzero total XOR. Uniqueness follows because two different dependent triples among four distinct vectors would share two vectors and hence have the same third vector. The fourth independent affine bit adds range one to the triple's range two.

The W1R2 v2 candidate lemma establishes that endpoint parity on balanced class cuts is linear modulo component indicators. For T0,T1,T2 that quotient has dimension two; its three nonzero cuts all have four frequencies. For T3,T4 it has dimension three; its seven nonzero cuts all have four frequencies. Their cut inventories are also checked below. By the same W1R2 lemma and SRC-CATALOG, nonsharpness on these graph types means this linear functional is nonzero. It therefore takes value one on exactly two, respectively four, nonzero quotient cuts. Thus the total range of the three balanced cuts is 4+2+2=8, and that of seven balanced cuts is 3*4+4*2=20. Multiplicities from disconnected components are retained separately below.

### Complete cut accounting for T0 and T1

For either four-class template use Q consisting of the empty set, the four singleton sets, and {0,1},{0,2},{0,3}. This is a complete set of eight complementary representatives.

For T0, {0},{1},{0,1} are the three balanced four-frequency cuts. The cuts {2},{3} are independent triples, with ranges three each. The cuts {0,2},{0,3} have five frequencies each and range at most four by (2). Consequently sum_Q R<=8+6+8=22. Equation (1) gives A_3<=(56+22)/16=39/8.

For T1, {1},{3},{0,2} are the three balanced four-frequency cuts. The cut {2} has one frequency. The cuts {0},{0,1},{0,3} have five frequencies each, hence range at most four. Consequently sum_Q R<=8+1+12=21 and A_3<=(56+21)/16=77/16.

### Complete cut accounting for T2

The graph components are the doubled-edge triangle on {0,1,4} and the single frequency-3 edge on {2,3}. Choose Q by omitting vertex 2 and allowing arbitrary selections of {0,1,4,3}; there are sixteen representatives. With vertex 3 omitted, the empty/full triangle selections give two empty cuts and the six remaining selections give the triangle's three balanced four-frequency cuts, each twice. With vertex 3 selected, the corresponding cuts have respectively one or five frequencies.

A nonzero balanced parity makes two of the three triangle cuts odd, so the six four-frequency cuts contribute 2*(4+2+2)=16. The two single-frequency cuts contribute two. The six five-frequency cuts contribute at most 24 by (2). Thus sum_Q R<=16+2+24=42 and A_3<=(112+42)/32=77/16. This explicitly includes both independent choices on the disconnected edge rather than removing or identifying that component.

### Complete cut accounting for T3

Choose Q by omitting vertex 4 and selecting arbitrary subsets of {0,1,2,3}. The empty subset has empty cut. The seven nonempty even subsets are precisely the balanced subsets: the six pairs and the four-element set. Each cut has four frequencies. They contribute 20 under nonzero parity.

Among the eight odd subsets, {1},{2},{3} have two-frequency cuts; {0},{0,1,2},{0,1,3},{0,2,3} have unbalanced four-frequency cuts; and {1,2,3} has a six-frequency cut. The exact range facts and (2) therefore bound their sum by 3*2+4*3+4=22. Hence sum_Q R<=42 and A_3<=77/16.

### Complete cut accounting for T4

Choose Q by omitting vertex 4. Write a,b,c,d,e for the selection indicators of vertices 0,1,2,3,5. The crossing indicators at frequencies 1 through 7 are

    (a+b, a+c, a+d, a, b, c, e),                           (3)

where these sums are modulo two. The cut is balanced precisely when d=e and a+b+c+e=0. These eight choices comprise the empty cut and seven four-frequency cuts. For a nonzero parity functional their total range is 20.

For full accounting, the number m of crossing frequencies is 2b+2c+d+e when a=0 and 4-d+e when a=1, with these expressions interpreted as ordinary integers. The resulting inventory over all 32 choices is

| m | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Number | 1 | 2 | 3 | 8 | 11 | 6 | 1 |

Seven of the eleven four-frequency cuts are the nonempty balanced cuts. The other four have range three. Every triple has range at most three, which suffices here without an independence assumption. The remaining 24 nonbalanced cuts therefore have total range at most

    2*1 + 3*2 + 8*3 + 4*3 + 6*4 + 1*4 = 72.

Thus sum_Q R<=20+72=92 and A_3<=(224+92)/64=79/16. Every one of 64 class assignments is included through (1).

### Transport and scope

Invertible linear frequency transport permutes the eight local rows and preserves cut size, frequency XOR, affine endpoint constants, and score. Class renaming permutes class assignments. Thus the proof covers every transported graph realization. The five graph types cannot be confused by graph isomorphisms: their class counts, degree multisets, or connectedness distinguish them. The result does not assume that every restriction has a template graph, and it does not assign independent bits to restrictions.

## 2. A new sufficient structural condition for the global target

Let pi satisfy the full separated and none-sharp hypotheses of S-0001. Let n_i be the number of its fifteen restrictions whose frequency-labelled unordered graph is a transported T_i graph. The graph types are disjoint. If

    5 n_0 + 7(n_1+n_2+n_3) + 3 n_4 >= 21,                  (4)

then A_4(pi)<=171/16. In particular this holds whenever at least seven restrictions have any catalog-template graph, or whenever at least three restrictions have type T1,T2,or T3.

Proof: every nonzero frequency belongs to exactly seven rank-three hyperplanes. For every fixed global class assignment, summing its local score functions and then dividing by seven reproduces its global score function. Taking maxima gives at most one seventh of the sum of the local maxima; taking expectation uses the uniform marginal bits on the surviving original classes, without independence among planes. Thus

    A_4(pi) <= (1/7) sum_H A_3(pi|H).                       (5)

For the graph-outside-template restrictions use the admitted external numerical theorem A_3<=161/32, explicitly as an assumption. The bounds above improve that value by at least 5/32,7/32,7/32,7/32,3/32 in types T0 through T4. Substituting in (5) gives

    A_4(pi) <= 345/32 - [5n_0+7(n_1+n_2+n_3)+3n_4]/224.

Condition (4) subtracts at least 3/32, proving the claim. This is a sufficient special-case result, not a proof of the universal target.

## 3. Exact obstruction to compulsory diversification of defect events

Here is an all-separated, all-fifteen-nonsharp rank-four partition for which two different template restrictions have identical defect events, including their complete unions of odd balanced-cut assignments.

Use low-bit-first frequencies 1 through 15. At frequencies 1 through 11, give the ordered endpoint classes

    (10,01,23,02,12,13,03,02,12,13,03).                     (6)

At each a in {12,13,14,15}, assign (a,0) and (a,1) to two new singleton classes u_a and v_a, all eight distinct and different from 0,1,2,3. This specifies all thirty tokens and twelve nonempty classes, with separation at every frequency.

Let L=span{1,2}, H=span{1,2,4}, and K=span{1,2,8}. Their restrictions both equal T0 with only the frequency-1 endpoints swapped, after the map 4 to 8 for K. They use exactly the same four global classes and agree on every labelled token in their six-token overlap. Each is nonsharp by its nonzero balanced parity, and by Section 1 has score below 81/16.

Every other rank-three hyperplane J is nonsharp as well. If J contains L, it is the third hyperplane span{1,2,12}, and contains all four singleton-edge frequencies 12 through 15, so it has at least eight classes. If J does not contain L, it intersects the affine set 12+L in exactly two frequencies, contributing four singleton classes. Let r be the sole nonzero element of J intersect L. The two frequencies in J intersect (4+L) differ by r. If r=1 their endpoint pairs are either 02 and 12, or 13 and 03, and together use three base classes. If r=2 they are either 02 and 13, or 12 and 03, and use four. If r=3 they are either 02 and 03, or 12 and 13, and use three. Thus J has at least three base classes plus four singleton classes, hence at least seven classes. Since all catalog templates have at most six classes, every such restriction is nonsharp by SRC-CATALOG. This checks all fifteen hypotheses.

For the balanced cut selecting exactly class {0}, both H and K have odd endpoint parity. Let E_H and E_K denote the events that the selected surviving class set is {0} or its complement {1,2,3}. Because the two restrictions use the same global classes,

    E_H = E_K,
    P(E_H) = P(E_K) = P(E_H intersect E_K) = 1/8.            (7)

The other odd balanced cut is {1}, with its complementary assignment. Consequently the events B_H and B_K that the assignment is any odd balanced cut satisfy

    B_H = B_K,
    P(B_H) = P(B_K) = P(B_H intersect B_K) = 1/4.            (8)

The singleton classes absent from H and K remain unrestricted. This is an exact obstruction to the precise auxiliary assertions that such distinct restrictions' defect events must be independent, must satisfy P(E_H intersect E_K)<min(P(E_H),P(E_K)), or must gain positive union probability from their distinction. It likewise refutes those assertions for the complete defect unions B_H,B_K. It does not refute the expectation-of-sum inequality (5), which never needs event independence, and it does not refute S-0001.

## 4. Exact remaining gap, minimality limits, and next decisive test

The sufficient score criterion (4) leaves the cases with weighted template count at most twenty. In particular there can be at most six template-graph restrictions in any still-uncovered partition. Restrictions outside all template-graph orbits remain an essential gap, including partitions with none of these graph types. No universal lower bound on the template count is asserted. No pointwise gain from coincident defect events is asserted.

The explicit overlap obstruction uses two restrictions, the smallest possible number for a nontrivial pairwise-overlap claim; ambient rank four is the smallest rank allowing two distinct rank-three linear hyperplanes; and four local classes are the smallest count permitted by any catalog-template graph. No minimality of its twelve global classes, number of outside-template restrictions, or global score is claimed. No global score was computed or asserted. The new local upper bounds have complete paper proofs but no counterexample-minimality or attainability claim in this version.

The decisive next test is to classify the largest possible A_3 values of graph-outside-template restrictions together with their labelled rank-two overlap data, restricted to global families whose weighted template count is at most twenty. A viable next theorem must either force enough total extra local deficit to reach 21/32, or force a quantitative slack in (5) using the same global class bits. Pairwise defect-event independence is already ruled out by (6)–(8); retrying it without a materially stronger hypothesis would repeat a killed shortcut. The full LOCAL_STRUCTURE family remains viable and unclosed.

## 5. Dependencies, actual inputs, evidence, and outputs

All new statements are candidate. Section 1 depends on the candidate balanced-parity linearity and sharpness characterization in `SEARCH_DELIVERABLE_W1R2_v2.md`, with exact new selection counts and inequalities proved here. SRC-CATALOG has inherited promoted status only as supplied in the pinned baseline. Section 2 explicitly also depends on the admitted external numerical nonsharp rank-three bound; that theorem has not been recomputed or newly audited here. The pair obstruction uses SRC-CATALOG and the displayed construction. No dependency receives a stronger status through this document.

Actual mathematical inputs read, and no others:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/LOCAL_STRUCTURE/SEARCH_BRIEF_W2_v1.md` — LOCAL_STRUCTURE-W2-0001.
3. `ROUTES/LOCAL_STRUCTURE/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/LOCAL_STRUCTURE/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/LOCAL_STRUCTURE/BASELINE_PROVED_P0001.md` — P-0001.
6. `ROUTES/LOCAL_STRUCTURE/KILL_BRIEF_v1.md` — KB-0001.
7. `ROUTES/LOCAL_STRUCTURE/KILL_DELIVERABLE_v1.md` — KD-LS-0001-v1, candidate.
8. `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W1R2_v1.md` — candidate.
9. `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W1R2_v2.md` — candidate.

The administrative root assignment is also an input. Only this exact allowlist and personally created W2 files were accessed. No sibling route, root registry, current baselines, source archive, CANDIDATES, AUDITS, external source, conversation, or subagent was read or used.

No executable mathematical computation has run as of freezing v1. A named source, plan, and timeout runner were saved for a proposed finite check of the template scores; explicit root registration was requested and is still awaited. They are not evidence for the paper proof in this version.

Exact created versions:

* `ROUTES/LOCAL_STRUCTURE/INPUT_MANIFEST_W2_v1.md`.
* `ROUTES/LOCAL_STRUCTURE/WORKING_W2_v1.md` — evolving candidate draft.
* `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W2_v1.md` — this frozen deliverable.
* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_v1.py` — unexecuted proposed source.
* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_plan_v1.md` — proposed plan.
* `EVIDENCE/LOCAL_STRUCTURE/template_scores_w2_runner_v1.py` — unexecuted hard-timeout/log wrapper.

Any correction or mathematical extension of this frozen deliverable must be saved as v2 or later. No wave credit is self-awarded, and no target completion or campaign success is claimed.
