# Finite-replay results

Status: **PASS**

The weak theorem itself introduces no finite search. Its three computer-assisted premises were
replayed from the exact proposition materials distributed in this folder. On the recorded assembly
host, the complete runs returned:

| proposition | decisive result | observed wall time |
|---|---|---:|
| `P-SLE14-001` | `full_replay=PASS` | 5 seconds |
| `P-SELECTED-ONE-001` | `full_replay=PASS` | 113 seconds |
| `P-ZSC-FP-001` | `full_replay=PASS` | 13 seconds |

The selected-one wrapper compiled and ran all three authenticated exact checks and then
reauthenticated every one of the 109 archived members. The fixed-plane compiler emitted one
unused-function warning; the proof program emitted no unexpected standard error, and every exact
output/certificate comparison passed. The SLE14 program reproduced its deterministic output and
log exactly.

The manifest-bound pre-seal transcript, metadata log, and certificate are distributed under
`verification/replay/`. Their SHA-256 digests are, respectively,
`1ede9b18f60d57188b392770197b07fb8c7e7643579627bf60f6dda0735fd5b3`,
`6870156ad209e6f5b5a4ba0c3d3e7e020ff903908db493f9a5ca46009815ddce`, and
`0b9eb6a46dbcf5c5c17d09c96e72cddfafb333abb4331bb5aeffbf3a1bfc530b`. The log binds the
four replay/helper source hashes, start/finish times, closed input, network policy, individual exit
codes, and wall times.

After release sealing, the campaign-level named runner additionally executes
`sh replay/verify_all.sh full` against the complete `MANIFEST.sha256` and writes an external
certificate binding that manifest. That certificate is intentionally outside this folder: placing
a file containing the final package-manifest digest inside the package it authenticates would
create a self-reference. Any recipient can repeat the same manifest-bound check with:

```sh
sh replay/verify_all.sh full
```

Runtime and environment boundaries are stated in `BUILD.md` and `ENVIRONMENT.md`. A resource or
platform failure establishes no mathematical claim; only the exact `PASS` comparisons above do.
