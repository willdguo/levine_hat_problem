# Independent review of the physical book product at \(155/48\)

**Verdict.** For a fixed maximizing anchor of a finite cylinder rule, if every \(y\) with \(B(y)>L\) has the oriented physical book on the same seven fixed anchor witnesses, the argument proves \(\mathbb E B\le L\) for \(155/48\le L\le323/100\). I checked the proof against the chart and loss identity in the November 28 source at commit \(\mathtt{5e7b1d9b}\), independently enumerated and checked the overlap roster and its incompatibility costs, and reran both numerical verifiers at \(L_0=155/48\). This review establishes the book branch. An unrestricted bound still requires the catalogue reduction and bounds for each other branch.

**Conditioning and normalization.** Fix \(y,y'\) before averaging over \(X\). Membership in \(G=\{B>L\}\), the two charts, their relative alignment, and the eight product score witnesses are then deterministic. In a finite cylinder rule each directed score extremum can be attained by a fixed pair of indices, including unused hats when the range is zero. The physical selector \(g(X)\) can depend on every input hat. The seven leaf exteriors give \(\mathbb E_X d_X(r_y(X))\le(7/4)(C-B(y))\) under the full product law. This derivation uses the seven exterior inequalities and the nine-head mean of \(\max F_X\); it remains valid when \(C-L_0=11/672>1/64\). The small-deficit assumption from the old overlap exclusion has been replaced by the present calculation.

The interior leaves identify the relative orientation. A reversal times a nonconstant character cannot be positive on six of the seven nonzero points of a three-space. Thus after one common reversal and one common frequency translation, the two frequencies agree on \(H\). Under a common reversal the substitution \(X\mapsto -X\) changes the selector in both charts together and preserves the product law. If the exterior lifts differ by \(h\in H\), then for a physical output label \(j\) the product sign at \(v\in H\) is a fixed phase times \((-1)^{r\cdot(v+h)}(-1)^{1_{s\ne r}}\). Translation by \(h\) permutes all eight slots, and a fixed phase is absorbed by reversing its test pair. The minimum total loss in the checker for a fixed restriction and fixed product sign can be taken over both lifts, because the product objective is identical on them.

**Prices and branch pruning.** For a prescribed fixed tuple of directed witnesses, let \(J_I\) be its product objective on a group of positions \(I\). Every numerical cap at integer price \(k\) is exactly
\[
 Q_I=\mathbb E\max_{r,s}\{J_I-(k/4)D\}+(k/4)t_0,\qquad
 t_0=11/192 .
\]
The chosen price can depend on both extensions and all prescribed witness labels. The checker chooses it from the expectations for that fixed physical tuple. At the final position its elementwise price minimum is indexed by a directed witness pair, after summing over every physical word. Hence the prices are constant during the \(X\)-average, even though the maximizing decoders in the pointwise relaxation can vary with \(X\). Each actual group score is at most \(Q_I-(k/4)(t_0-\mathbb E D)\).

The recursion covers a prefix by its joint price, and any unassigned suffix by the sum of its individual marginal caps. These are disjoint groups of positions. Prefix and singleton caps remain valid when their witnesses share endpoints because the marginals integrate the corresponding physical signs under their true unconditional law. An unpriced empty prefix contributes zero. The first cap that passes in decreasing singleton-cap order also upper bounds every later sibling. When extending a prefix the canonical fresh labels cover both orientations of an edge with one new endpoint and both-new edges up to interchanging fresh names. Existing fresh endpoints remain explicitly available at later positions. The last step optimizes all eight slots jointly for each remaining endpoint pair. Thus each passing branch yields a total price \(\lambda\ge1/2\), uniformly over the signs for that witness tuple.

For \(y,y'\in G\), the unconditional loss identity gives \(\mathbb E D\le(7/4)(d_y+d_{y'})<t_0=(7/2)\Delta_0\). If the incompatibility test succeeds, its unconditional mean of the pointwise minimum contradicts this strict inequality, including at equality in the test. Otherwise the priced group inequalities with total cap \(\le L_0\) imply
\[
 B(yy')\le L_0-\lambda(7/4)(2\Delta_0-d_y-d_{y'})
 \le L_0-\Delta_0+(d_y+d_{y'})/2 .
\]
The last comparison needs only \(\lambda\ge2/7\).

**All physical overlaps.** The two-hub interior with seven distinct fixed leaves determines both charts on nine vertices. The star determines hub 1 and all leaves, leaving two possibilities for the other hub. In the interior with the hub edge and three fixed leaves, each remaining chart leaf is either a distinct one of the four reference exterior leaves or a new physical vertex. The \(k\)-retained count is \(\binom4k^2 k!\). Translating the exterior slots fixes \(H\) pointwise. If it aligns at least three slots, the fourth is its corresponding reference leaf or a new one. A simultaneous translation moves the exceptional slot to the canonical position. Neither translation changes the sum over product positions. I regenerated the partial injections in a separate ordering and recomputed both book scores directly at each of the 512 words. I then summed the common-restriction minimum for each unaligned pair of charts and compared with the strict budget. The independently verified counts are

| Number retained | Standard by translation | Incompatible | Product price |
|---:|---:|---:|---:|
| 0 | 0 | 1 | 0 |
| 1 | 0 | 16 | 0 |
| 2 | 0 | 48 | 24 |
| 3 | 16 | 80 | 0 |
| 4 | 4 | 20 | 0 |
| **Total** | **20** | **165** | **24** |

The 189 explicitly tested layouts each occur once in the stored transcript. The default verifier reran successfully on the five standard cases with ceilings \(155/48,155/48,155/48,2257/1024,155/48\), in listed order. A separate full \(\texttt{--extra}\) run exited zero and its 189-line output matched the stored transcript byte for byte. Fourfold group scores have magnitude at most 32, two-book loss is at most 56, and \(k\le128\). Thus signed 16-bit score arithmetic is safe. The full word sums and scaled caps fit signed 64-bit arithmetic at the reviewed cutoff.

**Product density and truncation.** For \(\rho=\Pr(G)>0\), each group element \(z\) has at most \(|G|\) representations \(z=yy'\) with \(y,y'\in G\). Thus \(\rho\,\mathbb E_{G,G}f(yy')\le\mathbb E f\) for every nonnegative \(f\). With \(f=(L-B)_+\), the pair inequality and \((x)_+\ge x\) yield a lower bound \(\rho(L-L_0+\Delta_0)-\mathbb E[1_Gd_y]\). This dominates \(\rho(C-L)-\mathbb E[1_Gd_y]=\mathbb E(B-L)_+\) since \(L\ge L_0\). For \(\rho=0\) the assertion holds immediately. The argument never conditions the physical \(X\)-signs on the product event. If all finite-cylinder branches give a common bound, the original finite approximation transfers it to measurable strategies: changing the selector on mass \(\varepsilon\) changes each score \(s_i(y)\), and hence each half-range, by at most \(2\varepsilon\), uniformly in \(y\).

**Reviewed source SHA-256 values**

| File | Digest |
|---|---|
| BOOK_PRODUCT.md | \(\mathtt{072cadce281550e5e08ac7bd5b8ca047004080ba11e2e45b930b74305a73c080}\) |
| physical_book_check.py | \(\mathtt{09a1c349126f8c7a0c518dea65f0d78c564aafda45ef1a64fdf78f5a56d81c48}\) |
| product_standard.jsonl | \(\mathtt{abb0234265e916b9f6a7d32d84aea35e34456365a994a8fd5640e43bdf24c143}\) |
| product_overlaps.jsonl | \(\mathtt{bfb2c6591283b76e0e3b3c548161d72577f250c7de2c519039c86d1e393dbb67}\) |
