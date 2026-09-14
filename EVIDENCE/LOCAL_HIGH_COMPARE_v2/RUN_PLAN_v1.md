# Comparator operational run plan v1

Status: awaiting explicit advance registration. This plan authorizes no run by itself.

Purpose: exact LOCAL_HIGH_CATALOGUE_v2 candidate proof v2 / reconstruction v1 comparison. Inputs are exactly the 47 files pinned by COMPARISON_ASSIGNMENT_v1.md; references inside them are not followed. The runner administratively rechecks every pinned input before work. Mathematical program reads are the listed original representatives CSV, author witnesses/members/summary, reconstruction catalogue/certificates/summary, and personally created replay outputs only.

All files below are under EVIDENCE/LOCAL_HIGH_COMPARE_v2. The three replay sources are new immutable byte-identical copies of the permitted high classifier, low classifier and reconstruction verifier respectively. This is an explicit new replay, not a claim of historical original binary/plan inspection. compare_v1.py is a new exact full-object comparison and witness-expansion checker. No original output can be overwritten.

| New registered source/runner | SHA256 |
|---|---|
| replay_high_v1.cpp | ab88589041007126163ca9c3f524c8acd7a8880525939d24410fa71ff2bc90ea |
| replay_low_v1.cpp | 307e17d7570dfa6f1953b2d6bcc6109ed8e23ba0a3a65f4ef50bd894d144f48a |
| replay_verify_v1.cpp | a80b731ab2b967e220e2c56ae7d010a7cb1e03bc27a2d56ad2388c4e10937160 |
| compare_v1.py | a8ffd6d5f11733d31ef247167d0cfd61ca9d45c89f4a3aba1fe3cf550c8622d2 |
| run_compare_v1.py | dd4251bcb0a15d4085ecdc47710377e418461b3291640ad8d907fcb48e9c2b36 |

Execute exactly once after root registration: python3 EVIDENCE/LOCAL_HIGH_COMPARE_v2/run_compare_v1.py. No inline mathematical source. Compiler is /usr/bin/xcrun --sdk macosx clang++ -O3 -std=c++17; no NDEBUG. Three compiles have actual 120-second subprocess timeouts each. Each of the high, low and verifier executables has an actual 120-second timeout. The Python comparison has an actual 60-second timeout. Every subprocess stdin is DEVNULL. The script catches failure and retains receipts/logs; nonzero exit remains failure.

Finite cost: high and low have respectively 2,124,855 and 2,406,417 raw seven-edge leaves. Their proven graph and orientation bounds are in the allowed candidate. The verifier processes 27,329 representatives times 2,688 token actions (73,460,352 transforms), at most 14 tokens each, plus finite exact scores through C=14, and directly scores the 21,392 high members. The Python comparison reads all retained records (1,337 witnesses, 21,392 members, 27,329-orbit certificate only as byte replay comparison), expands at most 1,337*128 orientation images, and uses exact tuple dictionaries and rational fractions. The allowed previous run receipts give seconds-scale completed runtimes; expected whole run below 30 seconds and below 1 GB memory. The enforced per-stage maximum is 780 seconds plus finite administrative hashing/I/O. No loop is open-ended, no search extension is included, and timeout/failure requires a new version/registration rather than retrying or overwriting.

Outputs: high_v1.bin, low_v1.bin, verify_v1.bin; high_witnesses_v1.jsonl, high_summary_v1.json, low_witnesses_v1.jsonl, low_summary_v1.json; replayed_orbit_certificate_v1.csv, replayed_catalogue_v1.csv, replayed_verification_summary_v1.txt; comparison_result_v1.json; comparison_run_v1.json; comparison_evidence_v1.sha256. Each stage compile_high, compile_low, compile_verify, run_high, run_low, run_verify, compare has separate NAME_v1.stdout.log and NAME_v1.stderr.log. All paths are under the comparator directory. Refuse if any output exists. The final SHA256 ledger records actual new sources, runner, this plan, binaries, all outputs, receipt and logs. This replay confirms finite output reproducibility and complete object identity; it does not alone decide exact mechanism agreement, which requires the written mathematical comparison.
