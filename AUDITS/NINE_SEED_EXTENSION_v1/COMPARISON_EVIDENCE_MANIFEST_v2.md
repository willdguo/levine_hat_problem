# Comparison evidence manifest v2

Status: candidate provenance record; no promotion. Exact comparison: `NINE-SEED-EXTENSION-001` v1 with `RECONSTRUCTION_v1.md`.

Frozen on 2026-09-14T18:06:04.130252+00:00. The original comparison input manifest is immutable and contains the complete authorized external bundle. All thirty-eight assigned file contents were inspected, directly or via exact parsing/byte equality of duplicated or repeated content; the two reconstruction source copies were compared byte for byte. Empty compile/math logs were checked as empty bytes. No further external mathematical input was added.

The only new mathematical execution was one invocation of `run_check_certificates_v1.py`, which ran the newly authored `check_certificates_v1.py` once with closed stdin and an external timeout. Root was notified before execution. The run returned zero and its output reports `COMPARISON_FINITE_CHECK_PASS seed_domains=9 paired_final_class_entries=153`. No historical search, source, runner, binary, or plan was executed. Historical plans and binaries remained uninspected reported provenance.

The preceding hashing, manifest creation, and structured display of already authorized output files were administrative reading operations. No source or supplied artifact was mutated. No prior verification record, registry, failed-route record, checklist, or search transcript was read; no other agent or public source was consulted. Only assignment instructions and operational messages were exchanged with root.

| Newly created or read-back artifact | SHA256 |
|---|---|
| `AUDITS/NINE_SEED_EXTENSION_v1/COMPARISON_INPUT_MANIFEST_v2.md` | `699c459d3806800d2e8ad5f4a1cb5e32d780e36d514327a8eae4679850cd15e2` |
| `EVIDENCE/NINE_SEED_COMPARE_v2/check_certificates_v1.py` | `ec9b227a9d1a5098027942728a3ec23fa9bb2e7351443ab603c85a9c8b0fe8b3` |
| `EVIDENCE/NINE_SEED_COMPARE_v2/run_check_certificates_v1.py` | `000deb46ef826ca5f80d8a955367820134797137c8a30a513eaf2f6860d7a4ad` |
| `EVIDENCE/NINE_SEED_COMPARE_v2/PLAN_check_certificates_v1.md` | `d83190526d4330595066b4239985565a900db3055a4ad7b0680c7de8404a572b` |
| `EVIDENCE/NINE_SEED_COMPARE_v2/check_certificates_v1.output.log` | `91f6ba5c7f89a66de67cbe523ace35b5a445878d26c367d514fccfa83ffef6bb` |
| `EVIDENCE/NINE_SEED_COMPARE_v2/check_certificates_v1.run.log` | `626aa40f7cbdef96a95e63e10fa02ab8ffc20b117be6725a3eb5236b05b2192a` |
| `AUDITS/NINE_SEED_EXTENSION_v1/COMPARISON_v2.md` | `a42131d89628bc7452ce8458fd4d15f86ae745dbf3020ca1cfa91e585d261a9a` |
