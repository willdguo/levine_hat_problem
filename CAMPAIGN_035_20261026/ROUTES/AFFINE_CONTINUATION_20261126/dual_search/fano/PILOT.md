# A full maximizing-line cover of one native rectangle at \(S=201/320\)

26 November 2026. Candidate computer-assisted restricted result. Fix
\[
 8659/10000\le M\le8662/10000,\qquad 33/64\le p\le133/256.
\]
Under the dense-exterior hypotheses of the archived native theorem, this rectangle satisfies \(S\le201/320\). The result does not settle the corresponding bound over all rectangles.

Suppose \(S>201/320\). The actual minimizing two-high line has type 17 by the checkpoint's unique-line lemma. Its marked-hyperplanes lemma bounds \(\mathcal A\) by
\[
 \min\{2+M-4t,\;3M-2+(2-M-2t)/(p/2)\}.
\]
Using the parameter interval endpoints and rounding upward to the integer grid \(D=550000\) gives \(D\mathcal A\le70108\). Divide into four closed intervals with endpoints \(0,17527,35054,52581,70108\). For each \([a,b]\) the two marked high deficits have total \(0\le DU\le b\); split this at \(\lfloor b/2\rfloor\). This covers every possible maximizing-line choice. The outer endpoints and midpoints are all included.

On each of the eight subboxes the signed native rows use the same premise \(S>201/320\), with already derived paid, kernel-count and lexicographic rows. The Fano master uses the archived dense transfer, rooted-deficit comparisons and marked type-17 half/full-price tables. For the \(\gamma>1\) prices it uses the fixed-difference marked lower bounds with the exact native mean kernel deficit; the derivation, the permissible count-dependent prices and their elimination are in [Projection](PROJECTION.md). The final master also includes the three global per-count comparisons from the last paragraph there. Only nonnegative upper-inequality multipliers are admitted. The local masses and deficits and all native linking variables retain the signs/caps from the original verifier. A numerical LP supplied multiplier proposals; the pinned integer certificate checker computed every reported bound from its residuals.

For the lower and upper \(U\) subintervals, respectively, the eight certified conditional score bounds are approximately

| \(D\mathcal A\) interval | Lower \(U\) | Upper \(U\) |
|---|---:|---:|
| \(0,17527\) | 0.62386846 | 0.62267891 |
| \(17527,35054\) | 0.62800856 | 0.62693052 |
| \(35054,52581\) | 0.62752865 | 0.62730746 |
| \(52581,70108\) | 0.62571181 | 0.62526103 |

The largest exact bound is \(88384346155039/140737488355328<201/320\), contradicting the premise in every case. The unaugmented pilot used the same native, paid, kernel and lexicographic comparisons and returned \(88430856782731/140737488355328>201/320\). Positive global multipliers on one or more projected rows are present in all eight successful certificates. The optional auxiliary feasibility oracle contributed no cuts to these receipts.

The [exact per-case receipts](pilot-201_320-4-u2-oracle3/results.json) include all multiplier file hashes. For a proof-only replay with a checkout of the original affine checkpoint, run from this directory

    python3 pilot.py /absolute/path/to/Levine_affine_upper_bound_v1/experiments --u-parts 2 --oracle 3 --replay --require-cover

The optional second positional argument is the hash-checked native profile cache. The proof-only path rebuilds the fixed-line catalogue from source. A replay with that catalogue built fresh and the pinned native cache passed all eight exact receipts on 26 November. This is a same-team replay; no independent review is implied.

## Stronger restricted target with the pair graph

On the same \(M,p\) rectangle the subsequent mode-29 comparison proves \(S\le12559/20000=0.62795\), or \(P\le112559/320000\), in the same dense regime. The exact \(\mathcal A\) grid endpoints are now \(0,17712,35424,53136,70849\). The two closed \(U\) bands at each step are again split at the lower integer midpoint. Each branch adds the pointwise graph-aware signed high-pair rows from [Projection](PROJECTION.md). If the native LP's maximizing point violates the lifted Fano system, the optional [oracle](oracle.py) solves a 12-unknown feasibility relaxation, rounds nonnegative proposal weights, and forms **one exact rational linear combination of the original valid rows**. Signed residual coefficients are eliminated using the genuine variable bounds in the projection proof. The original floating-point primal is not used for validity.

The baseline on this graph model returned \(44217739738863/70368744177664>12559/20000\). The largest of the eight final exact bounds is \(22071732254567/35184372088832<12559/20000\). The auxiliary separation found a nine-term projected inequality on the \(17712\!-\!35424\) lower-\(U\) branch. The stored weights are checked for nonnegativity on replay; no discovery solver is called. Every bound and dual digest is in the [stronger receipt](pilot-12559_20000-4-u2-oracle1-graph29/results.json).

    python3 pilot.py /absolute/path/to/Levine_affine_upper_bound_v1/experiments --oracle 1 --u-parts 2 --graph-mode 29 --target 12559/20000 --replay --require-cover

This full proof-only command passed on 26 November. Both native and fixed-line profiles were rebuilt from source without either pickle cache. All eight bounds matched the saved rational receipts and passed the coverage assertion.
