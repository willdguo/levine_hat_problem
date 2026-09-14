# Selected-one sharp Walsh loss theorem and exact certificate (wave 19, version 1)

## The theorem

Let \(V=\mathbb F_2^4\), and let \(H\) be an equivalence relation on the
thirty endpoint tokens
\[
        \{(a,b):a\in V\setminus\{0\},\ b\in\mathbb F_2\}.
\]
Assume that \((a,0)\not\sim_H(a,1)\) for every \(a\ne0\) (the
all-separated stratum).  Orient the edge labelled \(a\) from the class of
\((a,0)\) to the class of \((a,1)\).  If \(C=C(H)\), give the \(C\) classes
independent uniform bits \(\eta\in\mathbb F_2^C\), and define
\[
 \rho_H(\eta)=
 \min_{x\in V}\sum_{a\ne0}
 {f1}\{\eta_{[(a,0)]}\ne\eta_{[(a,1)]}\}
 {f1}\{a\mathbin\cdot x\ne\eta_{[(a,1)]}\}.
\]

Suppose that the restriction of \(H\) to the fourteen endpoint tokens over
at least one three-dimensional linear plane is a sharp local relation from
the authenticated 3-plane catalog.  Then
\[
                   \mathbb E_\eta\rho_H(\eta)\ \ge\ {9\over16}.       \tag{1}
\]
The quantifier includes relations with exactly one sharp plane and relations
with additional sharp planes.  In particular, (1) proves the complete
exactly-one-sharp stratum requested by the authorized next-test document.

For the all-separated fourth-moment normalization of `STATEMENT.md`, the
direct Walsh identity already fixed in the route is
\[
                  A_4(H)={45\over4}-\mathbb E_\eta\rho_H(\eta).
\]
Consequently every relation covered by the theorem satisfies
\[
                         A_4(H)\le {171\over16}.                      \tag{2}
\]

## Finite reduction

Choose one sharp plane and transport its normal to the fixed normal by a
member of \(GL(4,2)\).  Here \(|GL(4,2)|=20,160\), and the fixed-normal
stabilizer has order 1,344.  A fresh reconstruction produced exactly 3,920
sharp fixed-plane relations and exactly five stabilizer orbits.  Their
disjoint orbit sizes are
\[
                    112,\ 448,\ 672,\ 1,344,\ 1,344.
\]
The five orbit representatives have local-block counts
\[
             r=4,4,5,5,6,
\]
equivalently the catalog histogram is
\[
             r=4:2016,\qquad r=5:560,\qquad r=6:1344.
\]
Each representative has normalized selected-plane loss \(3/16\): the
unnormalized local loss sums are respectively 3, 6, and 12 for 4, 5, and 6
local class bits.

Close the local equalities before processing any off-plane token.  Distinct
local blocks can never be merged, so they form a clique \(K_r\).  The eight
off-plane labels occur as eight disjoint endpoint pairs, and the two
endpoints of each pair can never be merged.  There are no further permanent
conflicts.  Thus the exact conflict graph of every representative is
\[
                         K_r\ \sqcup\ 8K_2,                            \tag{3}
\]
with 14, 18, or 23 edges for \(r=4,5,6\).

A proper restricted-growth coloring of (3) is precisely a global
equivalence relation that retains the selected sharp local restriction.
The forward direction follows from equality closure and the permanent
conflicts.  Conversely, a proper coloring never merges two distinct local
blocks or the endpoints of an off-plane edge, so it reconstructs a unique
all-separated extension of that local relation.  Canonical class names are
assigned at first token occurrence.  The chosen normal transport and the
fixed-normal orbit minimization are deterministic after lexicographic
tie-breaking.  Hence the mapping is injective modulo the explicitly used
linear symmetry, and the five representative searches cover every selected
sharp relation.  No condition forbids another plane from also being sharp;
this is why the reduction proves the stronger selected-one theorem.

## Exact traversal and pruning lemma

After the local clique has introduced \(u=r\) colors, process each of the
eight off-plane edges as one ordered pair.  At a pair boundary with \(u\)
used colors, every proper restricted-growth continuation is in exactly one
of the following cases:
\[
\begin{array}{c|c|c}
\text{new colors} & \text{number of choices} & \text{next used-color count}\\
0 & u(u-1) & u\\
1 & 2u & u+1\\
2 & 1 & u+2.
\end{array}                                                          \tag{4}
\]
Thus (4), iterated for the remaining pairs and conditioned on a final target
\(C\), counts every terminal restricted-growth coloring once and only once.
As an independent closed-form check, its total agrees at every target with
the coefficient evaluation of the chromatic polynomial
\[
                         (q)_r[q(q-1)]^8.                              \tag{5}
\]

