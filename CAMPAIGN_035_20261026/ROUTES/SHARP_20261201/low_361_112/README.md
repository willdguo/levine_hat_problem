# Direct low-rank census at 361/112

Run the following in a Git checkout containing commit `5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4`. Python 3.10 or later and a C++17 compiler suffice.

    python3 -B verify.py /path/to/scratch

A complete quotient table produced independently at the same cutoff can be shared with the high-rank verifier.

    python3 -B verify.py /path/to/scratch --quotients /path/to/high/quotients.data

The verifier checks the digest of the entire quotient input, then scans indices 0 through 10156 inclusive, with all fifteen positions active. It checks the signed bank, canonicalizes every native residual and verifies each normal mixture in the pinned or supplemental price tables by exact summation. Equality at 361/112 excludes a class from the strict upper tail. The supplemental mixtures were obtained previously from exact minimax certificates in the complete 16/5 low-rank census. The two portable proof inputs are `verify.py` and `extra-prices.json`.

The 59 triangle representatives are checked on every physical sign word, including all 132 projected prices for the original eleven. The 48 secondary classes use their stronger full-error prices and the new endpoint comparison. A successful run writes `low-verified.json` to the scratch directory. The manuscript fragment `low.tex` states the estimate and its scope.
