# BASE reader-guide correction — version 1

Status: **candidate** administrative correction only. No theorem, mathematical source, original proof, completed output, certificate, archive or claim contract is modified or reclassified.

The frozen `READER_GUIDE_DRAFT_v1.md` incorrectly instructed byte comparison of `W5_complete_local_orbit_summary_v1.json` after a fresh scratch replay. The exact included source `EVIDENCE/LOCAL_STRUCTURE/W5_complete_local_orbits_v1.py`, at its summary construction, stores absolute input paths in `inputs.W4.path` and `inputs.W5.path`. Those fields change when source files are replayed in the required scratch project. This is a replay-instruction defect, not a mathematical failure.

Use `READER_GUIDE_DRAFT_v2.md`. It retains exact byte comparison for the five path-independent local witness/summary/member payloads and explains the two expected path-field differences in the complete-orbit summary. All other summary fields remain subject to comparison. Existing program logic and proof obligations are unchanged. No new mathematical verifier, filter, algorithm, replay or computation was executed to make this correction; the only new observation is the literal absolute-path output assignment in the existing source.

The original guide and `SHA256SUMS_v1.txt` remain byte-exact historical files. `SHA256SUMS_v2.txt` is the superseding complete base manifest, including all retained v1 files and these added documents; it excludes only itself. The original byte-copy result remains an accurate record of the original freeze. The new administrative result records this exclusive amendment.
