# W3 registered C>=10 pilot report v1

Status: self-audited partial certificate and runtime evidence. **No seed domain completed.** Root reported prior registration R-0011 after reading the full source/runner/plan. The exact command `python3 EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_runner_v1.py --mode high_pilot` was invoked once, with unchanged proposal hashes and a fresh output directory. No other mode or rerun executed.

## Outcome

All nine seeds stopped at their individual 1,000,000-node cap. Thus exactly 9,000,000 pair-boundary prefixes received exact loss evaluations. No lookup cap, update cap, wall-clock cap, compiler failure, or fatal error occurred. The source evaluated all 14,348,907 ternary words at all sixteen rows, or 229,582,512 row cases, and emitted table sum59,704,376. Every literal seed score matched its proposed expected numerator.

The source elapsed time was0.437114 seconds; the runner measured0.737417042022571 seconds for the mathematical subprocess. Compilation returned zero and both compile/math logs are empty. The verdict is exactly `INCOMPLETE_PILOT`, with zero completed seeds. These timings are measured runtime, not a guarantee of completion time for larger or structurally different branches.

| Seed | Exact evaluated nodes | Paired lookups | Pattern updates | Largest actual current C | Largest paired cube |
|---|---:|---:|---:|---:|---:|
| M1 | 1,000,000 | 70,243,280 | 158,428,384 | 12 | 2048 |
| M2 | 1,000,000 | 74,475,824 | 166,981,840 | 12 | 2048 |
| M3 | 1,000,000 | 68,539,696 | 154,986,944 | 12 | 2048 |
| M4 | 1,000,000 | 73,877,840 | 169,788,464 | 12 | 2048 |
| M5 | 1,000,000 | 74,676,752 | 167,202,576 | 12 | 2048 |
| M6 | 1,000,000 | 73,322,480 | 167,609,520 | 12 | 2048 |
| N3 | 1,000,000 | 99,912,256 | 222,772,576 | 12 | 2048 |
| N7 | 1,000,000 | 101,206,944 | 225,806,560 | 12 | 2048 |
| U | 1,000,000 | 155,615,872 | 346,175,808 | 13 | 4096 |

Each paired entry adds both actual class-bit assignments. Thus the largest actual evaluated cubes contain4096 assignments for M/N and8192 for U. This does not assert that the pilot reached a C=23 prefix. Its final-class counts nevertheless correctly include C=23 via the completion recurrence; the source has the full 2^22 paired-state capacity needed if a later traversal reaches23.

## Exact raw universe established by the registered runner

For one seed of each local class count:

| r | Every raw full extension | Full extensions with C>=10 | Unpruned paired lookups over the entire tree |
|---|---:|---:|---:|
| 5 | 54,842,962,680,385 | 22,102,160,668,417 | 26,159,417,348,107,472 |
| 6 | 286,551,104,244,401 | 161,123,722,194,737 | 198,419,223,365,327,840 |
| 7 | 1,363,729,957,204,481 | 997,786,563,051,905 | 1,415,144,473,661,216,192 |

There are six r=5 seeds, two r=6 seeds and one r=7 seed. The output summary saves every unpruned depth vector, every final-class vector, and the C>=10-feasible raw depth counts. Recurrence and the independently expressed chromatic-polynomial formula agree exactly for every C=0,...,23. This is a same-authored arithmetic cross-check, not independent audit.

## Complete retained partial census

Every unsafe count is zero **among the processed leaves**. Each seed's residual marker is `none_observed_in_incomplete_search`. The aggregate retained census is:

| Final C | Certified safe descendants | Exact still-pending descendants | Total scoped descendants |
|---:|---:|---:|---:|
| 10 | 2578943944758 | 642045607085386 | 644624551030144 |
| 11 | 1125259811109 | 481744704568219 | 482869964379328 |
| 12 | 317442249677 | 231381151135283 | 231698593384960 |
| 13 | 59620508105 | 74188256406231 | 74247876914336 |
| 14 | 7582719779 | 16362129942909 | 16369712662688 |
| 15 | 656812058 | 2533529023990 | 2534185836048 |
| 16 | 38495066 | 278850864102 | 278889359168 |
| 17 | 1492213 | 21920340043 | 21921832256 |
| 18 | 36419 | 1226510413 | 1226546832 |
| 19 | 504 | 48190416 | 48190920 |
| 20 | 3 | 1292541 | 1292544 |
| 21 | 0 | 22430 | 22430 |
| 22 | 0 | 226 | 226 |
| 23 | 0 | 1 | 1 |

The source/runner additionally reconciled this identity separately for each of the nine seeds and each final C. The distinct partial prefix antichains justify the safe charges; pending is not counted as safe. Global classes C<=9 were outside this pilot's specified domain. The all-low-local branch remains outside every nine-seed extension domain.

## Evidence binding and next exact run

Artifacts are in `EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_high_pilot_v1`:

- `output.jsonl`: SHA256096f1124e5b9cd7a43fef55ea416f71bb73c95acfad3bd6c7aea0948c91a27ae.
- `summary.json`: SHA25607b8b2e1ee06b8929831ada0489a72105e3db1234612c0dcf5221534c54498f3.
- `extension`: SHA2567c00060b6bb8b09115d01eb93454d41d5527e75d0f3f147be2567bbc58b1eb52.
- `certificate.json` records the exact source/runner/plan hashes, command, closed stdin, output hashes, exit codes and times.

The decisive next run proposed to root is the unchanged runner's `--mode high`, with the already documented one-billion-node per-seed caps, two-trillion lookup caps, eight-trillion update caps,1500-second internal and1560-second outer limits. It still requires separate advance registration. It should be considered because the pilot traversed nine million nodes quickly, not because an incomplete sample proves that all remaining branches are safe or cheap. A later unrestricted `--mode full` is a further separate registration and obligation. No additional run was authorized or invoked by writing this report.
