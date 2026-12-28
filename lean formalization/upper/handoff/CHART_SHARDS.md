# Replaying the chart shards

The [manifest](chart_shards.tsv) records 17 successful Linux shards covering 340 distinct archive IDs. Of those, 19 are already in [GraphBatch](../Levine/GraphBatch.lean). The other **321** add 128 rank-four, 161 rank-five and 32 rank-six IDs beyond its 1,367. Their union covers 1,688 distinct IDs. This publication leaves the Lean definition of `GraphBatch` unchanged.

| Run ID | Completed shards | Chart checks | New IDs |
|---|---|---:|---:|
| [52181889349](https://github.com/willdguo/levine_hat_problem/actions/runs/52181889349) | 0, 1, 2, 3 | 160 | 141 |
| [52196660974](https://github.com/willdguo/levine_hat_problem/actions/runs/52196660974) | 0, 2, 3, 4 | 32 | 32 |
| [52197677758](https://github.com/willdguo/levine_hat_problem/actions/runs/52197677758) | 0, 1, 2, 3, 4 | 100 | 100 |
| [52200884196](https://github.com/willdguo/levine_hat_problem/actions/runs/52200884196) | 0, 1, 2, 3 | 48 | 48 |

Each shard is a group of charts checked in one job. Each listed job passed its chart checks, axiom checks and combined exact index check at the recorded commit. Incomplete and failed shards contribute no records, even when some of their steps passed.

## Run a shard

Use the pinned Lean toolchain and standard project dependencies. From `lean formalization/upper`, list the run IDs and zero-based shard numbers, then choose a pair.

```sh
python3 handoff/replay_charts.py --list
python3 handoff/replay_charts.py 52181889349 0
```

The [replay script](replay_charts.py) uses Python 3, Lake and the checked-in sources. It needs no GitHub Actions access, job logs or CI cache. On a fresh checkout Lake may need to fetch the project's ordinary dependencies.

Each manifest row names one chart as `rank/key`. For example, `4/4302` maps to `Levine/ChartWalshData/StarBatch4_4302.lean`. The script verifies each file's SHA-256 digest before building it. Lean checks every proof against the requested archive basis, constructs a sorted `Verified.ordered` index per rank and checks its exact bit mask by kernel reduction. For every proof, chart index and combined index, the axiom report must contain exactly `propext`, `Classical.choice` and `Quot.sound`.

## Counting and provenance

The first occurrence of a chart is marked `new` or `graph_batch` according to the rank masks in `GraphBatch` at `88f137f8ee3224486389107d400c06c302ec6b2f`. A later check of the same source is marked `repeat` and contributes no new ID. This snapshot contains 340 rows, including 0 repeats. Run and job IDs identify the original checks. The full commit column pins the Linux source tree.

The 726 distinct shared Levine modules imported by these checks, including `Levine.OrderedGraphIndex`, matched the corresponding Git blobs in the reference tree. The Lean toolchain, Lake configuration and package manifest also matched. The counts describe this collection and its overlap with `GraphBatch`. They do not establish complete census coverage.

## Split rank-six cases

A separate [manifest](grid/checked.tsv) records 24 more cases. Each passed its own Lean check of the physical chart, exact singleton index and both axiom reports. None duplicates a case in the table above or in the December 27 index. The three runs covered [one chart](https://github.com/willdguo/levine_hat_problem/actions/runs/52199067897), [two charts](https://github.com/willdguo/levine_hat_problem/actions/runs/52201431455) and [21 charts](https://github.com/willdguo/levine_hat_problem/actions/runs/52202510268) at this checkpoint. Only the successful jobs listed in the manifest count.

The compressed inputs are Lean source files. The generator splits each one into modules. Lean checks the original declarations, their dependencies and the resulting chart theorem. From the upper project directory, with the pinned toolchain and NumPy installed, run the following for case 10. Substitute any other key from the manifest to check that case.

```sh
key=10
out=".lake/checked-grid-$key"
python3 -B handoff/rank6_grid.py "$key" --source "handoff/grid/StarBatch6_$key.lean.gz" --output "$out"
python3 -B handoff/ci_grid.py dependencies "$out"
python3 -B handoff/ci_grid.py common "$out"
lake env python3 -B handoff/ci_grid.py all "$out" --jobs 2 --pool 9700 --memory 5600
lake env python3 -B handoff/ci_grid.py verify "$out" --jobs 2 --memory 5600
```

## Where to resume

This checkpoint contains 3,449 individual proofs. The incremental theorem still has 778 cases outside its index. The two manifests here supply 345 of those, leaving 433 without a published individual proof. The theorem also needs the remaining earlier proofs. To resume, first check the [Linux jobs](https://github.com/willdguo/levine_hat_problem/actions?query=branch%3Acodex%2Flean-ci) for later completions. The [shared foundation](https://github.com/willdguo/levine_hat_problem/actions/runs/52201024141) passed. The [foundation branches](https://github.com/willdguo/levine_hat_problem/actions/runs/52202996134) need a retry of the book group. The [historical replay](https://github.com/willdguo/levine_hat_problem/actions/runs/52200194837) needs the unsigned cases in group 0 split into smaller proofs.

The final check must import all the proofs together, prove the upper bound without graph hypotheses, and inspect the resulting theorem with `#print axioms`. That check remains open.
