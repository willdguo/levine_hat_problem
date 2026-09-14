# Pre-execution plan — independent coverage and literal-input check v1

Status on creation: prepared, NOT authorized and NOT executed. All nine registered search outputs have completed with exit zero. This new mathematical checker is separate from the search algorithm and uses an independently derived inclusion-exclusion formula to count extensions at every final class count. It does not import or execute the search source.

New source: `EVIDENCE/NINE_SEED_RECON_v1/coverage_check_v1.py`, SHA256 `7d4d5a44925cb84ce4ff1c9a593714241f5a0e48ead6684d46184f861ef82cf8`.

New administrative runner: `EVIDENCE/NINE_SEED_RECON_v1/run_coverage_check_v1.py`. The runner invokes that named source once with a real 30-second subprocess timeout and `stdin=subprocess.DEVNULL`; Python kills and waits for a timed-out child. No compile and no inline-stdin program are involved. Expected runtime is under one second; the bound is 30 seconds.

Expected work: parse the nine literal seed rows from the permitted contract and the literal initializer rows from the independently written reconstruction source; compare exact endpoint orientation and class count; compute inclusion-exclusion counts using arbitrary-precision integer arithmetic for r=5,6,7 and k=0,...,16; parse all nine reconstruction logs; verify exactly the contracted 17 final class counts per seed; require every total and discharged count to equal the independent count, every unresolved and bad count to be zero, and every final status to be complete. This is 153 final-class-count comparisons and nine literal seed comparisons. The formula is proved in `AUDITS/NINE_SEED_EXTENSION_v1/RECON_COVERAGE_ARGUMENT_v1.md`; the checker does not read that document.

New immutable outputs, required absent initially:

- `EVIDENCE/NINE_SEED_RECON_v1/coverage_check_v1.output.log`.
- `EVIDENCE/NINE_SEED_RECON_v1/coverage_check_v1.run.log`.

Actual input hashes are fixed in the source and checked before its mathematical work:

| Input | SHA256 |
|---|---|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md` | `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c` |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md` | `afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792` |
| `recon_search_v3.cpp` and `recon_search_v4.cpp` in this evidence directory | `3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a` |
| `recon_search_v3.M1.log` | `4d6c2c5a1ea133e7a8f69f878ec679bc9f9e11ae14bb456d10f1be84d68af43c` |
| `recon_search_v4.M2.log` | `c6eb426f65b3cd75c3deee274d3ac5c7ab7c813b016fa7ce36658783879dbe79` |
| `recon_search_v4.M3.log` | `355ffee98191cecc129653023698f1e01e4f41aa4e6de7f3a98cf80587b63674` |
| `recon_search_v4.M4.log` | `492d7eb028138fccd109fae393364bf5e3b9c0c66da6ad894416cdcb48d2f12c` |
| `recon_search_v4.M5.log` | `8482ce2e02cbe1cae557142f6287638d45f5f58eaa17720d6cc83fa8e7c3a839` |
| `recon_search_v4.M6.log` | `8295a7508893ce09386ab3638b0b8fcbccc4429f9e35931844c2c855480eb3ad` |
| `recon_search_v4.N3.log` | `31a74b80aba6e0e5d03efb58057a50b934b7bfe9333efad1cf823d5c705bb746` |
| `recon_search_v4.N7.log` | `897d00eecdae73ee11ca374e305ab9d16e004e4246776814375e06bb13964d5f` |
| `recon_search_v4.U.log` | `75cf5871327cc6102f61928141f45abea6757022f5e0afd55ca4fbee417b210a` |

Exit zero means the independent arithmetic comparison and literal checks passed; nonzero or timeout is a failed or incomplete check. Success alone does not promote the reconstructed theorem. Send exact source/runner/plan hashes to root and await explicit advance registration before running. No existing output is modified.
