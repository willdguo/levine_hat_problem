# R-WALSH independent wave 18 input manifest v1

This is an exact route-filtered allowlist. The fresh wave-18 context may read only:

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
5. `ROUTES/R-WALSH-MAX/input_manifest_wave17_v1.md`
   - SHA-256: `9c62e74174d7fb25775d90f4edc126e4d2a29bb794ca15ad91e3477f2d44f84d`
6. Every exact same-route file authorized by item 5, recursively subject to its own hashes and
   restrictions.
7. `ROUTES/R-WALSH-MAX/search_brief_wave17_v1.md`
   - SHA-256: `0183c54691bbd646fa90944a41567881232f36826e414d3ebe92738b709aeac4`
8. `ROUTES/R-WALSH-MAX/wave17_deliverable_v1.md`
   - SHA-256: `a2194c96075852902bee7adfd2b1e29cb664671d2493e6c945b55d3eed0283c5`
9. `EVIDENCE/R-WALSH-MAX/wave17_evidence_sha256_manifest_v1.out`
   - SHA-256: `81b2c107b320d4997a1e6d45300090eaa30bd5f15be3d19f955274b7118125c7`
10. Every exact same-route dependency, source, resource plan, log, output, certificate, witness, or
    artifact named with its SHA-256 in items 8 and 9; no unlisted file is authorized.
11. `ROUTES/R-WALSH-MAX/search_brief_wave18_v1.md`
    - SHA-256: `01c0b61ca4fd2900573d66915a118537551f349fbe9f38b57ad78852b7eb05b3`
12. This manifest and files newly authored by the assignment under `ROUTES/R-WALSH-MAX/` and
    `EVIDENCE/R-WALSH-MAX/` with new versioned basenames.

Forbidden inputs include current top-level `AUDIT_CHECKLIST.md`, `FAILED.md`, `PROVED.md`,
`REGISTRY.md`, and `RUN_STATE.md`; every other route; `CANDIDATES/`; `AUDITS/`; the source PDF;
transcripts; conversation; and all live work. Seeing a pathname is not authorization to open it.

Independent-wave credit requires a non-status mathematical deliverable and a declaration that no
forbidden input was read.
