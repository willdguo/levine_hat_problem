# Immutable hostile input and evidence manifest — LHC-1 v2

This manifest belongs only to HOSTILE_v1.md in this audit directory. All listed values are actual SHA256 digests, initially checked against the hostile allowlist and rechecked after the sole authorized run. The report digest is `27143fcaedd708941a0036bb589b073426da257392ce0ed99c73399b53479428`. Paths are relative to the workspace `/Users/williamguo/Documents/codex/Levine Hat Problem`.

## Every external file input

Exactly the assignment plus its 22 allowed mathematical/appendix files were read or processed. All hashes agree with the fixed assignment. The candidate, contract, S and checklist were read fully; all three sources/runners, certificates and logs were read fully; classifier summaries were inspected; complete witness/member payloads and the complete orbit summary were fully processed by the registered checker. The U member at line 20074 was additionally inspected directly. Hashing a whole file is not represented as manual inspection of every record.

| File | Actual SHA256 |
|---|---|
| AUDITS/LOCAL_HIGH_CATALOGUE_v2/HOSTILE_ASSIGNMENT_v1.md | f0699551acc46ee884a504e0a4a706f37799638b59e0179be1f1bbae411e6e01 |
| AUDIT_CHECKLIST.md | 00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200 |
| CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md | 22d1ae4df759c3b3bb7737e48cda0d9b5638e5b079a53525586a7e2d590194a6 |
| CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md | 1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a |
| EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_certificate_v2.json | 20dc65a254561947f7ddb023d866d851345132d1a7379213293b3151a5fd4325 |
| EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_classifier_v1.cpp | ab88589041007126163ca9c3f524c8acd7a8880525939d24410fa71ff2bc90ea |
| EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_run_v2.log | 90c413c62f5ef5a5e74684ddbfd45b49c65d8552b2401033c5bd30ecb7172a4a |
| EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_runner_v2.py | 0da542ef63002286fcccda44873c49727e0e36b8233c30ca9188d9e91cc1cf41 |
| EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_summary_v2.json | e3f810a82a60c333f4ed10125768a6116e687f8c2976d6dc4097a9c38a112ee7 |
| EVIDENCE/LOCAL_STRUCTURE/W4_high_cycle_witnesses_v2.jsonl | ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94 |
| EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbit_members_v1.jsonl | 58afa559539bd12474763ed55289f9ae37c42b7daf0fbba6dde0b25e63a84fde |
| EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbit_summary_v1.json | 7f46139a1c9900dab38d5eed0242393530fdaaf715f4c0d46966bde194610478 |
| EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbits_certificate_v1.json | d27926cea9fe9d1fb03f72b27b8728b78e70445654c98fc9ba5ba05b9e172089 |
| EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbits_run_v1.log | 7a59d135c5625ff5c7a660a22b76c543cd72224b83ab8957efdf04e457b219f6 |
| EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbits_runner_v1.py | 320dc915710742b27c02d530d4a4e426d28726b924e505f551c69a86d742ad40 |
| EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbits_v1.py | 76ed7efd7f32544739af96eda506cb9f4e7a2ec79ba6472bb9c4776496869882 |
| EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_certificate_v1.json | d3316f5212c7709f17cc6e67badb9d0d74e9d18cd16b02c88672e63e32b98b0d |
| EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_classifier_v1.cpp | 307e17d7570dfa6f1953b2d6bcc6109ed8e23ba0a3a65f4ef50bd894d144f48a |
| EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_run_v1.log | e4ee90b618d0a9cabb3ce1784db28d0047fda7ea0a609227c76514ae12c7be9d |
| EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_runner_v1.py | 52960e294d18f38c8ea83f6c67776a95be5a36a3210f198db61317ea14ae49b1 |
| EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_summary_v1.json | ae0edbf88b1bc733b409ad853e238550951acb0a8f0bd315eba62de314d63de2 |
| EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_witnesses_v1.jsonl | c750d0b006da0c6dcb2290337d2875f6b7d1b96e2f43708cae0d0d6c33947e42 |
| STATEMENT.md | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |

## Every new audit artifact read, executed, generated or hashed

The first six files below were created before execution and pinned for registration. The three replay sources are byte-identical copies of the allowlisted originals. Original output-like names refer only to the new EVIDENCE/LOCAL_HIGH_HOSTILE_v2 directory. No original runner, plan, binary or unlisted artifact was read or executed. The new verifier source is proof-aware and is not represented as blind reconstruction. The manifest itself is intentionally not self-hashed inside itself; its digest is delivered separately.

