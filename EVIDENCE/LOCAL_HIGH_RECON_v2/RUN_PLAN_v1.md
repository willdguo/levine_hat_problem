# Registered-run request v1

Candidate proof-blind reconstruction of complete LHC-1. This plan is written before compilation or mathematical execution.

Source: `EVIDENCE/LOCAL_HIGH_RECON_v2/enumerate_v1.cpp`.
Runner: `EVIDENCE/LOCAL_HIGH_RECON_v2/run_enumerate_v1.py`.

Purpose: generate every orbit representative of every separated partition of fourteen tokens under the exact 2688-element GL(3,2)-by-H action, and evaluate the original objective exactly for every representative. The traversal is restricted-growth recursion, with symmetry pruning justified by an explicit lexicographically smaller fully known transformed prefix. All retained representatives, including all scores at most five, are emitted. An independent coverage certificate will subsequently verify the entire domain through disjoint full orbit sizes and the inclusion-exclusion/Stirling count; this run alone is not the completed reconstruction.

Finite runtime estimate: compilation under 60 seconds, enumeration ordinarily 1–30 minutes, conservative hard limit 7200 seconds. Compilation timeout is 120 seconds. The mathematical executable timeout is 7200 seconds. All subprocess stdin is `subprocess.DEVNULL`; no inline mathematical execution occurs. The runner enforces these timeouts and reports return codes.

Fixed outputs (must not preexist): `enumerate_v1.bin`, `representatives_v1.csv`, `enumeration_summary_v1.txt`, `compile_v1.stdout.log`, `compile_v1.stderr.log`, `enumeration_v1.stdout.log`, `enumeration_v1.stderr.log`, `enumeration_run_v1.json`, `enumeration_run_v1.sha256`. All are under `EVIDENCE/LOCAL_HIGH_RECON_v2/`. The runner hashes every source, runner, plan, binary, output, and log that exists at completion into the SHA-256 ledger. If a timeout or error occurs, its logs and partial outputs remain immutable and the run is not treated as complete.

Resources: one CPU process; in-memory group of 2688 permutations and complete representative records only, not the full labelled partition universe. No network, child agent, external mathematical input, or package installation. Compiler invocation only uses the named local source and standard C++17 library. The subsequent independent verifier will be a separately saved and registered source and runner.

Root operational advance registration is required before invoking the runner.
