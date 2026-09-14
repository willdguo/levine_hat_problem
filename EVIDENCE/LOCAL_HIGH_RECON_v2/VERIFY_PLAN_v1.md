# Independent certificate verification plan v1

Status candidate. This is independent reconstruction code, written from the three allowlisted definitions and the reconstruction's own mechanism. No author's proof or artifact is read. It is a different mathematical algorithm within this same proof-blind reconstruction, not a separate-family audit.

Source: `verify_v1.cpp`; runner: `run_verify_v1.py`; all paths in this plan are under `EVIDENCE/LOCAL_HIGH_RECON_v2/`.

Input: only this reconstruction's `representatives_v1.csv`. The verifier enumerates GL by filtering all 512 binary matrices for bijectivity and H by the literal XOR condition, independently of the enumerator's basis-image and translation/complement construction. It forward-transports tokens and canonicalizes full resulting partitions. It constructs every recorded representative's entire orbit, independently checks its minimum and distinctness, and compares the sum of its orbit size at each class count against an inclusion-exclusion count using the Stirling recurrence. Thus its accepted disjoint domain subsets must cover every separated partition, validating all exclusions independently of the generator and its prefix pruning.

For every representative, a separate subset-dynamic-programming evaluation of the original eight-row objective must exactly match the recorded score. The verifier constructs all fourteen seed orbits, checks each seed's original score and stated orbit size, checks pairwise disjointness and complete equivalence with every above-five representative, independently directly scores every retained catalogue member, and generates the literal five-template sharp catalogue using its individual parity conditions for exact set comparison.

Finite runtime estimate: compile under 60 seconds; verification ordinarily 1–30 minutes; conservative hard limit 7200 seconds. Actual compilation timeout is 120 seconds, execution timeout is 7200 seconds. All stdin is DEVNULL. The process uses one CPU and stores one orbit's images plus the complete 21392-member high catalogue and one set of representative keys; it does not store the full labelled universe. No network or outside mathematical input.

Fixed outputs, required not to preexist: `verify_v1.bin`, `orbit_certificate_v1.csv`, `catalogue_v1.csv`, `verification_summary_v1.txt`, `verify_compile_v1.stdout.log`, `verify_compile_v1.stderr.log`, `verification_v1.stdout.log`, `verification_v1.stderr.log`, `verification_run_v1.json`, `verification_run_v1.sha256`.

The runner hashes the exact input, source, runner, plan, binary, outputs, and logs. All outputs and partial outputs are immutable. A nonzero exit, assertion failure, timeout, incomplete count, unexpected high orbit, incorrect seed, or catalogue mismatch is a failed reconstruction boundary and cannot be treated as a success. The source and runner require explicit root advance operational registration before compilation or execution.
