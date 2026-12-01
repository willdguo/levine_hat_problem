# Far-band proof delivery at signed threshold 0.628391

This route reuses the smaller milestone-02 systems on $0.89\le M\le1$. The mathematical case reduction and cutoff calculations are in `PROOF.md`. The native score premise is exactly $628391/1000000$. The stronger directional $201/320$ results remain separate.

The discovery stage reads the hash-pinned earlier payload, moves the analytic boundaries and rechecks the geometric union before pricing any numerical leaf. It appends the exact original residuals to `first_pass.jsonl`. A changed old dual is never taken on trust. A failing root is tested on a closed density split; when the two old vectors do not suffice, candidate multipliers may be rediscovered on the exact new system and repriced there. Only complete accepted subcovers can enter the portable archive. Any failed optimized comparison is preserved in `failed_extended.jsonl` if such failures occur.

Run the released proof in a fresh destination using

```sh
python3 -m zipfile -e /path/to/far_bands.zip unpacked
python3 -B unpacked/far_bands/verify.py --repo /path/to/levine_hat_problem
```

Use Python 3.11.5 or newer, NumPy and SciPy, and a Git checkout containing immutable commit `51b697fce5d26401c8dc0ab347434a75cc94a484`. The ZIP contains only `far_bands/verify.py`, the extra matched-row builder, and the compressed exact certificate payload. The CLI extracts the pinned source, checks its 357 manifest entries, and reconstructs its five physical profile objects. A combined verifier may instead import `far_bands/verify.py` via `spec_from_file_location` and call `verify(experiments, profiles)` with those already checked inputs.

The package identity is in `manifest.json` once frozen. The independent standalone extracted-ZIP run is recorded in `fresh.json` on successful exit. The parent-directory build, package and clean-run scripts are outside the released ZIP.
