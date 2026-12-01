# Two far coefficient bands at $201/320$

**Claim.** A finite noncolliding strategy pair with a maximum physical coefficient $M\ge89/100$ on either indicated side satisfies $S\le201/320$, hence $P\le1801/5120=0.3517578125$. This is a directional theorem. Other coefficients must be covered before inferring an unrestricted upper.

The export consists of the already accepted selections in `../far/middle_third/verified.json` (SHA-256 `994a187185e72447239be86349eb8d98bb0e6f43f31a92418ed038f4eb3b9d79`) and `../far/third/verified.json` (SHA-256 `30b36b630d31d87d88c8ecb33b7f3fb4919ce73795e9cc5863c6d1d885c9b8f5`). Every conditional score premise, residual check and analytic bound below uses $t=201/320$. The earlier selections supply multiplier candidates only. All support comparisons are rebuilt at the selected leaf's actual coefficient and density endpoints.

| Coefficient range | Closed selected leaves | Numerical leaves | Largest numerical upper |
| --- | ---: | ---: | --- |
| $[89/100,114/125]$ | 396 | 302 | $88400717234785/140737488355328$ |
| $[114/125,19/20]$ | 370 | 120 | $44200360290221/70368744177664$ |

The first band has 84 paid and 10 sparse-thinning analytic leaves. The numerical systems are 10 native-archive, two native-plus-paid, three native-plus-paid-and-thinning, two matched, 72 enhanced, 159 extended and 54 oriented. The latter two apply the unsigned high and signed penalty marks, the common exterior budget, and the extra kernel-score covariance constraints. The 54 oriented cases use per-literal nonnegative conditional correlations and the joint seven-position bounds. The archived full acceptance verifier passes no subdivision of the common low deficit, high slack or kernel loss on these 396 leaves. There is no additional upper score window on any of them.

The second band has 250 analytic leaves (19 sparse-thinning, 213 ordinary paid, and 18 quarter-refund). On 16 of those 18 refund boxes, neither the ordinary paid estimate nor the thinning estimate individually bounds the entire cell by the target; the quarter-refund improvement is therefore substantive in the selected analytic proof. Its 120 numerical leaves comprise 42 native archive duals, six other native duals, and 72 charged-plus-lex duals. Mode 25 adds the conditional paid row and mode 36 adds the matched rows, followed in each case by the ordinary global lexicographic count bounds. No kernel covariance or sign-normalization row is used in that second band. The original 276 rectangles stop at $0.944$; extensions are explicitly rebuilt on successive slabs ending at $0.9456$, $0.9478$ and $0.95$, retaining closed boundary points. Only mode 25 or 36 is used within its established physical bank. The main signed far-wing inequality $S\le5/8+(1-M)/16$ gives the closed tail $19/20\le M\le1$. Its crossover at this target is exactly $19/20$.

## Supplemental hypotheses

