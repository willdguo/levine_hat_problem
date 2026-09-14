# R-WALSH independent wave 19 input manifest v1

This is an exact route-filtered allowlist. The fresh wave-19 context may read only:

1. `STATEMENT.md`
   - SHA-256: `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7`
2. `ROUTES/R-WALSH-MAX/baseline_audit_view_AC-0001.md`
   - revision: AC-0001
   - SHA-256: `c6023ba43670ae4c97ab8a8c040c885564f15e8f1dd7e387b32c56c0a5c2a054`
3. `ROUTES/R-WALSH-MAX/baseline_failed_view_F-0001.md`
   - revision: F-0001
   - SHA-256: `2a026c6b16ce740d1fd0109dcea56dd99692eeab8c01238e9c60b14d5acfc289`
4. `ROUTES/R-WALSH-MAX/baseline_proved_view_P-0001.md`
   - revision: P-0001
   - SHA-256: `b38412c15458af41e76dfc7c22840941c7e7bdb613a943be5cd16c557f966b1a`
5. `ROUTES/R-WALSH-MAX/input_manifest_wave18_v1.md`
   - SHA-256: `a9638d50d180e429b6f9a353d8b67dcbc1b774e935154d24a93a7aa4602daa8b`
6. Every exact same-route file authorized by item 5, recursively subject to its own hashes and
   restrictions.
7. `ROUTES/R-WALSH-MAX/search_brief_wave18_v1.md`
   - SHA-256: `01c0b61ca4fd2900573d66915a118537551f349fbe9f38b57ad78852b7eb05b3`
8. `ROUTES/R-WALSH-MAX/wave18_deliverable_v1.md`
   - SHA-256: `b999b5639d1288b0657eb84442198b321384d6e1b8d6fbe3e221347d5f884d5c`
9. `EVIDENCE/R-WALSH-MAX/wave18_evidence_sha256_manifest_v1.out`
   - SHA-256: `0e7ff2a69b957ab60a5d27eb3f0773fcbefc4cd85bc6ea171ca03edc2fc29dab`
10. `EVIDENCE/R-WALSH-MAX/wave18_final_hashes_v1.out`
    - SHA-256: `0801261d87e648f39b09760a0355386c2f944bd26e2c5b0ea2e26223faa2ab86`
11. `EVIDENCE/R-WALSH-MAX/wave18_exactly_one_next_test_v1.md`
    - SHA-256: `00335593f6f71866b383171b972c94d91dbe12ade67186af408350595cd1440d`
12. Every exact same-route dependency, source, resource plan, log, output, certificate, witness,
    or artifact named with its SHA-256 in items 8 through 11; no unlisted file is authorized.
13. `ROUTES/R-WALSH-MAX/search_brief_wave19_v1.md`
    - SHA-256: `963cf354f7c1d899fcb4831f2984d569d32d76baaee7102bb78668348cd6191b`
14. This manifest and files newly authored by the assignment under `ROUTES/R-WALSH-MAX/` and
    `EVIDENCE/R-WALSH-MAX/` with new versioned basenames.

Forbidden inputs include current top-level `AUDIT_CHECKLIST.md`, `FAILED.md`, `PROVED.md`,
`REGISTRY.md`, and `RUN_STATE.md`; every other route; `CANDIDATES/`; `AUDITS/`; the source PDF;
transcripts; conversation; and all live work. Seeing a pathname is not authorization to open it.

Independent-wave credit requires a non-status mathematical deliverable and a declaration that no
forbidden input was read.
