# Signed target 1571/2500 on the coefficient interval [173/200,89/100]

The archive `r31_signed_upper_wing.json.gz` contains 590 rectangles. The run uses both endpoints of each rectangle. Its source pin, archive digest, profile digest, and comparison-source digests are in the band directory's `inputs.json`.

For a box with coefficient lower endpoint \(m\) and exterior high density between \(p\) and \(q\), the two analytic estimates are
\[
 S\le\frac{313}{500}+\frac{q-1/2}{4},\qquad
 S\le\max\left\{\frac{5}{8},\frac{17}{16}-\frac{m+p}{4}\right\}.
\]
The first inequality is the physical sparsification lemma in `../SPARSE_TRANSFER.md`. The second is the paid-high comparison in the November 19 checkpoint. Their exact threshold crossings determine density-split endpoints when they lie inside an open rectangle.

For the other boxes the run first tests the archived dual on the matrix with premise \(S>1571/2500\). It reuses nearby duals only after checking them on the particular new matrix. If necessary, it subdivides the density interval or searches for fresh nonnegative rational multipliers on the native or augmented system. The augmented system uses the independently checked inequalities in `../../matched/CONDITIONAL_CUTS.md`. Successful fresh proofs are stored with their exact full-system rational residual and compressed multiplier hash.

`run.py` reuses the shared matched-band implementation and source verifier, plus the restricted LP search from `../../far/middle_stronger/`. It runs one mathematical worker. To resume the calculation, run `python3 run.py --stage full --depth 3 --work WORK` here, where `WORK` is the directory prepared by `../replay_wings.py setup`. Run `--stage verify` to reprice saved leaves. The completed original rectangles and open keys are in the band directory's `progress.json`. Its `complete.json` is written only after exact union coverage of every original rectangle and the full coefficient band.

The original scan finished with 381 whole rectangles accepted and 209 demanding repairs. Its full-matrix discovery run was interrupted deliberately after the first repaired original to switch to single-worker separable discovery. `fast_native.py` retains accepted receipts in the original matrix format. It added 45 matched and nine native duals. A hash of each additional discovery procedure is recorded, and `run.py --stage verify` uses the original complete matrices to price them.

The `rich` directory holds a separate stronger-system certificate search and coverage check. Every model includes the global thinning row, the conditional paid-high result, the global and inner-group kernel-count identities, and the global lexicographic moment inequalities. See the sibling proofs `../../matched/KERNEL_COUNT_LAW.md` and `../../dual_search/LEX_COUNTS.md`. Matched local and cross-group inequalities are used only at levels 36, 40 and 41. At level 25 the independent paid-high group row has the form proved in `../../far/middle_stronger/PROOF.md`. Search code can propose arbitrary duals, but exact acceptance depends solely on `model.py`, its immutable helper copies and the pinned native verifier. The analytic cutoffs and native interior boxes always share closed endpoints.