At a partial pair boundary \(p\), let \(c_p(x,\eta)\) be the loss contributed
by the completed edges and let \(u\) be the number of active class bits.
The program computes exactly
\[
                         L_u(p)=\sum_{\eta\in\mathbb F_2^u}
                                  \min_{x\in V}c_p(x,\eta).            \tag{6}
\]
For a terminal descendant with \(C\) colors, the dormant bits multiply (6)
by \(2^{C-u}\).  Every unprocessed edge adds a nonnegative summand for each
fixed \(x\), so
\[
  \rho_{\rm terminal}(\eta,\zeta)
       \ge \min_x c_p(x,\eta),
  \qquad
  \sum_{\eta,\zeta}\rho_{\rm terminal}(\eta,\zeta)
       \ge 2^{C-u}L_u(p).                                             \tag{7}
\]
Therefore the integer predicate
\[
                            16L_u(p)\ge9\,2^u                          \tag{8}
\]
is a sound target-uniform certificate for every descendant and every final
class count \(C\).  A node satisfying (8) is charged by the exact descendant
count from (4), rather than sampled or extrapolated.  Complementary bit
assignments and ternary endpoint patterns are merely exact representations
of (6); they change neither its value nor the inequality.

## Exhaustive certificate

The decisive traversal visited 781,019,068 pair-boundary nodes.  Of these,
767,919,851 satisfied (8), including 3,948,255 at exact equality.  It made
112,833,172,048 exact pair lookups and 248,636,580,464 exact ternary-pattern
operations.  The boundary census was
\[
\begin{array}{c|r|r}
d&\text{visited}&\text{safe}\ \\ \hline
0&5&0\\
1&147&0\\
2&5,347&18\\
3&235,803&8,225\\
4&12,115,186&6,351,273\\
5&368,678,869&362,657,786\\
6&344,985,849&344,081,015\\
7&46,334,006&46,157,678\\
8&8,663,856&8,663,856.
\end{array}
\]
Every terminal was certified safe.  For each global class count the exact
reconciled terminal total, followed by the unsafe total, is
\[
\begin{array}{c|r|r}
C&\text{terminal colorings}&\text{unsafe}\\ \hline
4&859,963,392&0\\
5&101,540,036,608&0\\
6&2,522,429,981,696&0\\
7&20,019,511,331,072&0\\
8&67,359,850,116,352&0\\
9&114,793,520,902,272&0\\
10&111,147,315,207,104&0\\
11&66,056,814,147,968&0\\
12&25,422,197,183,200&0\\
13&6,576,670,457,376&0\\
14&1,173,176,073,936&0\\
15&146,624,747,424&0\\
16&12,934,168,256&0\\
17&804,135,024&0\\
18&34,813,992&0\\
19&1,021,552&0\\
20&19,274&0\\
21&210&0\\
22&1&0.
\end{array}
\]
These are unweighted quotient-representative totals summed over the five
canonical skeleton records; weighting is unnecessary because each record is
proved safe.  The feasible union is exactly \(4\le C\le22\).

The prescribed completion-signature dynamic program was reserved for any
unsafe residual.  The residual set is empty: the decisive witness is
`no_residual_terminal`.  Thus no DP key-sufficiency assumption is needed in
the proof.

## Independent reconciliation

A separately written outer checker rebuilt the 3,920-relation catalog, the
20,160 linear maps, the 1,344-element stabilizer, the five disjoint orbits,
all five graphs (3), and the local block/loss census.  It independently
checked (4) against (5), parsed every decisive per-skeleton record through
exact end of file, and reconciled every target total above with unsafe count
zero.

It also recomputed all \(3^{15}=14,348,907\) ternary loss patterns directly,
performing 229,582,512 row checks.  The resulting total loss was 29,852,188;
the complementary-pair total was 59,704,376 and the largest pair sum was 11.
It checked the complement involution, endpoint truth table, dormant-bit
factors, and the threshold boundary through \(C=22\).  Its terminal verdict
is `INDEPENDENT_SELECTED_ONE_RECONCILED`.

