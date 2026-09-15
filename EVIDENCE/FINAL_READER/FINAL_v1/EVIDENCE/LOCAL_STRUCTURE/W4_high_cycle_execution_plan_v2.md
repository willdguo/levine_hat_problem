# W4 high-cycle execution plan — v2 compiler correction

The registered v1 attempt failed during compilation because its Homebrew compiler did not locate the system string.h header. No classifier binary ran and no mathematical enumeration occurred. The exact failed log and certificate remain unchanged under their v1 names.

The mathematical source remains W4_high_cycle_classifier_v1.cpp, SHA256 ab88589041007126163ca9c3f524c8acd7a8880525939d24410fa71ff2bc90ea. The complete coverage proof, expected 2,124,855 raw leaves, canonical-graph bound, estimated runtime, 600-second mathematical timeout, and all mathematical reductions remain precisely those of W4_high_cycle_execution_plan_v1.md. No source change was needed.

New runner: W4_high_cycle_runner_v2.py. It uses the system compiler and SDK paths reported by xcrun, with an explicit -isysroot setting. Compilation still has a 120-second timeout and retains assertions. Outputs are the v2 binary, W4_high_cycle_witnesses_v2.jsonl, W4_high_cycle_summary_v2.json, W4_high_cycle_run_v2.log, and W4_high_cycle_certificate_v2.json. As before, existing outputs cause refusal and all commands, statuses, digests, and timings are recorded.

This correction must be registered with root before its runner is executed. The earlier failure is not a mathematical result and is not hidden or overwritten.
