# The raw exterior catalogue at 323/100

Every oriented fifteen-position chart with least raw exterior strictly above `323/100` belongs to one of the same fourteen classes as in the exterior-refinements packet. Thirteen have exact minimax value `13/4`, and the book has value `727/224`. The expanded search initially gives 767 records. Exact normal weights exclude 660 of them. The surviving multiset agrees record for record with all 107 original entries.

Run this from the physical-extensions packet directory. The replay uses Python 3.10 or later, the Python standard library, and a GCC or Clang C++17 compiler. It compiles all four native sources, regenerates the quotient orbits, runs both graph searches, and checks the signed certificates.

```sh
python3 -I -B experiments/verify_catalogue.py --jobs 3
```

`--compiler` selects a compiler. `--work-directory` retains native binaries and the generated quotient data. The `experiments/catalogue_reference` directory contains byte-for-byte copies of the published exterior packet’s canonicalizer, original shapes and integer raw-weight bank. All replay inputs are local to this packet.

## Thresholds and quotient generation

At each nonzero position of the formal four-space fix its physical oriented edge. Let `w_v` denote its mean signed contrast for a common decoder, and let `m` be the least of the fifteen eight-position exterior sums. Each position occurs eight times, so `m > 323/100` implies `sum(w_v) > 969/160`.

The physical cut space `C` is a binary subspace of the fifteen positions. The four-dimensional Walsh simplex code `D` has fifteen nonzero words of weight eight. For a uniform cut `c`, the unsigned antipodal upper bound on `sum(w_v)` is `31/4 − E[d*(c)]/2`, where `d*` is distance to a nonzero word of `D`. Thus the necessary bound is `E[d*] < 271/80`. Passing to `(C+D)/D` gives a quotient space whose mean ordinary coset-leader weight is also below `271/80`.

`catalogue_quotients.cpp` generates binary quotient subspaces from parent subspaces and identifies orbits under the linear coordinate group of the formal four-space. A qualifying space has a qualifying hyperplane parent by averaging the leader sums over its hyperplanes. The zero coset leader has weight zero. The strict leader cutoff gives the following orbit counts.

| Quotient rank | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Orbits | 12 | 130 | 1,522 | 5,952 | 2,541 | 269 | 18 | 1 | 0 |

Rank zero would make each nonzero physical vertex star a simplex word of weight eight, whereas the sum of the star weights is thirty. Rank nine is empty and rules out all higher ranks. There are 10,445 positive-rank quotient orbits.

For quotient rank `r`, leader sum `s`, and physical rank `p` from `r` through `r+4`, the zero and small-star corrections of the exterior packet give the necessary strict inequality

```text
80 × (2^(p−r) × s + 8 + max(0, 8(p+1)−60)) < 271 × 2^p.
```

For physical rank one only the zero correction is needed. The rank-eight space has leader sum 864 and uncorrected mean `27/8`. The verifier checks the corrected inequality fails for every physical rank 8 through 12. At rank 12 the correction alone contributes `52/4096 > 1/80`.

## Physical graph and cut-space searches

The native searches specialize the published four-dimensional graph and signed-gradient algorithms at the new threshold. They retain their original completeness arguments. `catalogue_graphs.cpp` uses all fifteen positions. It enumerates physical vertex stars covering each position exactly twice and spanning the required cut space, applies the unsigned exterior tests, and prices the remaining edge orientations with the integer normal bank. `catalogue_gradients.cpp` covers the larger quotient ranks using the same minor tests, signed gradient relaxation, and thresholds derived above. It records the full basis of every residual cut space. Its Fourier transforms use signed 32-bit storage.

| Quotient rank | Undirected graph candidates | Orientations reaching the signed price bank | Preliminary records |
| --- | ---: | ---: | ---: |
| 1 | 3 | 8 | 0 |
| 2 | 347 | 303 | 40 |
| 3 | 26,484 | 2,631 | 722 |
| 4 | 930,885 | 985 | 5 |
| 5 | 12,649,092 | 111 | 0 |

