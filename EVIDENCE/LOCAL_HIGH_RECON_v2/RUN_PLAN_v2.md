# Registered-run request v2

Candidate; replaces only the operational compiler selection and output names in the unexecuted v1 plan. The mathematical source remains exactly `enumerate_v1.cpp`, SHA-256 `c63ec961e745c37122ef457898e8e64e509ef93a5e83c6593506b0a4253dd4d9`. Runner: `run_enumerate_v2.py`. All paths below are under `EVIDENCE/LOCAL_HIGH_RECON_v2/`.

Purpose: enumerate canonical restricted-growth partitions of all fourteen tokens satisfying the seven separation conditions; safely prune a partial tuple only when an explicitly transformed known prefix is lexicographically smaller; apply the full 2688-element group and directly score every retained orbit minimum with all class assignments and all eight rows. Retain every representative regardless of score. Complete coverage and scores will subsequently be verified by a separately registered implementation.

Operational correction supplied by root: use `/usr/bin/xcrun --sdk macosx clang++ -O3 -std=c++17` to select the system SDK explicitly. No v1 compiler or mathematical executable has run. Estimated compilation under 60 seconds and enumeration 1–30 minutes. Actual compiler timeout is 120 seconds and mathematical executable timeout is 7200 seconds. All subprocess stdin is DEVNULL. One CPU process and representative records only in memory; no network or external mathematical input.

Fixed outputs, refused if already present: `enumerate_v2.bin`, `representatives_v2.csv`, `enumeration_summary_v2.txt`, `compile_v2.stdout.log`, `compile_v2.stderr.log`, `enumeration_v2.stdout.log`, `enumeration_v2.stderr.log`, `enumeration_run_v2.json`, `enumeration_run_v2.sha256`. Source, runner, plan, binary, outputs, and logs are SHA-256 hashed by the runner on completion or failure. Every artifact, including partial output, remains immutable. Nonzero return, timeout, or failure cannot be called complete.

Requires explicit advance operational registration from root before invoking the runner. v1 source/runner/plan remain preserved and unexecuted.
