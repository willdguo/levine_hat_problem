# INCIDENCE preparatory kill deliverable — KD-INCIDENCE-0001

Output version: `KILL_DELIVERABLE_v1.md`, KD-INCIDENCE-0001.

Scope: preparatory kill check only; no search-wave credit. All new identities and explicit examples below have status **self-audited** only. No new claim is verifier-backed, promoted, or independently audited.

## Exact input manifest

Read in full, and no other mathematical inputs read:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/INCIDENCE/KILL_BRIEF_v1.md` — KB-0001.
3. `ROUTES/INCIDENCE/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/INCIDENCE/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/INCIDENCE/BASELINE_PROVED_P0001.md` — P-0001.

The cited source files named inside these inputs were not opened. No sibling route, root registry, external source, inherited mathematical conversation, or prior campaign result was consulted. The current working directory was confirmed. No subagent was used and no mathematical computation was executed; the calculations below are paper derivations. Consequently there is no computation plan, runtime log, or computational evidence to register. Root received progress notices; its subsequent instruction to freeze this check added no mathematical premise.

## Version-bound verdict

For **KB-0001 against S-0001 and the three baseline versions above**, the full expected-deficit/incidence mechanism is **inconclusive**, not closed or refuted. Its proposed combined inequality is exactly equivalent to the missing target after an elementary identity. That identifies the quantitative proof obligation; it supplies neither a proof nor evidence against the target.

A stronger, tempting claim that every class-bit assignment forces a positive mismatch between the fifteen local maxima is **false**, including for a fully specified admissible none-sharp partition and a nonconstant score function. This kills that uniform statewise strengthening only. It does not kill a valid expected inequality or an inequality that explicitly allows zero-loss assignments.

## Exact slack identity and proof obligation

Fix an admissible partition pi. For a global assignment e to its original classes, let

    S_e(x) = sum_(a != 0, b) e_(c(a,b)) L_(a,b)(x),
    S_(H,e)(x) = sum_(a in H minus {0}, b) e_(c(a,b)) L_(a,b)(x).

The local maximum over the eight rows of H's dual equals the maximum of S_(H,e)(x) over the sixteen global rows: every linear functional on H extends to the ambient four-dimensional space. No local class is split or merged, and all fifteen local functions use the same original assignment e.

Every nonzero frequency belongs to exactly seven H_z: the nonzero z orthogonal to it number 2^3-1. Therefore, for every x and e,

    sum_H S_(H,e)(x) = 7 S_e(x).

Define the nonnegative statewise mismatch

    Delta_pi(e) = sum_H max_x S_(H,e)(x) - 7 max_x S_e(x) >= 0.

The inequality follows by evaluating every local function at a global maximizing row. Expectations are taken over original global class bits. The marginal on the surviving classes of each H is the required collection of independent fair bits, even though different restrictions are not independent. Thus

    E Delta_pi = sum_H A_3(pi|H) - 7 A_4(pi).                    (1)

Use explicitly the **admitted external rank-three gap theorem**, reported in P-0001: each nonsharp restriction has A_3 <= 161/32. Put

    d_H = 161/32 - A_3(pi|H) >= 0,
    D_pi = sum_H d_H.

Then, exactly,

    E Delta_pi + D_pi = 2415/32 - 7 A_4(pi).                  (2)

Since 7*(171/16) = 2394/32, the required condition is

    E Delta_pi + D_pi >= 21/32.                              (3)

Equation (2) proves that (3), universally quantified over the target family, is equivalent to the target itself. A lemma merely asserting (3) leaves the entire quantitative gap open. The gap theorem and nonnegativity alone give 7 A_4 <= 2415/32, hence A_4 <= 345/32; the missing global improvement is 3/32.

If D_pi >= 21/32, nonnegativity already suffices. The unresolved incidence test is precisely the region

    D_pi < 21/32, where E Delta_pi >= 21/32 - D_pi is needed. (4)

No assumption of independent local maxima, independent restrictions, or independently selected local class bits is legitimate in this step.

## Concrete obstruction to a positive statewise mismatch bound

Specify pi_single by giving every labelled token its own class:

    c(a,b) = 2*(a-1)+b, for a = 1,...,15 and b in {0,1}.

Here a is the nonzero four-bit frequency label. This partition is all separated. Every restriction has fourteen singleton classes. Every sharp catalog template in S-0001 has at most six classes, and endpoint swaps, frequency permutations, and class-name canonicalization preserve the number of classes. Thus all fifteen restrictions of pi_single are nonsharp under the fixed literal catalog.

Take e with only the class of token (1,0) active. The global score is the nonconstant function L_(1,0)(x), with maximum one. Exactly seven H contain frequency 1; their local maxima are one. The remaining eight local functions vanish. Consequently

    Delta_pi_single(e) = 7 - 7*1 = 0.

Every global row satisfying L_(1,0)(x)=1 simultaneously maximizes all fifteen restrictions. This assignment has positive probability 2^(-30), and the same argument applies to any one active token. Also the all-zero and all-one class assignments give zero mismatch for every partition.

Thus each of the following would be false:

- Delta_pi(e) >= 21/32 for every admissible pi and every e.
- Every nonconstant state in a none-sharp partition forces incompatible local maximizing rows.
- None-sharpness by itself forbids a common maximizing row in every state.

This example does **not** refute (3), nor a statewise claim including a separately proved local-deficit term. No value of D_pi_single is asserted or needed.

## Smallest possible class-count check

Specify the two-class partition pi_b by c(a,b)=b for every nonzero a. It is all separated. In rank r, assignment (e_0,e_1)=(0,0) gives maximum zero; (1,0) gives maximum 2^(r-1); (0,1) gives maximum 2^r-1, attained at the zero row; and (1,1) gives the constant 2^r-1. These facts use all rows, including zero.

It follows that

    A_4(pi_b) = (0 + 8 + 15 + 15)/4 = 19/2,
    A_3(pi_b|H) = (0 + 4 + 7 + 7)/4 = 9/2 for every H.

Every local score is strictly below 81/16, so the partition satisfies every nonsharp hypothesis. In state (1,0), the mismatch is 15*4 - 7*8 = 4; in the other three states it is zero. Hence

    E Delta_pi_b = 1,
    D_pi_b = 15*(161/32 - 9/2) = 255/32,
    E Delta_pi_b + D_pi_b = 287/32.

The right side of (2) gives the same 2415/32 - 7*(19/2) = 287/32. This checks the incidence multiplicity, the averaging direction, the treatment of the zero row, and the exact normalization on the smallest possible class count. It lies far outside the unresolved region (4), so it supplies no near-extremal evidence.

## Decisive next quantitative test

Any next incidence assignment should state a concrete quantitative certificate for (4), with a specified mechanism controlling the probability and size of incompatible states under the **shared global class bits**. It should first be tested on admissible partitions with D_pi < 21/32: examples with D_pi already at least 21/32 cannot validate the missing mechanism. A claimed positive contribution in every nonconstant state must be rejected by pi_single above.

A useful preliminary, falsifiable simplification to test is the stronger expectation-only assertion E Delta_pi >= 21/32 throughout the target family. A single exact admissible counterexample would kill that simplification while leaving (3) open; a universal proof would settle the target using (2). Neither outcome is established here. If that simplification fails, a materially different certificate must retain the actual D_pi and prove (4), rather than restating it as a compatibility lemma without quantitative evidence.

No finite enumeration or search is authorized or executed by this deliverable. Before any such next test, a named versioned source and plan with runtime estimate, timeout, logs, output locations, and root registration are required by KB-0001.

## Completion and audit limits

The requested preparatory check is complete at KD-INCIDENCE-0001. The exact target remains unresolved. There is no route-closing obstruction, no target counterexample, no wave credit, and no new promotion. Cross-family independent review has not run.
