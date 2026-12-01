# Fifth milestone manuscript and replay

The target is $S\le201/320$, equivalent to $7/20\le V_2\le1801/5120=0.3517578125$. The western band $[173/200,351/400]$ is the remaining gate for the unrestricted statement in the initial preview. The 602 central leaves, 752 eastern upper-wing leaves, 396 middle-far leaves and 370 far leaves have their own full verification records. The numerical far cover stops at $19/20$ exactly, where the analytic estimate equals $201/320$.

## Conditional preview

From this directory run

```sh
python3 -B compose.py preview --preview
```

If the western selection has been frozen separately but not yet verified, `--west-freeze path/to/freeze.json` reads its exact target and expected leaf count. The theorem remains conditional. Once present, the portable `low_bands/MANIFEST.json` is authoritative for the final selection; its count is never hardcoded. The preview has the explicit $15/36$ mixed-triple count, a block renewal giving $7/20$, and the new five-cycle result against an arbitrary opponent. It does not reuse the earlier five-output or forest sections.

The C++17 finite checker from the five-cycle proof is included directly in the LaTeX and written to the single PDF attachment `c5-verify.cpp`. Its pinned SHA-256 is `bde015bd33af24fd36265e4112c8f0f355982b73cd24c146f2a0cee420f1db6c`. The conditional preview was compiled twice, rendered and inspected; its attachment was extracted from the PDF, checked against that digest, compiled and replayed. See `preview/preview-verification.json`.

## Frozen numerical archive and final source

Once all four component manifests are present, including the western freeze, run

```sh
python3 -B compose.py staged --package-only
python3 -m zipfile -e staged/levine-replay.zip staged/replay
python3 -B staged/replay/verify_bound.py --repo /path/to/levine_hat_problem --receipt staged/integrated.json
python3 -B compose.py output --release-receipt staged/integrated.json
```

The launcher authenticates the extracted files, exports the pinned Git checkpoint, checks all 357 source hashes, rebuilds the five profiles, and invokes every portable component in a separate interpreter. By default it prices a single band at a time. `--jobs 2`, `3`, or `4` is available to the release coordinator if resources permit. A full-run receipt binds the four component manifests, leaf counts, target and numerical archive manifest. All files, commands and output paths in these examples are local.

The release coordinator may instead compose against the four separately relocated component checks, without re-running them only to render the accepted manuscript. Supply `--receipt-dir /path/to/relocated/results` with the four `<name>.result.json` outputs of `check_copy.py` (or equivalent records that bind each component's manifest and result). Alternatively `--west-replay /path/to/western-pass.json` combines a manifest-bound western success with the three already stored native-profile replays. All modes check the final leaf counts against the component manifests. Normal publication remains the coordinator's responsibility.

If surviving western comparisons use a Fano-specific family, place its mathematical fragment in `west_additional.tex` or pass `--west-fragment PATH`. A frozen manifest declaring a positive Fano family cannot be composed as a final proof without this fragment. The central, marked-tail and common-budget, signed-correlation window, PD/matched-cut/raw-signed, and far kernel-covariance/quarter-refund arguments are incorporated from their validated source sections at the strict signed premise.
