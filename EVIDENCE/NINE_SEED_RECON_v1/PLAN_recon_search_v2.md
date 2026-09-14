# Pre-execution plan — independent reconstruction search runner v2

Status on creation: prepared, NOT authorized and NOT executed. The source and mathematical work are unchanged. The unexecuted v1 runner and plan are preserved. This version supplies actual subprocess timeouts as requested by operational review.

Mathematical source: `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v1.cpp`, SHA256 `3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a`.

New administrative runner: `EVIDENCE/NINE_SEED_RECON_v1/run_recon_search_v2.py`. Execute only this named file with Python; no inline-stdin source or mathematical command is used. The runner reads the exact three allowed input files solely for their required hash checks, checks the mathematical source hash, compiles it, and performs one M1 search with the source's 120-second internal deadline.

The runner imposes an actual 30-second `subprocess.run` timeout on compilation and a 140-second timeout on the mathematical subprocess, both with `stdin=subprocess.DEVNULL`; both timeouts are also capped by time remaining under a 180-second global runner deadline. On subprocess timeout, Python kills and waits for the child and records the timeout. Thus the mathematical subprocess has both its internal 120-second limit and an external 140-second watchdog. Expected total time is under 130 seconds; maximum assigned subprocess time is 170 seconds, subject additionally to the global remaining-time cap. No result is assumed.

Work: bounded canonical extension traversal, exact bit-assignment evaluation on reached partial partitions, and independent completion counts by final class count. At most `2^22` assignments occur in a single bound call, with an internal time check every 4096 assignments. After the search deadline, only bounded completion-accounting work remains. A complete accounting total with unresolved entries is incomplete evidence.

New outputs, required absent on launch and immutable thereafter:

- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v2`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v2.compile.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v2.M1.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v2.run.log`.

The three allowed mathematical input hashes are recorded in the runner and required to match before compilation:

- `STATEMENT.md`: `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`: `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c`.
- `CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md`: `afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792`.

Exit 0 denotes complete discharge reported by this implementation for M1 only; exit 5 is incomplete, exit 4 records an unproved full-depth leaf, exit 3 is failed accounting, and exit 124 is an external subprocess timeout. No exit promotes any mathematical claim, and eight other seeds are outside this first run. Send this source/runner/plan packet's exact hashes to root and await explicit advance registration before execution.