| File | Actual SHA256 |
|---|---|
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_high_source_v1.cpp | ab88589041007126163ca9c3f524c8acd7a8880525939d24410fa71ff2bc90ea |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_low_source_v1.cpp | 307e17d7570dfa6f1953b2d6bcc6109ed8e23ba0a3a65f4ef50bd894d144f48a |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_orbit_source_v1.py | 76ed7efd7f32544739af96eda506cb9f4e7a2ec79ba6472bb9c4776496869882 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_plan_v1.md | 224b0b4aa511cc4463373f471ec33527a1b1e9ab4f0b87fb306ee424e4249156 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_runner_v1.py | 7ebc7e9cdb959c98507052985b1dce07b60e93fa42820a564381246193c7b0ca |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_verify_v1.py | 6dc528dc49ea4b979b5d48fc5d569822fcda8d6ed541166bbdd28ca7c3eff80e |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/W4_high_cycle_summary_v2.json | e3f810a82a60c333f4ed10125768a6116e687f8c2976d6dc4097a9c38a112ee7 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/W4_high_cycle_witnesses_v2.jsonl | ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/W5_complete_local_orbit_members_v1.jsonl | 58afa559539bd12474763ed55289f9ae37c42b7daf0fbba6dde0b25e63a84fde |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/W5_complete_local_orbit_summary_v1.json | 7bb1092d961ca2db5c7437b540c36c8df6998a33a13b2e1148dab1c03fee2146 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/W5_low_cycle_summary_v1.json | ae0edbf88b1bc733b409ad853e238550951acb0a8f0bd315eba62de314d63de2 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/W5_low_cycle_witnesses_v1.jsonl | c750d0b006da0c6dcb2290337d2875f6b7d1b96e2f43708cae0d0d6c33947e42 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_high_v1.bin | 0380da1b274b7140fdee047d8decc7990a618efd890efa0dd9d703dfffd5eda9 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_low_v1.bin | 87293377b6640f4bd045a3ff225ab801c2a0dd4029a5f73726a2ebfd6f951f00 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_run_v1.log | 8617745102f1af0cb14705f5c4759897e14a0e759bd07412c3e79cf6a8c317a1 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_verification_v1.json | e1fe1e6b03a5a3f636bf662501f127e47e48b43ffb4ada71c2e52f05a39f5be8 |
| EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_certificate_v1.json | da7fa66931a41b166d72156bf3d223f3b610f2c9c205fd47ce6ed91a45eee640 |
| AUDITS/LOCAL_HIGH_CATALOGUE_v2/HOSTILE_v1.md | 27143fcaedd708941a0036bb589b073426da257392ce0ed99c73399b53479428 |

## Non-file inputs, authority, and exact execution

The initial root task message identified this isolated hostile role and the exact assignment. Subsequent root communication supplied operational authorization only. The root authorization read:

> Root fully read all new source/runner/plan, rehashed sixfiles, checked copiedsource bindings to previously full-read exact originals, and registered complete scope/costs/timeouts/outputs in REGISTRY beforeexecution. Authorize ONCE PYTHONOPTIMIZE=0 /Library/Frameworks/Python.framework/Versions/3.11/bin/python3 -I EVIDENCE/LOCAL_HIGH_HOSTILE_v2/hostile_runner_v1.py. Your original filenames inside fresh own directory are authorized outputs, originals untouched. No other run. Preserve all outcomes and finish exactversion AC9 hostile audit with provenance limits; no promotion.

The registry was not read by this agent. Registration is supported here by root's explicit message, not by an independently inspected registry. Exactly the authorized command was invoked once; ordinary session polling then obtained its completion. No additional mathematical run or compilation occurred. The certificate records all six subprocess commands, actual durations, limits and output hashes. Every subprocess used stdin DEVNULL, checked exit status and wrote to the named log. The parent Python used isolated mode and PYTHONOPTIMIZE=0; C++ compilations used -UNDEBUG.

Runtime/tool dependencies were the selected Python 3.11 interpreter and its standard library, the explicit system clang++ and macOS SDK, and administrative filesystem/hash tools. They supply execution infrastructure rather than mathematical claims. Their individual runtime/library bytes were not exhaustively inventoried or verified. The two new binary hashes are inventoried above. Root's mathematical discussion elsewhere, other agents' outputs and external mathematical material were not inputs.

## Isolation and provenance limits

No reconstruction brief, author manifest/change record, prior version, other audit, route, registry file, FAILED/PROVED, original plan, original binary, source archive, normative source outside the allowlist, internet source, child agent or outside helper was read or consulted. Mere references to forbidden files inside allowed sources were not followed. The original certificate's plan and binary digests remain observed historical fields, not fresh checks of those forbidden files. Historical compiler-failure/registration chronology was not independently verified.

All original allowed digests were unchanged at final recheck. The audit has a complete successful fresh source-bound run and full retained-output verification. Its provenance is same-family, source-aware hostile evidence; it does not confer proof-blind, different-family independent, or promoted status. The final verdict applies only to the bound local claim and does not resolve S-0001 by itself.

