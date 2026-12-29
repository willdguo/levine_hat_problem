# Rebuilding the Lean proof

**[Full rebuild guide](REBUILD.md)** · [Proof overview](../README.md) · [Final theorems](../GraphJoin/CIJoin.lean#L126-L146)

This directory contains the programs and compact data used to reconstruct the Lean proof of $V_2=7/20$. Python prepares the source files. Lean checks the proofs and verifies that they cover every required case.

## Choose a check

Run these commands from [`lean formalization/upper`](../), one directory above this file. See the [environment requirements](REBUILD.md#environment) before starting.

| Goal | Command |
| --- | --- |
| List the individual charts available for replay | `python3 -B handoff/rebuild.py list` |
| Regenerate the sources for a single chart | `python3 -B handoff/rebuild.py sources --only 6/250 --work .lake/source-6-250` |
| Fetch the pinned Lean dependencies | `python3 -B handoff/rebuild.py dependencies` |
| Check one chart and its dependencies in Lean | `python3 -B handoff/rebuild.py build --only 6/250 --work .lake/check-6-250` |
| Verify the complete theorem | `python3 -B handoff/rebuild.py build` |

Use a separate work directory for each build. Run `dependencies` before the first Lean check. The `sources` command verifies hashes and import order without running Lean. The complete `build` ends with the [axiom reports](REBUILD.md#conclusion) for the graph classification, upper bound and exact value.

## Files used by the build

- [`rebuild.py`](rebuild.py) generates the proof modules, invokes Lean and checks the results.
- [`rebuild/catalog.json`](rebuild/catalog.json) records the source files, input hashes and settings for each chart.
- [`GraphJoin`](../GraphJoin/) combines the checked cases and proves the final theorems.
