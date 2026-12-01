# Raw four-dimensional sharp-level census

This proof supplement checks the exact classification into 121 raw chart classes at strict level 16/5. It requires Python 3.10 or later, Git with the source commit 5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4 available locally, and a C++17 compiler. Extract the ZIP into a writable directory. No network access, SciPy or numerical optimizer is needed.

    python3 -B replay.py --repo /absolute/path/to/pinned/checkout stored

The stored-data check rebuilds the integer signed-gradient pricer and verifies all 27,628 saved gradient-survivor prices. It checks every saved closed interval and its data hashes, reconstructs all canonical classes, verifies matching upper and lower prices in all 477 classes left after screening, and reruns the small rank-eight proof and all structural type checks. It treats the recorded quotient, native enumeration and physical-cover outputs as inputs.

    python3 -B replay.py --repo /absolute/path/to/pinned/checkout full

The full check first regenerates every quotient, every low-rank graph scan, every rank-six and rank-seven gradient scan, all pending physical covers and the 1,288 recovered rank-six orientations. It matches these outputs byte for byte before checking the integer prices. The long native phases can also be invoked separately with stage names quotients, low, rank6, rank7, or physical and an optional distinct --work directory. All stages are deterministic; elapsed times are excluded from the equality checks. COMPLETE_CENSUS.md documents the hypotheses, orbit reductions, cutoff comparisons and output counts.

This package contains the raw classification. The physical maximizing-anchor exclusions for otherwise admissible classes are separate certificates.
