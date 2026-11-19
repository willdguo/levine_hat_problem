# Verification record · 19 November 2026

**Status — self-audited.** The original runs replayed the exact comparisons in components. The following counts are for the unrestricted bound $11257/32000$.

| Region or reduction | Recorded comparison |
| --- | --- |
| Central coefficient and density rectangle | 3 typed, 473 ordinary-line, 3 weighted hinge, 97 scalar, 37 conditional, 627 minimum-kernel, 198 joint, and 1 physical comparison. Total 1,439. |
| Type reduction | 26 coefficient slabs. |
| Sparse alternatives | Exact case comparisons at the signed threshold $313/500$. |
| $0.84\le M\le0.865$ | 1,536 distinct rectangles. Largest upper score $44226744265021/70368744177664$. |
| $0.865\le M\le0.89$ | 590 distinct rectangles. Largest upper score $88453499478771/140737488355328$. |
| $0.89\le M\le0.912$ | 182 rectangles. Largest upper score $88453414080555/140737488355328$. |
| $0.912\le M\le0.944$ | 276 rectangles. Largest upper score $44226702803401/70368744177664$. |
| $0.944\le M\le1$ | 201 physical support checks and the final analytic estimate. |

The archived component outputs include both disjoint 99-rectangle pieces of the joint check. The verified-input receipts for the first two large-coefficient ranges identify the original compressed inputs. For publication, each original input hash was checked, every decoded rectangle and its multipliers were compared with the consolidated archive, and the union was checked for missing or differing records. [Original logs and receipts](reference_runs) · [Publication check results](PUBLICATION_CHECKS_v1.json)

The packaged verifier rechecked the central archive geometry, the physical comparison selected by `--part cut`, and one conditional rectangle selected by `--part native --shard 0 37`. The five-hat lower-bound calculation was rerun. A separate enumeration of its 900 nonmonochromatic block pairs gave 327 wins. The previous component runs supply the remaining recorded mathematical checks. The full verifier is available from the checkpoint root through `python3 replay.py run`.

The manuscript was rebuilt using three passes of pdfLaTeX. It has 143 pages, resolved cross-references, and no overfull boxes. The complete output of `pdftotext -layout` agreed byte for byte between the original and rebuilt PDFs. The delivered PDF has SHA-256 `502159ea0b6e3dc6f554d5028821f2bd0cb5e9b69eec6ae79910adb2a92db6ce`. The central certificate has SHA-256 `d43f6c8514a1d15930d43c772607189efb30f969f2391620e49a76ea036a1b3f`.

The separate lower-wing reference runs correspond to the directional-coefficient proposition at the end of Section 18. Its numerical conclusion uses the coefficient hypothesis stated there.
