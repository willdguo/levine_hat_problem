# Portable far-band bridge

The three-file component checks the signed comparison $S\le62839999/100000000$ on the coefficient domain $0.89\le M\le1$. The separate third-stage work gives a stronger estimate on this domain. This delivery uses the smaller milestone-02 family of inequalities so the bridge assembly can replay its two far bands with a single supplemental row module.

From an empty destination, with Python 3.11.5 or newer, NumPy, SciPy, Git, and a repository containing commit `51b697fce5d26401c8dc0ab347434a75cc94a484`, run

```sh
python3 -m zipfile -e /path/to/far_bands.zip unpacked
python3 -B unpacked/far_bands/verify.py --repo /path/to/levine_hat_problem
```

The verifier checks all 357 entries of the November 19 checkpoint manifest and regenerates the native physical profiles. The component can also be imported via `spec_from_file_location` and called as `verify(experiments, profiles)` with the validated experiments path and the standard physical tuple `(raw, marks, outer, conditional, asymmetric)`.

The archive contains `verify.py`, `matched_rows.py`, and `certificates.json.gz`. It contains 115 distinct integer duals plus references to the pinned main-branch duals. Neither a profile cache nor a search routine is needed. The proof is in `PROOF.md`, package hashes in `manifest.json`, and the complete independent extracted-ZIP replay in `fresh.json` after the run terminates.

A first exact construction retained all 244 middle and 325 far cells. In the middle band 15 boxes changed endpoints and 58 recomputed upper fields changed. In the far band 63 boxes changed endpoints, including the 14 extending the last coefficient slab, and 110 recomputed upper fields changed. All candidate duals passed at the new premise. The greatest numerical upper on the middle band was $22109855772441/35184372088832$, and on the far band it was $2763685170483/4398046511104$.

To regenerate the proof payload in this workspace, `build.py` uses the digest-checked milestone-02 source and the previously validated physical-profile cache. `package.py` builds the deterministic ZIP, and `clean_replay.py --repo /path/to/levine_hat_problem` runs a fresh full proof in a separate temporary extraction with rebuilt profiles. These three development and audit files remain outside the distributed proof archive.