The decisive sources and records are
`wave19_uniform_edge_cover_v3.*`; the independent records are
`wave19_independent_outer_check_v2.*`; and the catalog records are
`wave19_catalog_probe_v1.{out,log,cert}` generated by the corrected v3
translation unit.  Earlier build/run attempts and their predeclared
amendments are retained in the evidence inventory.  Those attempts failed
closed before producing an accepted mathematical verdict.

## Authentication and evidence inventory

The exact wave-19 input manifest was authenticated before work:

`2256ab342d3a74e8d2a1a2db5d89259a6960d585a8b8cccbe53f65e3f7b41f95  ROUTES/R-WALSH-MAX/input_manifest_wave19_v1.md`

Its explicit controlling hashes were checked exactly:

```text
003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7  STATEMENT.md
c6023ba43670ae4c97ab8a8c040c885564f15e8f1dd7e387b32c56c0a5c2a054  ROUTES/R-WALSH-MAX/baseline_audit_view_AC-0001.md
2a026c6b16ce740d1fd0109dcea56dd99692eeab8c01238e9c60b14d5acfc289  ROUTES/R-WALSH-MAX/baseline_failed_view_F-0001.md
b38412c15458af41e76dfc7c22840941c7e7bdb613a943be5cd16c557f966b1a  ROUTES/R-WALSH-MAX/baseline_proved_view_P-0001.md
a9638d50d180e429b6f9a353d8b67dcbc1b774e935154d24a93a7aa4602daa8b  ROUTES/R-WALSH-MAX/input_manifest_wave18_v1.md
01c0b61ca4fd2900573d66915a118537551f349fbe9f38b57ad78852b7eb05b3  ROUTES/R-WALSH-MAX/search_brief_wave18_v1.md
b999b5639d1288b0657eb84442198b321384d6e1b8d6fbe3e221347d5f884d5c  ROUTES/R-WALSH-MAX/wave18_deliverable_v1.md
0e7ff2a69b957ab60a5d27eb3f0773fcbefc4cd85bc6ea171ca03edc2fc29dab  EVIDENCE/R-WALSH-MAX/wave18_evidence_sha256_manifest_v1.out
0801261d87e648f39b09760a0355386c2f944bd26e2c5b0ea2e26223faa2ab86  EVIDENCE/R-WALSH-MAX/wave18_final_hashes_v1.out
00335593f6f71866b383171b972c94d91dbe12ade67186af408350595cd1440d  EVIDENCE/R-WALSH-MAX/wave18_exactly_one_next_test_v1.md
963cf354f7c1d899fcb4831f2984d569d32d76baaee7102bb78668348cd6191b  ROUTES/R-WALSH-MAX/search_brief_wave19_v1.md
```

Every recursively pinned digest from waves 18 through 7 was checked before
mathematical work.  The sealing recheck independently consumes all 28,568
records in the authenticated wave-18 recursive inventory and requires zero
digest mismatches, duplicates, or path-policy violations.  The complete
wave-19 artifact inventory is
`wave19_evidence_sha256_manifest_v3.out`; the small seal is
`wave19_final_hashes_v3.out`.  A mechanical checker requires all eleven
printed controlling records to equal both the authenticated manifest records
and the current file digests.  The two failed-closed inventory attempts and
their narrow amendments are themselves retained and hashed.

## Isolation declaration and protocol exposure

No filesystem object outside the recursively authenticated wave-19 allowlist
and the newly authored wave-19 route/evidence files was inspected.  No shared
ledger was edited, and no external or network source was used.

After the decisive exactly-one computation had begun but before this document
was sealed, an unsolicited live parent message containing cross-route
mathematical information was delivered and read.  A subsequent protocol
correction required it to be quarantined.  Its mathematical content was not
used in any source, computation, theorem, count, proof, or citation in this
deliverable.  Nevertheless, because it was read before sealing, strict
independent-wave credit is not claimed.  This disclosure does not alter the
allowlisted filesystem provenance or the checkable selected-one certificate.

## Terminal interface to the remaining domain

The theorem covers every all-separated relation having at least one sharp
plane, so the only all-separated domain not covered by this wave is the
zero-sharp domain.  A continuation may therefore begin with precisely those
relations for which all fifteen induced plane restrictions lie outside the
authenticated 3,920-member sharp catalog, and it must retain the final
all-fifteen-plane filter.  This is only a logical interface supplied by the
selected-one theorem: no candidate count, symmetry census, or zero-sharp
inequality is asserted here.  The global universal finite conjecture remains
dependent on that terminal domain.
