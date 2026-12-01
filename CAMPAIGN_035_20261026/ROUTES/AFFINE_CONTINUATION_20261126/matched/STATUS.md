# Matched exterior products, November 26

The physical prerequisites and finite-chart proofs are in `PROOF.md`. The exact LP rows for thinning, rooted payoff and separate kernel events are in `CONDITIONAL_CUTS.md`. The threshold improvement by an iid recurrence and the stronger liftwise deficit are in `CROSSING_AND_BELLMAN.md`. No global numerical conclusion follows from these notes alone. They introduce no new computation-dependent premise beyond the named exact main-branch comparisons.

`matched_rows.py` implements (4) and (5) and the group matched-count inequality in the existing native variable layout. A lightweight exact example checked both the structural-column indices and the rational-rooted comparison for the layouts of levels 36 and 40. The subsequent live continuation, including new full native duals and per-cell receipts, is tracked in `stronger/`.

An independent reader compared the 3 local and 36 cross-group rows to the native code and the physical proofs. They found a missing antipodal-invariance justification for an arbitrary anchor-pair mask. The proof now reduces to the doubly invariant maximizing mask \(F_*=\{x\in D:Q_x>\delta\}\). The audit found no further defect in the six-case Bellman prerequisites, root-forced thinning, endpoint exponents, or offsets for the augmented matrices. The reader did not run a numerical verification.

The exact three-hat optimizer profiled in the neighboring `orientation/SHARP_STRATEGY_PROFILE.md` has \(S=3/5\), a physical maximum \(M=1\), and raw high mass \(3/4\). In particular the strict Bellman-threshold argument cannot simply be applied to the sharp lower-bound strategy at equality.

The test slab \(0.8550\le M\le0.8556\) is complete at signed target \(1571/2500\). It needed 19 hand comparisons, 36 static archived duals re-priced at the new hypothesis, and 4 newly discovered augmented duals. The full \([.85,.865]\) band subsequently passed independent fresh verification on all 930 accepted witnesses. Its proof-only packet and exact deletion audit are linked in `stronger/BAND_RESULT.md`. The new kernel-count rows are optional and were not used to establish the initial slab.
