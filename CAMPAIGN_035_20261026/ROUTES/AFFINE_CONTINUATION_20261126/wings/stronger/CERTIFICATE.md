# The upper coefficient band at signed threshold 1571/2500

Let \(M\) denote the physical maximum and \(p\) the high density within the containing affine exterior. On the closed rectangle
\[
 [173/200,89/100]\times[1/2,1]
\]
the certificate excludes \(S>1571/2500\). The rank, kernel, orientation, and finite-to-measurable conventions are the November 19 main-branch affine checkpoint's conventions, Git `51b697fce5d26401c8dc0ab347434a75cc94a484`.

The selected 847 closed rectangles cover the original domain, including all boundaries. Of these, 285 use the paid-high inequality and 17 use the physical sparsification estimate. Another 95 use the original archived dual and 14 use fresh duals on the same native system. The matched system accounts for 45 leaves. The augmented count/lex system accounts for 255 leaves and its density-aware form for 136. Every numerical matrix is reconstructed using the new premise, the actual slice endpoints, and the recorded kernel mode and bin width. Its rational upper bound is checked on the full system. The page `../SPARSE_TRANSFER.md` proves sparsification; `DENSITY_MOMENTS.md` explains the density-aware additive-count rows. Other precise row-family proofs are listed in the proof-input manifest.

`rich/selected-06284.json` fixes the cover and references the stored proofs; SHA-256 `3e279e39dadea4de5182860a4757873a001834741985f5c4a7028061a1126411`. `rich/portable-inputs.json` lists the required repository-relative paths and hashes, including ZIP-independent copies of imported duals; SHA-256 `3de301da5d044da04441f2dc9ee18c402db3b6da02a39133de6d1f77a5b1291c`.

## Reproduce from the repository root

The pinned Git commit must be present. Restore the files from the portable-input manifest at their listed paths. Use Python with assertions enabled and NumPy installed. The verifier uses the baseline checkpoint code for the mathematical calculation. Create a fresh temporary working directory and run

```sh
route=CAMPAIGN_035_20261026/ROUTES/AFFINE_CONTINUATION_20261126
proof_work=$(mktemp -d)
python3 "$route/wings/replay_wings.py" setup --work "$proof_work"
python3 "$route/wings/stronger/rich/verify.py" --work "$proof_work" --fresh
```

The first command extracts the Git tree, checks all experimental source blobs, and reconstructs the physical profiles from them. Their hash is `912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689`. The second checks global interval coverage and prices the selected proofs directly, with no LP discovery. `rich/verified.json` is the final certificate report; `rich/precheck.json` records an earlier incomplete geometric snapshot. Each final leaf records its exact value, input hash, and augmented row dependencies.

The final exact replay passed on all 847 selected leaves. The SHA-256 of `rich/verified.json` is `fc8846b17aa6cc41333a1b1f32cc5a816429d404177147707b8d3a290b8556b6`. `rich/dependency-summary.json` records each row-family count and the alternate multiplier hashes for leaves that pass after removing the added matched comparisons. The 847 priced leaf hashes exactly match the frozen portable selection.
