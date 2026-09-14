# MANY_CLASSES registered compression-discovery report v1

Status: **self-audited**. Same-author bounded discovery, zero independent-wave credit. This is neither a proof of compression nor an independently verified calculation.

## Registration and exact execution

Root sent a procedural authorization message stating that it had reviewed the complete source, v2 runner, and v2 plan and registered the stated run in REGISTRY before execution. This worker did not read REGISTRY or any prohibited route content. The authorization allowed exactly one invocation of the named v2 runner and no extra source/program or rerun.

The only mathematical execution was the registered invocation of `/usr/bin/python3 EVIDENCE/MANY_CLASSES/run_compression_search_v2.py`. The runner compiled `compression_search_v1.cpp` and invoked that compiled program once with the registered result path. No unregistered diagnostic, mathematical postprocessing, or rerun followed. Subsequent tools only read or hash the outputs and write this report.

The actual pre-execution input hashes recorded in the receipt are:

| Input | SHA-256 |
| --- | --- |
| `compression_search_v1.cpp` | `0a122e158bd1fc6b0940b423baaf4ea727d9defd6808f0e0f311c007164ad9ea` |
| `run_compression_search_v2.py` | `799b13713c669dd520bf0e825c213c2d960a5a689aa218e8029f8e60e7273d7a` |
| `COMPRESSION_DISCOVERY_PREREG_REQUEST_v2.md` | `7956e3e0514d3465aca46791453edf280f15cddf6b52b010d1412c4d42c8b667` |

All paths in the table are under `EVIDENCE/MANY_CLASSES/`.

## Observed result and limits

The source's derived checks passed for pi10's exact score, all 37 of its permitted merges, pi11's exact score, and all thirty local restrictions of those two fixed objects.

The discovery completed all 64 restarts and evaluated 4,865 candidate instances, including initial evaluations and mutations. These are not asserted to be distinct partitions. The seed was 314159265358979. No strict-loss witness was found. The stored best remained the analytic pi10 from the earlier deliverables:

    token classes, in S-0001 token order:
    [0,1,0,2,0,3,0,4,0,5,0,6,0,7,8,9,0,1,0,2,0,3,0,4,0,5,0,6,0,7]
    C = 10
    original A4 = 10682/1024 = 5341/512
    minimum original-minus-merged score = 0
    21 permitted merges have drop 38/1024 = 19/512
    16 permitted merges have drop 0

The retained object's local scores were 314/64 for normals 1 through 7 and 1271/256 for normals 8 through 15. Both values differ from 81/16, confirming all fifteen nonsharp restrictions under the admitted numerical/catalog equivalence. These exact arithmetic comparisons agree with, and do not elevate the status of, the analytic v1/v2 proofs.

The search's stored object is not a compression counterexample. Failure to discover another object is inconclusive for existential compression and for S-0001. The search returned only its best record; it did not preserve every sampled partition and cannot support claims about individual discarded states or complete partition coverage.

## Execution receipt

The receipt reports:

* Started: 2026-09-11T23:27:45.761360+00:00.
* Finished: 2026-09-11T23:27:47.337054+00:00.
* Compile exit code 0; no timeout; elapsed approximately 1.009 seconds.
* Executable exit code 0; no timeout; elapsed approximately 0.566 seconds.
* Overall elapsed approximately 1.575 seconds; final status `completed`.
* All stated limits were retained: 60 seconds compile, 180 seconds executable, 120 seconds internal discovery.

The source's result reports about 0.188 seconds within its own discovery interval, which excludes compilation and its preliminary analytic checks. Runtime speed supplies no mathematical conclusion.

## Preserved artifacts

* `EVIDENCE/MANY_CLASSES/compression_search_v2.result.json`, SHA-256 `684e9b66fee782101490df5c4499f7847f5017b0ac6a11e5d5720ce8f67d3a9f`.
* `EVIDENCE/MANY_CLASSES/compression_search_v2.log`, SHA-256 `3927d78e6d07e8ff75660e52d12edf1d5cbf9b62cd08c4cac844f19d57f84ca2`.
* `EVIDENCE/MANY_CLASSES/compression_search_v2.receipt.json`, containing the fixed input hashes, exit and timeout information, elapsed times, and output digests.
* `EVIDENCE/MANY_CLASSES/compression_search_v2.bin`, the compiled artifact, is preserved.

The analytical conclusion of `ADVERSARIAL_DELIVERABLE_v2.md` remains the substantive result: pi10 rules out uniformly strict improvement at high class count but has sixteen neutral compressions. The proposed weak compression statement remains open. No further execution is authorized by the completed registration, and none has occurred.
