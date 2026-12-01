# Coefficient and density subdivisions

This optional verifier uses the dense native archive at signed target \(1571/2500\). Each new witness specifies its own closed coefficient interval in units of \(1/10000\), its rational density endpoints, the originating archive key and full exact dual. The independent input manifest pins all sources, including the raw-mark inequalities proved in `../../RAW_ROOTED_DEFICITS.md`. Inputs and outputs of the two earlier drivers are read-only.

From this directory, a search of one unresolved archive rectangle takes the following form.

```sh
python3 -B -u rescue.py search --work /private/tmp/levine-wings-20261126 \
  --key '8500/8512/101/128/51/64' --m-depth 1 --p-depth 1
```

A width-one coefficient interval remains unchanged. Wider intervals split at their integer midpoint. Every child rebuilds the native matrix and all its row packages on the child's own coefficient and density endpoints. `--m-bounds L R` and `--p-bounds P Q` select an explicit subset of a single key. `--master` adds the pinned master-price proposal after the quick separation and blending attempts. `--full-lp` enables full global numerical discovery. Every numerical candidate is subject to the same exact full-matrix replay. The process takes the existing numerical-worker lock.

`status` checks the available geometry without solving. `verify` reconstructs every raw-grid witness. `verify-union --require-complete` reconstructs the canonical, kernel/lex and raw-grid witnesses on their corresponding systems and requires the joint closed rectangle cover of \([8500,8650]/10000\times[1/2,1]\). Each command takes `--work` as above. An optional Python object passed as `run(args, hook=...)` receives each freshly verified leaf for a separate row audit. This directory by itself establishes no numerical improvement.
