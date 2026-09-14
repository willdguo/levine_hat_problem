# Proposed independent local spectrum computation v1

Status: proposed only; compilation and execution have NOT been run or authorized.

Purpose: independently enumerate all separated rank-three partitions, and record the greatest exact local score by original surviving class count C and graphic rank r. This may supply local deficits large enough to complete the C=6,...,16 cases left open in reconstruction work v2. It is exploratory and no outcome is assumed. It does not enumerate the global theorem's objects and cannot alone establish that theorem.

Source: `EVIDENCE/ALL_LOW_RECON_v2/local_spectrum_v1.cpp`.

Runner: `EVIDENCE/ALL_LOW_RECON_v2/run_local_spectrum_v1.py`, invoked using `/usr/bin/python3` with standard input `/dev/null`.

Inputs: no mathematical file inputs. The source uses only the rank-three token and score definitions in the pinned statement/contract. Restricted-growth class assignments in token order enumerate each set partition exactly once; the complementary-token check excludes precisely non-separated partitions. For each partition it enumerates every fair class-bit assignment by Gray code, includes all eight rows, and sums integer maxima. Scaling by 2^(14-C) represents every score with exact denominator 16384. A seven-edge disjoint-set computation determines graphic rank. Results include counts and a maximizing labelled partition per populated (C,r) cell.

Expected finite runtime: compilation under one minute; full enumeration approximately 10–60 minutes on one CPU, with a hard execution timeout of 3600 seconds. This is an estimate, not a benchmark. The runner imposes actual 60-second compilation and 3600-second execution timeouts and sets subprocess stdin to DEVNULL. An outer invocation should impose a 3700-second timeout if available. No restarts or compiler changes are preauthorized by this packet.

Immutable outputs: `local_spectrum_v1_compile.stdout`, `local_spectrum_v1_compile.stderr`, `local_spectrum_v1_execute.stdout`, `local_spectrum_v1_execute.stderr`, `local_spectrum_v1.bin`, and `local_spectrum_v1_run.json` under the same evidence directory. The runner refuses existing result/binary paths, opens logs exclusively, records timings/return codes/timeouts, and hashes source, binary, and every log. A timed-out run is incomplete and supplies no exhaustive conclusion.

Operational advance registration and explicit authorization from root are required before invoking the runner or compiler. No mathematical feedback is requested or permitted.
