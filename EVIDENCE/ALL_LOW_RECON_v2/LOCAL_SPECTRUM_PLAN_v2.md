# Proposed independent local spectrum computation v2

Status: proposed only, not compiled or executed. A separate operational registration and authorization is required.

Source: `EVIDENCE/ALL_LOW_RECON_v2/local_spectrum_v2.cpp`.

Runner: `EVIDENCE/ALL_LOW_RECON_v2/run_local_spectrum_v2.py`, invoked once using `/usr/bin/python3` with standard input `/dev/null`.

Scope: the same exact exhaustive rank-three separated partition enumeration as the completed v1 run, augmented to report the greatest exact score at most 5 in every (class count, graphic rank) cell, and counts equal to and greater than 5. The v1 run reports the unrestricted maximum; those cells with maximum greater than 5 need this additional exact information for the current all-low contract. The outcome is unknown and cannot by itself prove the global theorem. No files, external data, randomness, or mathematical inputs beyond the source's explicit rank-three definition are consumed.

Expected finite runtime: 20–60 seconds after the completed v1 baseline of about 17.4 seconds. Actual subprocess timeouts are 60 seconds for compilation and 180 seconds for execution. Every subprocess uses DEVNULL stdin. No repeated run or compiler substitution is authorized by this packet.

Output paths under this directory are `local_spectrum_v2_compile.stdout`, `local_spectrum_v2_compile.stderr`, `local_spectrum_v2_execute.stdout`, `local_spectrum_v2_execute.stderr`, `local_spectrum_v2.bin`, and `local_spectrum_v2_run.json`. The runner refuses existing binary/result files, opens logs exclusively, records return codes, elapsed times and timeouts, and hashes source, binary and each log. An incomplete or timed-out run supports no exhaustive conclusion. Operational authorization only is requested; mathematical help remains excluded.
