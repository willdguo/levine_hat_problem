# ZONOTOPE preparatory kill deliverable — Z-KILL-0001-v1

Date: 2026-09-09. Brief: KB-0001. Fixed statement: S-0001.

## Version-bound verdict

**The broad Fourier/Rademacher-width mechanism is not killed; its ability to prove the target remains inconclusive.** The exact width representation below is valid. A specific tempting shortcut is killed: replacing joint independence of the class signs by fair pairwise-independent signs, even while preserving every coefficient marginal and the complete covariance matrix, does not preserve the desired upper bound. A separate rank-two test also kills either universal direction of monotonicity under admissible class merging.

These are failures of auxiliary shortcuts, not evidence against S-0001. No complete target proof or counterexample is claimed. This is a preparatory check with **no wave credit**. The displayed new identities and counterexamples have status **self-audited**, based on the explicit algebra below; they are not verifier-backed, promoted, or independently audited.

## Exact input manifest

Only these five mathematical files were read:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/ZONOTOPE/KILL_BRIEF_v1.md` — KB-0001.
3. `ROUTES/ZONOTOPE/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/ZONOTOPE/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/ZONOTOPE/BASELINE_PROVED_P0001.md` — P-0001.

No other mathematical file, sibling route, registry, source transcript, external campaign material, or public source was inspected. No subagent was used. There was no mathematical computation, enumeration, solver run, or numerical experiment; file reads and this document write were the only filesystem operations. No computation registration was necessary.

Exact output: `ROUTES/ZONOTOPE/KILL_DELIVERABLE_v1.md`, Z-KILL-0001-v1.

## 1. Exact normalization and the hypothesis that must survive

Put N = 2^d - 1 and chi_a(x) = (-1)^(a dot x). For each original partition class c define

    n_c = number of tokens in c,
    B_(c,a) = 1_{(a,0) in c} - 1_{(a,1) in c},
    q_c(x) = sum_(a != 0) B_(c,a) chi_a(x).

Then the contribution of class c to the unrandomized row is (n_c - q_c(x))/2. With independent fair signs epsilon_c = 2e_c - 1, let

    D_a = sum_c epsilon_c B_(c,a),
    F(x) = sum_a D_a chi_a(x) = sum_c epsilon_c q_c(x).

Because the sum of all token values at each row is N, direct substitution gives

    A_d(pi) = N/2 + (1/4) E max_x F(x).                 (1)

Indeed, the remaining random scalar is (1/4) sum_c n_c epsilon_c and has mean zero; changing every epsilon_c to its negative replaces -F by F without changing the law. This argument retains the zero row and all original class identities.

For an all-separated partition, each column of B has one +1 and one -1, in distinct classes. Thus D_a = epsilon_(c(a,0)) - epsilon_(c(a,1)), and each D_a has probabilities 1/4, 1/2, 1/4 on 2, 0, -2. Different D_a need not be independent. Fourier orthogonality gives

    2^(-d) sum_x F(x) = 0,
    E[2^(-d) sum_x F(x)^2] = sum_a E D_a^2 = 2N.

At d = 4 the exact target width is

    E max_x F(x) <= 51/4,                              (2)

since 171/16 - 15/2 = 51/16. A width bound of 171/16 itself would have the wrong normalization.

No sharp-catalog fact was used to derive (1). Consequently the width representation alone has not incorporated the none-sharp hypothesis. Any eventual proof still has to do so, or prove a genuinely stronger universal theorem.

## 2. Decisive obstruction to a covariance/pairwise-independence relaxation

Consider the genuine all-singleton partition of the thirty tokens. It is all separated. Each induced rank-three partition has fourteen singleton classes, whereas every template in S-0001 has at most six classes. Hence this partition satisfies the none-sharp hypothesis by the literal catalog definition.

Now make an explicitly **inadmissible change in its bit law**. Take independent uniform rows X,Y in F_2^d and assign the token signs

    eta_(a,0) = chi_a(X),
    eta_(a,1) = chi_a(Y).

All 2N signs are fair and pairwise independent. Within one row variable, two distinct nonzero frequencies are linearly independent over F_2; signs belonging to different row variables are independent as well. They are not jointly independent: for distinct nonzero a,b,

    eta_(a,0) eta_(b,0) eta_(a+b,0) = 1.

The resulting counterfeit coefficients

    Dtilde_a = chi_a(X) - chi_a(Y)

have exactly the same individual laws and the same full covariance matrix as the genuine singleton coefficients:

    E Dtilde_a = 0,
    E Dtilde_a Dtilde_b = 2 * 1_{a=b}.

This also preserves every row variance and row covariance. At d = 4 they are respectively 30 and -2 for distinct rows. Nevertheless character orthogonality gives the entire counterfeit process explicitly:

    Ftilde(t)
      = sum_(a != 0) (chi_a(X) - chi_a(Y)) chi_a(t)
      = 2^d (1_{t=X} - 1_{t=Y}).

Its maximum is zero when X = Y and 2^d otherwise. Therefore

    E max_t Ftilde(t) = 2^d - 1 = N.

At d = 4 this is 15 > 51/4. Under normalization (1), the counterfeit score is 45/4 = 180/16, exceeding 171/16 by 9/16.

**Exact killed claim:** fair pairwise-independent token/class signs with the singleton coefficient marginals and covariance are sufficient to guarantee (2) for a none-sharp all-separated partition. This explicit law disproves that claim. Equivalently, a relaxation containing all processes with just those marginals and second-order data cannot establish (2).

This does **not** say that no bound formulated using geometric data can work on the restricted family of genuine independent-sign processes. It says that the independence restriction cannot be dropped by the indicated relaxation or by a covariance-only comparison without an additional justified comparison theorem. The original singleton score has not been replaced or refuted.

Small dimensions locate the same obstruction. At d = 1 the counterfeit width is 1 and agrees with the genuine two-sign model. At d = 3 its counterfeit score is 21/4 = 84/16, already exceeding the admitted rank-three upper bound 81/16. The rank-three comparison uses the admitted external gap theorem recorded in P-0001; the explicit counterfeit calculation itself does not depend on that theorem.

## 3. Small-instance check: class merging has no universal direction

For d = 2, write the three nonzero frequencies as 1,2,3 with 3 = 1+2, and specify a partition by its ordered endpoint classes. Start with

    P = (01,12,23).

This is the three-edge path. For any separated rank-two class graph, let k be the number of edges whose endpoint signs differ, and let p be the probability that all three edges differ. The row character triples are exactly the sign triples with product +1. Consequently

    max_x sum_(a=1)^3 D_a chi_a(x)
      = 2k - 4 * 1_{k=3 and D_1 D_2 D_3 < 0}.

Here E k = 3/2. Global reversal of all class signs pairs the two signs of D_1 D_2 D_3 on the event k = 3, so

    E max F = 3 - 2p,
    A_2 = 9/4 - p/2.                                 (3)

For P, the two alternating sign assignments out of sixteen give p = 1/8 and A_2(P) = 35/16.

* Merging classes 0 and 3 yields `(01,12,20)`, a triangle. It stays separated, cannot have all three edges cut, and has p = 0. Its score is 9/4 > 35/16.
* Merging classes 0 and 2 instead yields `(01,10,02)` after canonical renaming. It stays separated and consists of two parallel edges with one pendant edge. Exactly two of its eight class-sign assignments cut all edges, so p = 1/4. Its score is 17/8 < 35/16.

Thus even a single admissible merge can increase or decrease the score. A merge-based reduction to a small number of classes needs a direction-specific argument for its chosen merge; coarsening by itself supplies no such inequality. These rank-two examples are auxiliary mechanism tests, not instances of the rank-four target or its none-sharp condition.

## 4. Decisive next test and scope of survival

The next version of a proposed direct norm bound should explicitly retain the independent class-sign representation. A concrete first test is whether it retains the fourth-moment identity

    E[D_a D_b D_c D_d]
      = C_ab C_cd + C_ac C_bd + C_ad C_bc
        - 2 sum_j B_(j,a) B_(j,b) B_(j,c) B_(j,d),

where C_ab = sum_j B_(j,a) B_(j,b). This follows by expanding the product of four independent fair signs: only even class multiplicities survive, with the all-equal case corrected from three pairings to one.

For four distinct nonzero frequencies with a+b+c+d = 0, the genuine singleton model has this fourth moment equal to zero. The counterfeit model in section 2 has it equal to two: the all-X and all-Y terms contribute one each, and every mixed term vanishes. This exact test distinguishes the two models without numerical work. Any proposed relaxation that still admits the counterfeit law fails the preparatory test; one that excludes it remains eligible for investigation, without thereby proving that fourth-order information is sufficient.

The surviving problem is to exploit the full class incidence structure and the literal fifteen local nonsharp constraints while controlling the expected maximum. No independence between restrictions, monotonicity under merging, or sharpness information inferred merely from moment data has been established here. There is no basis in this deliverable for closing the full ZONOTOPE route.
