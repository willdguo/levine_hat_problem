# LOCAL_STRUCTURE preparatory kill deliverable — KD-LS-0001-v1

Date: 2026-09-08. Frozen response to KILL_BRIEF_v1.md KB-0001 under STATEMENT.md S-0001.

## Exact input manifest

The complete mathematical input actually read consists of exactly these five files:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/LOCAL_STRUCTURE/KILL_BRIEF_v1.md` — KB-0001.
3. `ROUTES/LOCAL_STRUCTURE/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/LOCAL_STRUCTURE/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/LOCAL_STRUCTURE/BASELINE_PROVED_P0001.md` — P-0001.

No other mathematical files, live routes, registry, external sources, inherited search results, or computational outputs were read. Administrative root messages requested status and freezing this deliverable. No subagents and no mathematical computation programs were used. The calculations below are paper derivations; there is no runtime, log, or computational evidence claim. This is preparatory work and earns no search-wave credit.

## Version-bound verdict

**Full KB-0001 mechanism: INCONCLUSIVE.** The proposed use of the *literal*, oriented forbidden sharp patterns to derive a decomposition has not been refuted. No theorem implying the target has been proved, and the LOCAL_STRUCTURE family must not be closed on this evidence.

**Specific tempting strengthening: false, with the candidate counterexample below.** Forgetting which endpoint token has constant term 0 and which has constant term 1 loses enough information that even the truth of the global none-sharp hypothesis cannot be recovered from the frequency-labeled class multigraph. The counterexample refutes the assertion that this hypothesis depends only on those unordered edges. It does not refute a graph-only upper bound that happens to hold for both examples, and it does not refute the target.

Every new mathematical assertion in this deliverable has status **candidate**. Paper checks are supplied in full, but no verifier-backed, promoted, or independently audited status is claimed.

## 1. Small admissible structures already rule out simple exclusions

In the class multigraph, vertices are global classes and frequency a gives the edge joining the classes of (a,0) and (a,1). Separation excludes loops only; parallel edges are allowed.

The literal catalog templates use respectively 4, 4, 5, 5, and 6 nonempty classes. Endpoint swaps, invertible frequency maps, and class renaming preserve the number of classes. Consequently any all-separated partition using at most three global classes is none-sharp: a restriction uses at most those three classes and cannot belong to the catalog. This uses the admitted SRC-CATALOG identification in S-0001, not the external numerical rank-three gap theorem.

Examples in dimension four:

- Put every (a,0) in class 0 and every (a,1) in class 1. This has two vertices of degree 15 and fifteen parallel edges, yet every restriction is nonsharp. Its exact score is (0+8+15+15)/4 = 19/2: when only class 0 is selected the maximum is 8, when only class 1 is selected the zero row gives 15, and selecting both classes gives the constant score 15.
- Put the two endpoints at frequency 1 in classes 0,1; at frequency 2 in classes 1,2; and at every other frequency in classes 2,0, always in that displayed b=0,b=1 order. This is separated, connected, contains a triangle and parallel edges, and is none-sharp because it has only three classes.
- The all-singleton partition has 30 global classes and every restriction has 14 classes, so it too is none-sharp. Its class graph is a disjoint union of fifteen edges.

Thus none-sharpness alone cannot force simplicity, acyclicity, small degree, connectedness, or a global class-count bound below 30. These examples do not exclude more flexible decompositions.

## 2. Exact rank-three obstruction to forgetting endpoint orientation

Use low-bit-first frequency labels 1,...,7. Define rho_0 by the ordered endpoint classes

    rho_0 = (01,01,23,02,12,13,03).

Define rho_1 by swapping only the endpoints at frequency 1:

    rho_1 = (10,01,23,02,12,13,03).

Both partitions are separated and use classes 0,1,2,3. Their frequency-labeled unordered endpoint pairs are identical. The first is template T0 with q=0, hence is sharp by S-0001. The following direct calculation proves that the second is nonsharp without assuming that a disallowed template parameter remains disallowed after other catalog symmetries:

    A_3(rho_0) = 81/16,
    A_3(rho_1) = 77/16.

### Complementary selections reduce the calculation to seven ranges

For a selected class set S, write f_S(x) for its contribution at row x. Every complementary token pair contributes 1 when both classes are selected. Therefore

    f_{S^c}(x) = 7 - f_S(x),
    max_x f_S(x) + max_x f_{S^c}(x)
        = 7 + [max_x f_S(x) - min_x f_S(x)].

Pair the sixteen class-bit assignments into eight complementary pairs. The empty/full pair contributes 7. Representatives of the other seven pairs are

    {0}, {1}, {2}, {3}, {0,1}, {0,2}, {0,3}.

If R_S denotes the range of f_S over all eight rows, then

    A_3 = (56 + sum_S R_S)/16.

An edge with both endpoints in S contributes the constant 1; an edge with neither contributes 0. Hence R_S is the range of the sum of the affine forms at the selected endpoints of crossing edges.

| S | Crossing frequencies | R_S for rho_0 | R_S for rho_1 |
|---|---|---:|---:|
| {0} | 1,2,4,7 | 4 | 2 |
| {1} | 1,2,5,6 | 4 | 2 |
| {2} | 3,4,5 | 3 | 3 |
| {3} | 3,6,7 | 3 | 3 |
| {0,1} | 4,5,6,7 | 4 | 4 |
| {0,2} | 1,2,3,5,7 | 3 | 4 |
| {0,3} | 1,2,3,4,6 | 4 | 3 |
| Sum | | 25 | 21 |

Here is a derivation of every row of the table. For {0}, the four frequencies XOR to zero and have rank three. Their selected affine constants have even parity in rho_0, odd parity in rho_1. Thus the four output bits range over all even-parity, respectively all odd-parity, four-bit words. Their possible sums are respectively {0,2,4} and {1,3}. Exactly the same argument applies to {1}; its rho_0 selected constants are (1,1,0,0), also even parity. The three frequencies for {2} are independent, since 3 XOR 4 XOR 5 is nonzero, and similarly the three for {3} are independent. Their three affine output bits therefore attain every binary triple and their sums have range 3. For {0,1}, the crossing frequencies have rank three and XOR to zero, with all selected constants zero; the endpoint swap is internal to this cut, so both partitions have range 4.

For the last two cuts, let t=0 for rho_0 and t=1 for rho_1, and use XOR only inside the displayed bit expressions. For {0,2}, take u,v,w to be the selected crossing-token outputs at frequencies 1,2,5. These affine bits attain all eight triples because those frequencies are independent. The total crossing contribution is

    u + v + (u XOR v XOR t) + w + (1 XOR v XOR w).

When t=0, v=0 gives 1+2u and v=1 gives 2+2w; the minimum is 1 and the maximum 4. When t=1, v=0 gives 2 and v=1 gives 1+2u+2w; the minimum is 1 and the maximum 5. This gives ranges 3 and 4.

For {0,3}, instead choose the independent outputs at frequencies 1,2,4 as u,v,w. The total crossing contribution is

    u + v + (1 XOR u XOR v XOR t) + w + (1 XOR v XOR w).

At t=0 this is the preceding expression with its first XOR complemented, so v=0 gives 2 and v=1 gives 1+2u+2w, of range 4. At t=1, v=0 gives 1+2u and v=1 gives 2+2w, of range 3. Substitution in the complementary-selection formula proves both exact scores. All eight rows, including zero, and all sixteen class selections are included by the affine-rank and complementary-pair arguments.

## 3. Rank-four lift checks every none-sharp hypothesis

Let U be the three-dimensional subspace of frequencies with fourth coordinate zero, namely frequencies 1,...,7. For t in {0,1}, construct pi_t on all thirty rank-four tokens as follows:

- At frequencies 1,...,7 use rho_t with classes 0,1,2,3.
- At each frequency a in {8,...,15}, assign (a,0) and (a,1) to two fresh singleton classes u_a and v_a. All sixteen fresh classes are distinct and are different from 0,1,2,3.

Both pi_t use twenty nonempty classes. Every frequency has different endpoint classes, so both are all separated. Their frequency-labeled class multigraphs are identical; only the b-labels on the frequency-1 edge differ.

The restriction to U is exactly rho_t. Every other three-dimensional hyperplane H intersects U in dimension two, because H and U are distinct codimension-one subspaces of F_2^4. Therefore H contains exactly three nonzero frequencies in U and exactly four frequencies outside U. Those four outside frequencies contribute eight distinct singleton classes to the induced restriction. Restriction neither merges those classes nor splits any surviving class. Thus pi_t restricted to H has at least eight classes and cannot lie in any sharp template orbit, whose class count is at most six.

Consequently pi_0 has exactly one sharp hyperplane restriction, namely U, while pi_1 has none. In particular pi_1 satisfies every literal hypothesis of the remaining target subcase. No A_4 score exceeding 171/16 is asserted or needed for this obstruction. The property that differs between pi_0 and pi_1 is membership in the target subcase, not a claimed violation of its bound.

## 4. Scope and decisive next test

The exact false claim is:

> For an all-separated rank-four partition, whether every induced rank-three restriction is nonsharp depends only on the frequency-labeled unordered endpoint pairs of its class multigraph.

The pair pi_0, pi_1 refutes this claim. It also shows why checking only multigraph shapes against the five templates is insufficient: the literal endpoint-orientation conditions carry essential information, even with the frequency labels retained.

The broad KB-0001 family explicitly allows the literal forbidden patterns and can retain this information. Its next assignment should therefore start by stating a concrete structural lemma, including its dependence on the b-labels, and test it against the two lifted partitions and the two-/three-class examples above. A lemma that asserts a necessary condition for none-sharpness must accept pi_1 and all the low-class examples. A claimed characterization must additionally distinguish pi_0 from pi_1. If the proposed structural conclusion takes the same value on the two lifts, its proof must explain why that conclusion remains useful without characterizing none-sharpness; failure to distinguish the lifts alone would not refute such a necessary condition or universal bound.

No independent-plane assumption is available: global classes 0,1,2,3 retain shared bit identities in every restriction. The allowed source gap A_3<=161/32 for nonsharp restrictions, if used in a later argument, remains an explicitly admitted external theorem; invoking it alone does not close the 3/32 deficit noted in AC-009. A future decomposition must cover every class count, arbitrary parallel edges, disconnected components, and locally disappearing classes. No new decomposition or target-equivalent compatibility lemma is assumed here.

## Output and audit boundary

Exact output version: `ROUTES/LOCAL_STRUCTURE/KILL_DELIVERABLE_v1.md`, KD-LS-0001-v1. This is the only file created by this assignment. The full-family verdict is inconclusive; the orientation-forgetting counterexample and its paper calculations remain candidate evidence pending the campaign's verification and promotion procedures. No cross-family independent review has run.
