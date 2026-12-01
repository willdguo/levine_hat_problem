# Central coefficient band at signed score 1571/2500

Let \(S=16\Pr(\mathrm{win})-5\). This packet addresses the finite noncolliding dense chart from the November 19 checkpoint. Its physical maximum and relative exterior high density satisfy
\[
      17/20\le M\le173/200,\qquad 1/2\le p\le1 .
\]
On this domain the certificate gives \(S\le1571/2500\), equivalent to \(\Pr(\mathrm{win})\le14071/40000=0.351775\). Other coefficient and sparse regimes require their own proofs.

To see the implication, assume \(S>1571/2500>5/8\). The native physical paid-high bound gives \(S\le 17/16-(M+p)/4\) on the dense exterior. This excludes 398 closed rectangles. The other 523 rectangles use rational nonnegative dual multipliers on the native chart inequalities, in some cases with the following additional rows.

| Certificate method | Rectangles | Additional comparisons |
| --- | ---: | --- |
| Archived dual | 338 | Published native matrix evaluated at the new strict premise |
| Matched | 150 | Matched exterior density, paid deficit and thinning |
| Kernel | 11 | Matched rows, kernel count law and its complement, lexicographic count bounds |
| Raw grid | 24 | Kernel rows above and rooted bounds on the raw high deficit and its signed correction |

The verifier reconstructs each matrix on its own full rectangle, including cases with subdivided coefficient endpoints. The native exact residual calculation gives an upper bound at most \(1571/2500\) in each case, contradicting the strict premise. The closed-rectangle check includes both coefficient endpoints and all densities. The added inequalities are proved in the route files listed in `SHA256SUMS`; the native chart construction and exact residual bound are in the base checkpoint.

## Reproduce

Obtain the complete directory `research_checkpoints/levine_v2/affine_20261119` from Git commit `51b697fce5d26401c8dc0ab347434a75cc94a484` of the Levine repository. The directory passed as `--checkpoint` must contain its published `SHA256SUMS.json`. Use the Python and NumPy environment of the native verifier, and keep the route-relative supplemental source files listed in this packet's manifest. From this directory run

```sh
python3 -B verify.py --checkpoint /path/to/affine_20261119
```

This checks the pinned archive and experiment sources and rebuilds the native physical profiles. To reuse the exact baseline profiles, optionally pass `--profiles /path/to/profiles.pkl`; their SHA-256 must be `912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689`. The independent `--geometry-only` option checks packet structure, source identities and the closed cover, without numerically replaying the inequalities.

From the route root `AFFINE_CONTINUATION_20261126`, validate the supplemental bytes using

```sh
shasum -a 256 -c matched/stronger/proof_packet/SHA256SUMS
```

The compressed payload contains only the proof data: original archive keys, actual closed rectangles, methods and exact local upper bounds, together with the 185 new sparse integer duals. An archived dual is read from its original key. Shared sparse parts of the new duals are stored once. There are no solver parameters, failed attempts or search logs in the payload.

For a combined verifier, `replay(experiments, profiles=None, *, progress=None, row_paths=None, packet_path=None, geometry_only=False)` accepts an already verified native experiments directory and optionally its standard five baseline profile objects. A vendored layout may supply explicit paths for `matched_rows`, `kernel_count_rows`, `lex_counts` and `raw_rooted`. Their source hashes and the payload hash are always checked.
