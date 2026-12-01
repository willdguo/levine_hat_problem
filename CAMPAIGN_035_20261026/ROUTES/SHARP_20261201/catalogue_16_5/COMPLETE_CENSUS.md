# The complete raw catalogue above 16/5

**Theorem.** Attach a fixed ordered pair of distinct physical coordinates to each of the fifteen nonzero formal four-bit positions. Let $r(X)$ be any shared four-bit decoder on independent fair physical signs, allowing randomized decisions conditional on the signs of the endpoints. Write
$$
 A_v(X)=(X_{i_v}-X_{j_v})/2,\quad
 w_v=\mathbb E[A_v(X)(-1)^{r(X)\cdot v}],\quad
 B=\min_{a\ne0}\sum_{a\cdot v=1}w_v .
$$
Precisely 121 oriented chart classes admit $B>16/5$, up to invertible formal coordinate changes, physical vertex relabeling, Walsh orientation shifts, and simultaneous reversal. The classes and their attained maximum values are specified by the representatives and certificates in the three tables below. This is a classification of the shared-decoder relaxation. A maximizing physical anchor can impose additional conditions on a surviving class.

**Ranks.** The physical cut $c$ is the mask of edges with unequal endpoint signs. It is uniform on a binary cut space $S$. Write $p=\dim S$ and $r=\dim((S+D)/D)$, where $D$ is the four-dimensional length-fifteen simplex code. Necessarily $r\le p\le r+4$. Every position belongs to eight exteriors, so $B>16/5$ requires $\sum_v w_v>6$. Pairing antipodal assignments gives total at most $\mathbb E\max_{d\in D\setminus0}|c\cap d|=31/4-\mathbb E d_*(c)/2$, since $\mathbb E|c|=15/2$, $|d|=8$, and $d_*$ is distance to the nearest nonzero simplex word. Thus the mean nonzero distance is strictly below $7/2$. Ordinary quotient leader distance is no larger. The radius-three Fourier inequality, parity argument, and unique rank-nine leader table in ../catalogue/RESULTS.md and verify_structure.py prove $p\le12$ and $r\le8$. At rank zero all physical vertex stars would be nonzero simplex words of weight eight; their total size is thirty, which excludes this case.

The quotient generator enumerates every orbit with ordinary mean leader strictly below $7/2$ through rank eight. The zero coset has leader zero; averaging the sum over hyperplanes shows every qualifying nonzero space has a qualifying hyperplane parent. The linear group action and reduced-basis orbit marking are the pinned November algorithm. quotients.py substitutes the exact strict threshold and checks every output basis, its full coset-leader sum and its digest. The successive orbit counts are $12,130,1522,5952,4349,648,37,1$. The endpoint assertions use no numerical count from the previous higher cutoff.

**Ranks 1–5.** The pinned physical graph search enumerates vertex-star multisets with each of the fifteen positions covered exactly twice. The realized stars generate the required cut space. This includes disconnected graphs, coincident unordered pairs and every orientation. The full-mask bipartite exclusion gives $B\le16/5$, sufficient at this strict cutoff. The seven-position parity obstruction is graph-theoretic: a double cover needs 14 incidences on each such hyperplane, and thus cannot use only stars of size divisible by four there. The zero-cut and small-star correction, all unsigned exterior normal bounds, and the signed price bank are kept with the new thresholds in native.py. For an integer signed total $s$ summed over $n$ antipodal pairs, survival requires $s>6n$. For a doubled exterior support on a mask, rejection occurs at or below $32/5$. The fifteen-position scans use explicit disjoint rank-local intervals, whose union is checked by progress.py. The experimental partial-space optimization was not used in these official shards.

| Quotient rank | Physical records left by the integer filters | Canonical classes priced | Above $16/5$ |
|---|---:|---:|---:|
| 1–4 | 1,466 | 334 | 111 |
| 5 | 219 | 109 | 6 |

**Ranks 6 and 7.** In each eligible quotient let $E=S+D$. The annihilator of $S$ inside $E$ restricts injectively to the simplex coordinates because $S+D=E$. The pinned enumerator tries every projected subspace and every lift of its basis. The zero-column, graphic-minor, unsigned and signed-gradient tests are necessary for each physical realization. In particular, after choosing a systematic graphic basis, the signs of its nonbasis entries up to row/column switches are forced by total unimodularity. Every physical signed cut on a fixed support is among the trinary lifts tested by the native enumeration (November exterior-refinement proof, section on ranks six and seven). Maximization over the compatible lift independently at each cut can only enlarge the resulting upper. At rank seven HIGH_FILTER.md proves the additional Fourier bounds and forced-$K_4$ screen. The latter tests a possible degeneracy of opposite edges before using the four-crossing parity penalty. Each of the rank-seven scans records the precise generated-source hash.

