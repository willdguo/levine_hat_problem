# Upper-wing high interval at $628391/1000000$

The numerical statement is restricted to $351/400\le M\le89/100$. Under the signed-score and high-set reduction of the main checkpoint, the frozen cover certifies the stronger directional ceiling
$$
 S\le \frac{44219039481705}{70368744177664}=0.62839034572029\ldots
   < \frac{628391}{1000000}.
$$
The separate low component must cover $[173/200,351/400]$ to complete the whole upper wing. Both component intervals include $M=351/400$.

The score premise used to construct **every numerical matrix** is $S>201/320$. For a contradiction at the stated ceiling this hypothesis holds, since $201/320$ is smaller. Recomputed uppers below the stated ceiling then exclude the hypothetical strategy; a leaf whose upper exceeds $201/320$ can still certify this intermediate conclusion. No claim of a full $201/320$ bound follows. The 84 analytic comparisons are separate sparse-thinning and paid high-mass estimates and use closed endpoints.

## Original source replay

`audit.py --work /path/to/work` runs the upstream `bridge.py verify` in a clean Python subprocess with assertions enabled and its report redirected into this audit directory. The work tree is verified against Git objects for commit `51b697fce5d26401c8dc0ab347434a75cc94a484`; the supplied precomputed profile tuple has the hash of the regenerated source baseline. The run checks the closed geometry, all 247 numerical and 84 analytic bounds, and exact rational agreement. It was not a solver run. The source selection, source receipts and frozen duals were unmodified.

The frozen selection SHA-256 is `8b1112647cc3283b8825d3eb9a93ebe0b423023ae91468c7084a220e6073810a`. All 247 selected receipt provenance hashes matched, and the 124 explicitly frozen custom duals were hash-checked before and after the replay. The upstream report, independent input inventory, log and terminal record are `verified.json`, `inputs.json`, `replay.log` and `audit.json`.

## Proof-only subcomponent

`make_portable.py` copies the necessary pinned rows and freezes the selected proofs to `../high_bands/`. It uses the frozen selection and the previous sealed 847-leaf archive. Its output depends at verification time only on local subcomponent files and the pinned native experiments/profile tuple supplied to `verify(experiments, profiles)`. It retains 199 unique custom dual streams: the 124 current frozen streams and 75 inherited vectors. The remaining 48 numerical comparisons read an unchanged multiplier vector from the pinned native `r31_signed_upper_wing` archive. The 247 previously selected receipt hashes remain recorded; neither a search tree nor the previous full certificate packet is needed by the verifier.

The native or base-rich comparisons use the matched, conditional-paid, kernel-count, rooted lexicographic, and density-aware moment systems used by milestone 02. Among the augmented comparisons, the exact dispatcher adds tail, raw-mark and common-budget rows before the kernel pair charge. An oriented leaf additionally uses the unsigned-paid and orientation-optimized caps; a joint-oriented leaf adds the joint seven-position cuts. The orientation normalization is legitimate for a hypothetical beating pair: fixing both unordered edge maps, a finite maximizing choice of orientation signs gives nonnegative conditional correlation at every literal orbit without reducing the win probability or changing raw scores, physical maxima or high-set data. No positive-definite kernel or matched-cut LP is present among the selected leaves. Every accepted proof uses the multiplier denominator in its record.

The analytic derivations are recorded in the November 26 route:
- `wings/stronger/MARK_TAILS.md`, `wings/stronger/COMMON_BUDGET.md`, `wings/stronger/RAW_MARKS.md`;
- `wings/third/PAIR_CHARGE.md` and `wings/third/ORIENTATION.md`;
- `matched/third/experimental/UNSIGNED_PAY.md` and `far/middle_third/POINTWISE_ORIENTATION.md`;
- the milestone-02 matched, kernel-count, density and rooted moment proofs.

The portable package ZIP has SHA-256 `0e9be949d0e4e4b856a6d634ebfe7a72d311a74a8d0b76d78cdadc2da02d5209`; `../high_bands/MANIFEST.json` pins all helper sources and the entry point. `replay_portable.py --work /path/to/work` relocates a copy to an empty directory, authenticates the native files and profiles again, and runs the complete packaged verifier. The result is recorded independently in `portable_verified.json`.

The full relocated proof-only component passed in a fresh interpreter and matched the source verifier on all 331 leaves; `portable_verified.json` has SHA-256 `d2b6465c805a1845add416083e1c911012d6b2c0d8dc6193a2891e2ff7b8a70b`.
