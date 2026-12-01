# Portable proof-only replay for the two far bands

The deterministic ZIP contains three files in a single directory,
`far_bands/`. They check the two directional ranges
\(0.89\le M\le0.912\) and \(0.912\le M\le1\) at the signed threshold
\(1571/2500\). Coverage at other coefficients is a separate requirement.

From the continuation source tree, run `python3 build_far.py` in this
directory to rebuild `far_bands.zip`. To check the released ZIP in an
empty destination, use Python 3.11.5 or newer with NumPy and SciPy
available, and a Git repository containing commit
`51b697fce5d26401c8dc0ab347434a75cc94a484`.

~~~sh
python3 -m zipfile -e far_bands.zip unpacked
python3 -B unpacked/far_bands/verify.py --repo /path/to/levine_hat_problem
~~~

Run with assertions enabled. The standalone command extracts the designated
Git checkpoint, checks every entry of its SHA-256 manifest, rebuilds the
five physical profile objects, validates both original certificate digests
and covers, and runs the packaged whole-rectangle comparisons. It writes
its result, including both bands' rational maxima, to standard output.
It uses no optimizer-generated output from the replaying machine. The
merged full-proof launcher can instead import the component's
`verify(experiments, profiles)`, passing the pinned native experiments
directory and the tuple `(raw, marks, outer, conditional, asymmetric)`
rebuilt from that source.

The payload keeps the 244 selected leaves of the original
`far/middle_stronger/verified-complete.json` and the acceptance data from
`far/stronger/verified.json`, together with 115 distinct new integer
multiplier arrays. It reconstructs each native matrix on the recorded
endpoints and new target. The upper, density-thinning and matched rows
are the same rows used by the completed route verifiers. The 325 explicit
leaves for the far band include the analytic density segments clipped
from numerical parent rectangles; presenting these as separate closed
rectangles allows a direct union check. Their numerical subset has 82
archived and 16 repaired duals. The analytic coefficient tail begins
at \(M=591/625\). Floating-point discovery scripts, failed searches and
machine-specific pickle caches are omitted.