For the orientations that survive these tests, certify a nonnegative integer weight vector $n_a$ on the fifteen exteriors, of total $N>0$. Put $b_v=\sum_{a:a\cdot v=1}n_a$. For every $c\in S$ and compatible signed lift $k$, form the sixteen weighted Hamming sums
$$
 J(c,k,t)=\sum_{v\in c\cap(k\mathbin{\mathrm{xor}}D_t)} b_v
 \qquad(t\in\mathbb F_2^4),
$$
with the orientation mask included in $k$. Antipodal pairing gives, for the weighted exterior average, the upper
$$
 \frac{1}{|S|N}\sum_{c\in S}\max_k
   \bigl(\max_t J(c,k,t)-\min_t J(c,k,t)\bigr).
$$
The least exterior cannot exceed this average. The direct integer verifier rank6_confirm.inc tests the numerator times five against $16|S|N$. It regenerates every required orientation and allowed signed-cut list, verifies every supplied normal is nonnegative, and checks that no initial orientation multiplicity went missing. The discovery routine may use floating point; this check uses only integers.

| Quotient rank | Post-minor spaces | Original signed-gradient survivors (spaces) | Spaces not settled by added exterior weights | Spaces with positive physical total after direct covers |
|---|---:|---:|---:|---:|
| 6 | 39,770,848 | 24,029 | 537 | 169 |
| 7 | 6,070,099 | 3,599 | 0 | 0 |

The 537 rank-six residual spaces are all subjected to the original exhaustive physical-cover recursion, testing all 1,024 orientation classes under the uniform necessary total, including orientations already ruled out by a gradient price. It discards a space only when every such orientation on every actual vertex-star cover has total at most six. The 169 remaining spaces lie in the single rank-six quotient of local index 251. Repeating the cover enumeration with recover_high.py prints exactly the same number of raw orientations for each of these spaces and captures each signed star record. The resulting 1,288 records fall in 34 canonical classes; four attain $B>16/5$. Both optimal normal prices and attaining common-decoder probabilities are checked in each of the 34 classes. Fresh gradient-price verification across all 27,628 rank-six and rank-seven residual spaces was performed by replay_prices.py; its receipt is high-price-replay.json.

**Rank 8.** The sole qualifying orbit has basis $(1,2,4,8,16,32,64,1920)$. The four parity triangles on its six forced positions form a physical tetrahedron or a doubled triangle. The proof in ../catalogue/analytic/RANK_EIGHT.md covers both. On a genuine tetrahedron at least one of its three $2+2$ splits has incompatible crossing parity. In either case the explicit Fourier bounds allow every admissible physical annihilator and give signed total at most $6-2/4096$. The independent fixed-table checker is ../catalogue/analytic/verify_rank8.py.

**The surviving minimax values.**

| Value | Classes |
|---:|---:|
| $13/4$ | 13 |
| $727/224$ | 1 |
| $155/48$ | 48 |
| $361/112$ | 1 |
| $825/256$ | 1 |
| $103/32$ | 1 |
| $617/192$ | 1 |
| $4933/1536$ | 1 |
| $411/128$ | 3 |
| $77/24$ | 46 |
| $2869/896$ | 2 |
| $205/64$ | 2 |
| $6557/2048$ | 1 |

For the finite maximization, each dual cert is a nonnegative normal vector and upper-bounds the least exterior by maximizing the corresponding weighted sum over the decoder separately on every endpoint word. The primal table assigns nonnegative integer masses of fixed total to the sixteen frequencies for each word. Its least exterior is exactly the certified upper. These uniform endpoint calculations also cover outside hats by conditioning. Canonicalization uses every one of the 20,160 invertible four-bit changes, the Walsh shifts and common reversal, and the permutations of equal physical stars. Classes in different quotient ranks are intrinsically distinct. The published 14 and the later 52 certificates, plus the complete priced records here, are all read at their stated source pins. verify_complete.py reconstructs the canonical multiplicities and rechecks both bounds for all 477 classes left at the final pricing stages. The 121 actual survivors consist of 102 repeated triangles, four five-hat complete graphs, fourteen two-hub oriented book variants, and one seven-hat graph with two universal hubs and one additional edge between their leaves. The fourteen book variants each have at most two split formal leaf pairs.

**Replay.** From this directory, run replay_prices.py followed by verify_complete.py, using Python with assertions enabled. These validate all archived postgradient prices, input and cover links, the nonempty finite canonical class tables, and the rank-eight calculation. To independently regenerate the long native searches, run quotients.py, shard.py on the fourteen rank-local intervals for ranks 1–5 listed in their receipts, rank6_run.py on rank six, and seven.py 0 36 --k4 on rank seven, using clean proof directories or regenerating the stages in fresh temporary folders. Then run recover_high.py on the sole positive rank-six shard, rank6_rescue.py for its class prices, and classify.py on the low ranks as described in STATUS.md. The classifiers' integer pricing checks are independent of how their LP discovery stages obtain the vectors. All native transformations begin at Git source 5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4.
