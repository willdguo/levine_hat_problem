# R-WALSH wave 3 universal finite-check plan v6

Purpose: complete the universal seven-edge proof by combining an analytic pointwise paired-loss
minorant with an exhaustive encoding of precisely the only remaining cut ranks.

Finite domain and completeness:

1. The 14 ordered endpoint tokens are processed as a restricted-growth string.  The first token
   is in class 0, and each later token is assigned to an existing class or the next new class.
   Thus every equivalence relation on the endpoints occurs exactly once.
2. The two endpoints of each edge are required to be different, exactly encoding looplessness.
   Endpoint order retains the prescribed tail/head orientation.
3. Isolated vertices are irrelevant and omitted.  The graph cut rank is
   `number of nonisolated vertices - number of connected components`.
4. For cut rank at least five, the source verifies the analytic support minorant and enumerates
   every codimension-zero, -one, or -two subspace as the common kernel of zero, one, or two
   independent parity checks.  The RGS checker therefore needs to evaluate only ranks at most four.
5. At those ranks, any graph whose support sum already reaches the target is certified without
   further work.  Every remaining graph is evaluated over one representative of each global-
   complement pair of vertex states, using the exact paired distance table.

- Named source: `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.cpp`
- Build product: `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6`
- Expected build and runtime: under 300 seconds total.
- Timeout: 900 seconds, enforced inside the executable with `alarm(900)`.
- Log: `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.log`
- Exact output: `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.out`
- Arithmetic: integers only.  Every candidate comparison is cross-multiplied against (5/32).

The checker also enumerates all (3^7) signed vectors to verify the pointwise minorant and asserts
the loopless RGS leaf count against the independent inclusion-exclusion value 65,766,991.
