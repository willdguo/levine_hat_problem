# Reader erratum and path map for `P-SLE14-001`

## Immutable-candidate typography defect

`CANDIDATE_PROOF_v1.md` is preserved byte-for-byte because the promotion and all version-bound
audit records name SHA-256
`b08a81ec5d0c1a13cb853856ab3d65b86457ecef98410d9e183f0e0cdee97402`.
It contains five literal carriage-return control bytes where the TeX token `\rho` was intended.
They occur at zero-based byte offsets 3230, 3750, 5957, 6343, and 11304, on LF-counted lines 109,
126, 164, 174, and 287. In each instance the control byte is immediately followed by the ASCII
letters `ho`.

This is a presentation/encoding defect, not an alteration of the contracted theorem or the
finite certificate. The immutable candidate must not be normalized or edited, because doing so
would create different bytes from the audited candidate.

## Reader-facing proof

Use `audits/RECONSTRUCTION_v1.md` as the clean reader-facing proof of `P-SLE14-001`. It contains no
carriage-return control bytes, has SHA-256
`6a6420c2c68bd380327881dcb7212d6b7c9ec23d3d1e4336e749d2a4254e27bc`, and proves the identical
contracted implication
\[
 s_\Pi\leq14\quad\Longrightarrow\quad A_4(\Pi)\leq171/16.
\]
Its finite local lemma and its \(s=13\) proof differ from the immutable candidate's mechanisms.
The packaged comparison record explicitly checked those differences and returned `PASS`; this
designation does not pretend the two proof texts are byte-equivalent.

The candidate proof remains the authoritative object for its own replayable C++ certificate. The
clean reconstruction is the preferred prose proof for readers.

## Candidate-certificate relocation

| historical path in the immutable proof | package-local path | SHA-256 |
|---|---|---|
| `EVIDENCE/R-WALSH-MAX/wave3_run_plan_v6.md` | `evidence/RUN_PLAN_v6.md` | `584227188d3ce134119ca999925ecc4cfdf24fabe0aecad248426497abe21823` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.cpp` | `evidence/universal_checker_v6.cpp` | `7e0bf65727ab68a11982be93ad6ee1e9691d73247000e158ff2572a0a687697b` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.out` | `evidence/reference.out` | `0235ce987bbbc72e67e1cc53d91649ee91e80110be396ad11303c8239ae0474f` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.log` | `evidence/reference.log` | `99cd6c48d6d80dfa1e00c16f5ea127de967a374071203ed846215ef381af29c7` |
| `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6` | rebuild locally; no binary is distributed | platform-dependent |

All package-local paths in this table are relative to this proposition directory.

## Clean-reconstruction evidence references

The clean reconstruction retains these historical evidence paths:

| historical reconstruction path | recorded SHA-256 | package resolution |
|---|---|---|
| `AUDITS/R-WALSH-sle14-reconstruction_v1/R-WALSH-sle14_exceptional-graphs_v5.py` | `289cc6b3b99de36e7cfefe5b19845a45512ed1392886ce343dd4201f894685a3` | provenance is recorded in `audits/RECONSTRUCTION_v1.md`; standalone bytes are not distributed |
| `AUDITS/R-WALSH-sle14-reconstruction_v1/R-WALSH-sle14_exceptional-graphs-output_v5.txt` | `c3db890642cebf0eb50bd04c66bcb6e327d5a2b9daf5b980716bc2b4fa78dc1d` | same |
| `AUDITS/R-WALSH-sle14-reconstruction_v1/R-WALSH-sle14_exceptional-graphs-certificate_v5.txt` | `766f58a8afddfadd2a328b48f972ecb118ca5837732b028dc75fc70f7a9e228c` | same |
| `AUDITS/R-WALSH-sle14-reconstruction_v1/R-WALSH-sle14_local-lemma-checker_v1.py` | `d8bd68a0dbb574097e952ee037f4c598853ea6be4146a4f69929883137128a1e` | same |
| `AUDITS/R-WALSH-sle14-reconstruction_v1/R-WALSH-sle14_local-lemma-check-output_v1.txt` | `102a52916f0645860b1a1f195a969ce07703195b8425c6def194ff3c2a206e76` | same |

The two reported stderr logs are empty and have the standard empty-file SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`.
These reconstruction auxiliaries are historical audit provenance, not the package's proposition
replay surface. The independently replayable package computation is the C++ candidate certificate
mapped in the preceding table. No historical reconstruction file is falsely redirected to that
different checker.
