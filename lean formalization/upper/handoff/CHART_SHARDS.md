# Replaying the chart shards

The [manifest](chart_shards.tsv) records 11 successful Linux shards covering 236 distinct archive IDs. Of those, 19 are already in [GraphBatch](../Levine/GraphBatch.lean). The other **217** add 115 rank-four, 87 rank-five and 15 rank-six IDs beyond its 1,367. Their union covers 1,584 distinct IDs. This publication leaves the Lean definition of `GraphBatch` unchanged.

| Run ID | Completed shards | Chart checks | New IDs |
|---|---|---:|---:|
| [52181889349](https://github.com/willdguo/levine_hat_problem/actions/runs/52181889349) | 0, 1, 2, 3 | 160 | 141 |
| [52196660974](https://github.com/willdguo/levine_hat_problem/actions/runs/52196660974) | 0, 2, 3, 4 | 32 | 32 |
| [52197677758](https://github.com/willdguo/levine_hat_problem/actions/runs/52197677758) | 2 | 20 | 20 |
| [52200884196](https://github.com/willdguo/levine_hat_problem/actions/runs/52200884196) | 0, 1 | 24 | 24 |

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

The first occurrence of a chart is marked `new` or `graph_batch` according to the rank masks in `GraphBatch` at `a3c11693f3441d3f4289a1f1dbfb5bebf06ea206`. A later check of the same source is marked `repeat` and contributes no new ID. This snapshot contains 236 rows, including 0 repeats. Run and job IDs identify the original checks. The full commit column pins the Linux source tree.

The 726 distinct shared Levine modules imported by these checks, including `Levine.OrderedGraphIndex`, matched the corresponding Git blobs in the reference tree. The Lean toolchain, Lake configuration and package manifest also matched. The counts describe this collection and its overlap with `GraphBatch`. They do not establish complete census coverage.
