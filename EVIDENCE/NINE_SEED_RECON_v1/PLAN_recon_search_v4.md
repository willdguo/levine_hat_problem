# Pre-execution plan — remaining eight independent seed searches v4

Status on creation: prepared, NOT authorized and NOT executed. The preceding registered v3 run compiled successfully and reported complete M1 discharge. This packet runs only the other eight literal seeds. No mathematical algorithm changes are made.

New named source: `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.cpp`, byte-identical to the original independently written source, SHA256 `3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a`.

New named runner: `EVIDENCE/NINE_SEED_RECON_v1/run_recon_search_v4.py`. Execute this file with Python, without inline-stdin source. It verifies the exact three mathematical inputs and source hash, compiles once with `/usr/bin/clang++`, and sequentially runs M2, M3, M4, M5, M6, N3, N7, and U. Each mathematical child is a fresh process with exactly one requested literal seed and a 120-second internal search limit.

Expected work is eight exhaustive canonical extension traversals with exact partial-score pruning and independent final-class-count accounting. The completed M1 attempt took about ten seconds including compilation; expected aggregate time is under three minutes, but seed-dependent variation is unknown. Each compilation has a real 30-second subprocess timeout. Each of the eight search children has a real 140-second external subprocess timeout and the source's 120-second internal limit, checked every 4096 assignments. Each child timeout is capped further by remaining time under a 1200-second global runner deadline. The maximum allocated subprocess time is `30+8*140=1150` seconds. Every subprocess has `stdin=subprocess.DEVNULL`, and Python kills and waits for a timed-out child. The tool invocation must yield promptly so ongoing work can be communicated; tool yielding is not relied on as a timeout.

Each bit-enumeration call uses at most `2^22` representatives. The completion recurrence has bounded finite domain. The wrapper continues to later seeds if a previous seed is incomplete and preserves each outcome; the final exit is zero only if all eight child exits were zero. It never interprets successful work counters or a timeout as theorem completion.

New output paths, required absent initially and immutable thereafter:

- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.compile.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.run.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.M2.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.M3.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.M4.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.M5.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.M6.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.N3.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.N7.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.U.log`.

Checked mathematical inputs:

- `STATEMENT.md`: `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`: `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c`.
- `CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md`: `afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792`.

For each child, exit 0 reports full discharge by this implementation; exit 5 means incomplete, exit 4 records an unproved full-depth leaf, exit 3 means failed accounting, and external timeout gives 124. No result promotes any theorem. Register the exact source/runner/plan hashes with root and await explicit authorization before any compile or search. Existing runners and outputs remain untouched.
