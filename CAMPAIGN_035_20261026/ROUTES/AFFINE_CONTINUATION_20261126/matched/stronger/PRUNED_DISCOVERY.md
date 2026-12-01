# Full LP discovery with fewer local rows

From this directory, use the immutable raw-grid searcher's normal arguments with this wrapper when requesting a full LP solve.

```sh
python3 -B -u pruned_discovery.py search --work /private/tmp/levine-wings-20261126 --full-lp --key KEY
```

The wrapper checks the original experiment tree before importing its native discovery function. It calls the unchanged search driver under its ordinary worker lock. The wrapper prints its source hash, the search driver hash, the input and retained local row counts, and preparation time. The resulting native-format dual can be replayed directly without the pruning module.

For another driver, `discover_with_stats(system)` returns the exact original-system bound, lifted certificate, and reduction statistics. The context manager `installed(base)` replaces only fresh discovery calls in a single-threaded run.

Every local block in the native model has inequalities \(Ax\le0\) and \(x\ge0\). Starting with an empty set of forced-zero coordinates, retain an original inequality whose coefficients are all nonnegative outside the currently forced set. Each positive coefficient in those remaining coordinates forces that coordinate to zero. Repeat until none can be added. The original forcing rows are kept in the solver input. For the other rows, ignore the forced coefficients when comparing inequalities: a row with only nonpositive remaining coefficients is automatic, and two positively proportional remaining rows define the same constraint. Among rows with positively proportional coefficients outside the first five count columns, any normalized count vector that is componentwise greater implies the smaller vector's inequality. Exact integer products perform this last comparison; opposite rays are not merged. Rows actually passed to the native solver retain every original coefficient, including those of forced-zero coordinates.

The sparse block-diagonal builder also converts dense blocks to CSR before assembly. In the installed SciPy, dense block inputs otherwise allocate explicit zero coordinates. This conversion preserves all matrix entries and shapes. No additional LP backend or warm-basis dependency is used.

The lifted dual copies every multiplier to its original row index, with the global/link/cross entries unchanged. The module checks equality of the reduced and original native integer residual bounds. Equivalent discovery systems can produce different duals after numerical optimization and integer rounding, so a full unpruned solve remains an alternative if a particular rounded witness misses the threshold. Production speedup has not been measured. Development checks covered 192 small finite-grid comparisons, signed 64-bit extremes, exact sparse assembly, and pruned/unpruned native discovery giving \(1/2\) for a small LP that requires a local multiplier.
