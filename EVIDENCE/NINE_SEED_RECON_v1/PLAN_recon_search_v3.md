# Pre-execution plan — independent reconstruction search v3

Status on creation: prepared, NOT authorized and NOT executed. The authorized v2 runner was executed once and stopped at compilation before mathematical execution: the compiler found on PATH (Homebrew LLVM15) failed to find a standard header. Its logs are preserved. The present operational change selects `/usr/bin/clang++` explicitly. No mathematical algorithm changes are made.

New named mathematical source: `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v3.cpp`, a byte-for-byte copy of the independently written v1 source, SHA256 `3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a`.

New administrative runner: `EVIDENCE/NINE_SEED_RECON_v1/run_recon_search_v3.py`. Execute this named file with Python. No inline-stdin code is used. It verifies the three exact allowed mathematical input hashes and source hash, compiles the source with the explicit system compiler, and launches the M1 bounded search for 120 seconds of internal time.

Actual external subprocess timeouts are 30 seconds for compilation and 140 seconds for the mathematical subprocess, each capped by remaining time under a 180-second global deadline. Both subprocesses have `stdin=subprocess.DEVNULL`. Python kills and waits for a child that exceeds its timeout, and records the event. Expected total time is under 130 seconds, with at most 170 seconds allocated to subprocesses. No result is assumed.

Work is canonical extension traversal, exact enumeration of at most `2^22` class-bit representatives per reached partial partition, and completion counting separately by final class count. Internal time is checked every 4096 assignments. Search exhaustion and mathematical completion are different outcomes.

Fresh outputs, required absent at launch and thereafter immutable:

- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v3`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v3.compile.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v3.M1.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v3.run.log`.

Input hashes, checked before compilation:

- `STATEMENT.md`: `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`: `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c`.
- `CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md`: `afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792`.

Exit 0 means this implementation reports full discharge for M1 only; exit 5 is incomplete, exit 4 records an unproved full-depth leaf, exit 3 is failed accounting, exit 124 is external timeout. No status promotes a mathematical claim or covers the eight unrun seeds. Before executing, register the exact new source/runner/plan hashes with root and await explicit authorization. No old output is overwritten and no old runner is rerun.
