# Statement baseline — frozen S0001

Created: 2026-10-07 UTC
Revision: S0001
Status: frozen for the conventions below, following source clarification supplied by the parent.

## Exact target

> Conjecture. V_2 = 7/20

The setting is the two-player Levine hat problem with the infinite conventions below. This is the exact target supplied by the user; no alternative target has been adopted. The repository's older A4 task is not this campaign's goal.

## User-stated bounds

- Lower bound: 7/20.
- Upper bound: 57/160.

These are unverified user-supplied background statements, not promoted dependencies or findings of this campaign. In particular, the upper bound 57/160 is not needed to define the target.

## Source and frozen conventions

Source: https://github.com/willdguo/levine_hat_problem/blob/main/STATEMENT.md

Source blob: 7e1744a9f28bd98b8c2fb797a09a3963d7838062.

The parent supplied the source clarification and conventions. This scaffolding worker has not independently retrieved or audited the source.

- Let N = {1, 2, 3, ...}.
- Let X = (X_i) and Y = (Y_i) be independent sequences of independent uniform signs in {-1, 1}, on the corresponding product probability space with its product sigma-algebra.
- Player 1 chooses an index f(Y) in N; player 2 chooses an index g(X) in N.
- A strategy pair consists of deterministic measurable maps f and g from {-1, 1}^N to N, with N given its discrete sigma-algebra.
- The winning event is X_{f(Y)} = Y_{g(X)} = 1.
- V_2 is the supremum of the probability of this winning event over all such measurable strategy pairs.
- All strategies on countably infinite sequences are in scope. There is no finite-prefix restriction.
- Modifying strategies on null sets does not affect the value.
- The supremum need not be attained.

The target requires both a universal upper bound of 7/20 for these strategies and an explicit lower-bound witness with proof giving at least 7/20. Prior background bounds do not replace either proof obligation.

## Baseline and search gate

The original draft search gate prohibited mathematical work pending source and convention clarification. That clarification has now been supplied, and this statement is frozen as S0001. This scaffolding worker has performed no mathematical search, route proposal, computation, or verification.

The parent will supply the full campaign protocol and direct subsequent work. Any later change of target or conventions requires an explicit new baseline revision; it must not be introduced silently.

## Success and promotion gate

Success requires a complete proof or a complete refutation of the exact frozen target. Before promotion, the result must pass a leakage check, hostile audit, independent reconstruction, and comparison against the frozen statement and the reconstructed result.

Finite verification, treatment of special classes, and theorem-strength reductions are insufficient by themselves. No weaker or altered target counts as completion.

The user-supplied status labels are: candidate, self-audited, verifier-backed, promoted, independently audited, retracted. Their presence here does not assign any result one of those statuses.

## Current mathematical status

No mathematical search has begun. No proof, refutation, candidate, mathematical finding, or promoted result exists in this scaffold.
