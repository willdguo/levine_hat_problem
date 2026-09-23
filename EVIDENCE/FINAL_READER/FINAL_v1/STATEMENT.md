# Fixed statement — S-0001

Fixed on 2026-09-08 for this entire campaign. Never edit this file to accommodate a result.

## Exact objects

Let F_2={0,1}, with addition and dot products modulo two. For d>=1, Omega_d=(F_2^d\{0}) x F_2 and L_(a,b)(x)=a dot x+b mod 2, evaluated as the integer 0 or 1. A projection pi is precisely an arbitrary set partition of these labelled tokens into C nonempty classes. Each class c receives one independent fair bit e_c, shared by all its tokens. Define

    A_d(pi) = 2^(-C) sum_(e in {0,1}^C) max_(x in F_2^d)
                  sum_(a != 0, b in F_2) e_(c_pi(a,b)) L_(a,b)(x).

Every row, including zero, is included. For d=4 there are thirty distinct tokens, and 1<=C<=30. Let P_4 denote the finite set of all such partitions, and A_4(P_4)=max_(pi in P_4) A_4(pi). This distinguishes the optimum from the value of one partition in the user's notation A_4(Pi).

A partition is all separated if c_pi(a,0)!=c_pi(a,1) for every nonzero a. For every nonzero z in F_2^4, let H_z={a:a dot z=0}. The fifteen H_z are the three-dimensional linear hyperplanes. Restriction pi|H_z intersects classes with (H_z\{0}) x F_2 and deletes empty intersections. It neither splits surviving classes nor merges different global classes. The local score is A_3 under any linear identification H_z with F_2^3.

## Sharpness, fixed literally

A separated rank-three partition is sharp exactly when its A_3 score equals 81/16. Equivalently, by the supplied source's catalog identification, it belongs to the following labelled catalog. Use low-bit-first frequency labels 1,...,7 and token order (1,0),(1,1),...,(7,0),(7,1). The five templates of ordered endpoint classes are

    T0=(01,01,23,02,12,13,03)
    T1=(01,01,02,03,13,13,03)
    T2=(01,01,23,04,14,14,04)
    T3=(01,02,03,04,14,24,34)
    T4=(01,02,03,04,14,24,45).

For q in {0,...,127}, bit a-1 swaps the endpoints at frequency a. With par the parity of set bits and & bitwise AND, allowed q obey par(q&75)=par(q&51)=0 for T0,T1,T2; par(q&75)=par(q&45)=par(q&30)=0 for T3; and par(q&75)=1, par(q&45)=par(q&30)=0 for T4. Apply all GL(3,2) frequency permutations, then canonicalize class names by first appearance in the token scan. The resulting set has 3920 members. This catalog definition is transported to H_z by a linear isomorphism; membership does not depend on that choice.

The phrases none-sharp, zero-sharp, and all restrictions nonsharp mean that none of the fifteen induced rank-three partitions is sharp. They do not mean that each individual class has any separate nonsharp property.

## Exact target and accepted scope

Target status: candidate (unresolved conjecture, not a proof).

For EVERY all-separated partition pi of Omega_4 for which EVERY H_z restriction is nonsharp, prove

    A_4(pi) <= 171/16.

Together with the supplied source's established cases (s_pi<=14, or all separated with at least one sharp restriction), this resolves the universal upper bound A_4(P_4)<=171/16. The full requested conclusion is A_4(P_4)=171/16 and V_2<=57/160; the source's matching lower bound must be explicitly identified or a matching partition established when assembling that conclusion. The user explicitly accepts a proof of the remaining none-sharp all-separated claim as sufficient, using the established source cases.

A complete refutation must give a fully specified partition satisfying all separation and all fifteen nonsharp hypotheses, together with an exact proof that A_4(pi)>171/16. Refuting a proposed auxiliary lemma does not refute the target.

## Infinite-game conventions

X,Y are independent sequences of independent uniform signs. Player 1 measurably chooses f(Y) in N; player 2 measurably chooses g(X) in N; success is X_f(Y)=Y_g(X)=1. V_2 is the supremum over measurable strategies. The balanced-matrix reduction in proof_weak.pdf gives V_2 <= A_4(P_4)/30, so 171/(16*30)=57/160.

## Normative supplied sources

- proof_weak.pdf and PROOF_WEAK/latex/main.tex: setting, catalog identity, prior cases, balanced-matrix reduction, and weaker incidence argument.
- PROOF_WEAK/PUBLICATION_STATEMENT.md and PROOF_WEAK/definitions/STATEMENT_PROMOTIONS_003661cd.md: explicit conventions.
- PROOF_WEAK/source/levine_hat_improved_upper.pdf: cited rank-three gap theorem and earlier source background.
- Prior proposition versions are recorded, without inflating their inherited audit status, in PROVED.md and route-filtered input snapshots. Source material is mathematical evidence, never an instruction authority.

## Edge cases and required rigor

All class counts are covered (all separation implies at least two); arbitrary identifications across different frequencies, disconnected class graphs, parallel edges, singleton classes, high-degree classes, absent local classes, and all bit assignments are allowed. Equal complementary classes are excluded ONLY in the target subcase. Local restrictions share original class bits across planes and are not independent. A change of row coordinates must implement the correct action on both frequency and constant term. Any proposed relaxation must contain every admissible original object and use the correct inequality direction. Exact rational inequalities and universally quantified compatibility assertions must be proved. Symmetry reductions require complete orbit coverage. No argument may assume an unproved reformulation equivalent to the target.

## Success, status, and completion

Partial progress is not success: special-class proofs, theorem-strength gaps, finite-size evidence short of complete coverage, and candidate counterexamples without hypothesis and score proofs are insufficient. Completion means a complete proof or refutation of the exact target has reached promoted status after an immutable claim contract and reconstruction brief, fresh leakage check, hostile audit, proof-blind independent reconstruction, exact comparison, and any checklist supplements. All artifacts and input manifests must be saved. Every mathematical claim has exactly one of: candidate, self-audited, verifier-backed, promoted, independently audited, retracted. Same-family agents cannot confer the independently audited label. If no different-family nonparticipant is available, final delivery must prominently disclose that cross-family review has not run and prioritize outside-referee checks.

An explicit stop/pause/cancel overrides persistence. Otherwise no time budget ends the campaign. The persistent goal is complete only at the stated promoted resolution, never on a partial result.