The higher-rank calculation examines 7,216,891 cut spaces after the minor tests. Ninety-seven still admit a signed-gradient orientation. The next table counts all physical covers of these residual spaces. A gradient orientation count is the number remaining in the relaxation before the physical-cover check.

| Zero-based quotient index | Residual spaces | Gradient orientations | Physical covers | Search nodes | Physical orientations above the necessary total |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 10178 | 17 | 128 | 15,080 | 491,527 | 0 |
| 10195 | 76 | 308 | 52,672 | 1,126,084 | 0 |
| 10288 | 4 | 4 | 384 | 135,812 | 0 |
| **Total** | **97** | **440** | **68,136** | **1,753,423** | **0** |

`catalogue_covers.cpp` takes these 97 bases directly from the gradient output. Every vertex star of a realization is a nonzero word of its cut space. The recursion chooses an unfinished position. If it has no assigned endpoints, the recursion tries every unordered pair of available stars containing it, allowing equal stars for distinct vertices. If it has one assigned endpoint, the recursion tries every available second star. A star touching a completed position is unavailable, and a pair cannot cover a position needing only one endpoint twice. A branch may be dropped if the chosen and available stars together cannot span the required space. A complete cover is accepted exactly when the stars span that space. The search includes disconnected graphs and every possible parallel-edge multiplicity.

For each resulting physical cover, the verifier fixes one input sign to enumerate antipodal pairs. Write `c` for the cut, `n` for the negative edge mask, and `d` for a Walsh word. The greatest total contribution of the antipodal pair, averaged over its two inputs, is the range of `|c ∩ (n xor d)|` over the sixteen Walsh words. Adding a Walsh word to an orientation permutes this list, and complementing every sign preserves the range. The verifier therefore evaluates all `2^15/(16×2) = 1024` orientation classes. It compares the sum of their integer contributions to `969/160` times the number of antipodal pairs. Zero orientations pass. This test allows a different optimizing decoder at every physical input.

An independent check using the full quotient graph search, including all cut spaces in each of these three quotients, examined 1,743,493, 7,667,504, and 143 undirected graph candidates, respectively. It also produced zero additional records.

## Exact signed certificates and the 107 original records

The canonicalizer minimizes the sorted physical vertex-star masks over all 20,160 invertible linear changes on the formal four-space, then minimizes the orientation under Walsh sign shifts, reversal, and swaps of equal stars. The 767 preliminary records have 66 resulting keys. For each of the 52 additional keys, `catalogue_prices.json` supplies a representative and fifteen nonnegative integer normal weights `p_a` of positive total `P`. Define `b_v` as the sum of the weights of the exteriors containing `v`. For the fixed physical edge `(i_v,j_v)`, the exact upper bound is

```text
sum over x of max over r of
    sum over v of b_v × ((x[i_v] − x[j_v])/2) × (−1)^(r·v),
divided by 2^(number of physical vertices) × P.
```

For every common decoder the weighted average of its exterior sums is at most this quantity, so its least exterior is also bounded by it. The verifier computes the quantity with integers, checks its reduced fraction and its exact canonical multiplicity, and checks the original fourteen classes with both their normal certificates and their attaining decoder mixtures.

| Certified signed upper bound | Canonical classes | Preliminary raw records |
| ---: | ---: | ---: |
| 13/4 | 13 | 106 |
| 727/224 | 1 | 1 |
| 155/48 | 48 | 656 |
| 205/64 | 1 | 1 |
| 407/128 | 2 | 2 |
| 2643/832 | 1 | 1 |

The largest additional upper bound is `155/48 < 323/100`. The replay compares every surviving raw record with the original multiset, including multiplicities. The thirteen `13/4` classes consist of eleven repeated-triangle families and two five-cycle families. The remaining class is the nine-vertex book.