1. **Native conditional comparison.** The November 19 main-branch checkpoint at `51b697fce5d26401c8dc0ab347434a75cc94a484` supplies the finite noncolliding reduction, physical supports, crossed-plane, sparse and signed far-wing theorems. If $S>201/320$, then $J\ge S>5/8$ and the sparse alternative at $313/500$ is impossible. A containing exterior has actual relative high density $p_*>1/2$. In these bands $M\ge89/100>1/\sqrt2$ and the high-only ceiling holds. Geometry includes $p_*=1/2$ as well.
2. **Second-milestone rows.** `matched_rows.py` implements the paid upper on a genuinely matched mask and its thinned structural count and marked-deficit implications. The simple paid-high row uses the true exterior marginal on each fixed kernel sample. The linear thinning row follows from $S\le313/500+(p_*-1/2)/4$ and $\mathbb Ek=4p_*$. `count_rows.py`, `lex_rows.py` and `density_rows.py` implement kernel-weighted count identities and complementary marks, global binary-segment triple and quadruple bounds, and their density-aware moment forms. The M02 manuscript gives the analytic proofs.
3. **Extended middle rows.** `tail_rows.py` uses the global capped cubic-response histogram. `raw_rows.py` applies the rooted bounds to the signed penalty $Q-s$ and raw high deficit $M-Q$, and their complements. `budget_rows.py` applies the conditional common exterior deficit budget and its upper quadratic tangent, using only the lower score premise. These appeared in M04. The additional `kernel_covariance.py` rows use, for each mark $W\in\{k,L,A,L+A\}$, $\mathbb E[W\mid h]=\mathbb E W$ conditional on the fixed inner generators. For kernel loss $y_h=d-K_h$ with mean $Y$ and bounds $c_g\le y_h\le e_g$ on group $g$, this gives $\sum_g c_g W_g\le Y\mathbb EW\le\sum_g e_gW_g$. The four affine rectangle bounds on the product yield cross-group constraints. For $W=L+A$ the bound $\mathbb EW+4Y\le H$ additionally implies $\sum_gc_gW_g\le(H-8z)Y+4z^2$ for all $z$. The four local count rows use $\mathbb E[k\mid h]=4p_*$. [Full derivation](../far/third/KERNEL_COVARIANCE.md).
4. **Oriented middle rows.** Fix the finite raw edge maps and choose orientations maximizing the mean signed product. The raw physical maximum and high density do not change; the score cannot fall. A single antipodal-pair reversal gives nonnegative conditional product on every input. Consequently $q-s\le2$ and $s\ge-2\alpha$, where $\alpha$ is the row cut probability. `oriented_rows.py` uses those bounds, the refined per-pair low cap and joint support of three kernel and four exterior positions, plus their corresponding complementary mark and moment rows. The named program adds no score-dilution constraint or positive line floor. [Formal joint calculation](../far/middle_third/POINTWISE_ORIENTATION.md).
5. **Quarter-refund at large density.** This analytic step is restricted to a complete coefficient slab inside $[114/125,139/150]$ or $[118/125,1]$. Put $d=1-M/2$, $u=1/2+M/4$, let $\mu$ be the exterior signed mean and $\ell$ the normalized integral of the low deficit. The high-only and paid estimates give $\mu+\ell\le u'=\min\{u,5/8+(1-p_*)/2\}$. Choose an inner kernel sample of maximum signed mean $K$. Its exterior translates have mean $\mu$ and expected total low deficit $4\ell$, so some translate has $T-L/4\ge\mu-\ell$. The published quarter-refund comparison on these specific intervals gives $K+\tfrac12\min(T-L/4,u)-d/2\le5/8$, hence $K+\tfrac12(\mu-\ell)\le5/8+d/2$. Adding half the bound on $\mu+\ell$ yields $2S\le K+\mu\le5/8+(d+u')/2$ and $S\le27/32-(M+p_*)/8$. The verifier never uses this cutoff in the gap between those two supported intervals. [Derivation and source chapters](../far/PAID_REFUND.md).

## Reconstruction

Run `python3 -B build_far.py` to recreate the selected compressed witness from the two archived proof directories. Run `python3 -B clean_far.py` for a one-worker verification from a clean native Git extraction. It authenticates all 357 files, rebuilds the five physical profiles from the source (without loading a discovery pickle), copies the release component into a separate temporary directory and invokes the same `verify(experiments, profiles)` entry point intended for the global launcher. The clean record reports both which families of inequality are in each method and the number of leaves having a positive multiplier on a row appended by each family. A certificate with zero multiplier on a supplemental row makes no direct use of that row in its dual sum.

## Completed clean acceptance and observed row use

The independent relocated process completed at 00:46:17 UTC on November 27 (November 26 local time), in 557.19 seconds, with exit code zero. All 766 explicit leaves, including all 422 numerical comparisons, passed. An additional endpoint-and-open-slab check tested 44 coefficient endpoints and 43 intervening open slabs separately in each band. The clean receipt SHA-256 is `e7dbc6ff04d1ff92d042312de11a232f8962f3dc1c8183508b91012cd390a9f5`. The portable manifest is `far_bands/MANIFEST.json`, SHA-256 `648fcfd21967bcbb4a04142aef5c823e32a9623483ecd91fe86872a7285e5e80`. A second build reproduced the same manifest and packet bytes.

| Supplemental appended-row family | Middle leaves with a positive price | Far leaves with a positive price |
| --- | ---: | ---: |
| Conditional paid row preceding any matched block | 160 | 36 |
| Linear thinning | 4 | 0 |
| Matched augmentation (includes its own paid row) | 94 | 9 |
| Kernel count | 282 | 0 |
| Initial-segment counts | 82 | 25 |
| Density-aware moments | 268 | 0 |
| Marked-response histogram | 25 | 0 |
| Raw high and signed-penalty marks | 27 | 0 |
| Common exterior budget rows | 0 | 0 |
| Kernel-bin covariance, product or tangent rows | 210 | 0 |
| Pointwise and joint oriented rows | 54 | 0 |

The counts are per leaf and can overlap. They classify positive multipliers on rows newly appended by each family in the actual reconstructed matrix. All nine source modules are kept for exact row layout. The table does not assert that every such multiplier is indispensable to every possible dual.
