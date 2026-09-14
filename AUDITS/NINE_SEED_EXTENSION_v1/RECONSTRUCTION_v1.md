# Proof-blind reconstruction of NINE-SEED-EXTENSION-001 v1

**Status: candidate.** This is a complete, independently written computer-assisted argument for the nine contracted inequalities. It is not a verdict on the unseen original candidate. No promoted dependency was supplied or assumed. The input and evidence hashes are frozen in `RECON_FREEZE_MANIFEST_v1.md` in this directory. Changes after the announced freeze require a new version.

## 1. Exact claim and inputs

Write `V=F_2^4`, with integer frequency and row labels in low-bit-first order. The tokens are `(a,b)` for `a=1,...,15` and `b in {0,1}`. A partition gives each nonempty class c one independent fair bit `e_c`, shared by every token in that class. For every row `x=0,...,15`, including zero, let `L_(a,b)(x)=a dot x+b mod 2`, interpreted as an integer zero or one. The score is

`A4(pi)=E_e max_(x in V) sum_(a=1)^15 sum_(b=0)^1 e_c(a,b) L_(a,b)(x)`.

All-separated means `c(a,0)!=c(a,1)` at every frequency. Let H have frequencies 1 through 7. The restriction intersects global classes with its fourteen tokens, retaining each surviving class without splitting or merging.

For each literal row below, the assertion proved is: **every** all-separated partition whose H restriction is that exact equivalence relation has `A4(pi)<=171/16`.

| Seed | Ordered endpoint pairs at frequencies 1,...,7 | r | Final C covered |
|---|---|---:|---|
| M1 | `(01,01,02,03,04,31,41)` | 5 | 5,...,21 |
| M2 | `(01,01,02,03,13,43,23)` | 5 | 5,...,21 |
| M3 | `(01,01,02,03,31,41,04)` | 5 | 5,...,21 |
| M4 | `(01,01,23,02,12,13,42)` | 5 | 5,...,21 |
| M5 | `(01,02,03,04,12,24,34)` | 5 | 5,...,21 |
| M6 | `(01,02,12,03,13,24,04)` | 5 | 5,...,21 |
| N3 | `(01,02,03,04,14,24,35)` | 6 | 6,...,22 |
| N7 | `(01,02,35,04,14,24,03)` | 6 | 6,...,22 |
| U | `(01,02,12,03,14,15,06)` | 7 | 7,...,23 |

Only the following outside mathematical inputs were read: the fixed `STATEMENT.md`, the exact `CLAIM_CONTRACT_v1.md`, and the generic `PREAUDIT_BRIEF_v1.md`, at the three hashes specified by the procedural assignment. The assignment itself was also read and hashed. No referenced source, original candidate proof, original evidence, audit, sibling artifact, route record, root record, web source, or other mathematical agent was consulted. Root communications concerned registration, compiler selection, bounds, hashes, and execution authorization only. No child agents were used. The original input manifest was saved before any mathematical execution.

## 2. A monotone deficit using the original shared bits

Let S be any set of frequencies with both tokens retained at each frequency, and put `N=|S|`. For a fixed assignment of the actual class bits, define

`T_S(e,x)=sum_(a in S,b in F_2) e_c(a,b) L_(a,b)(x)`

and

`F_S(e)=sum_(a in S) (e_c(a,0) OR e_c(a,1)) - max_x T_S(e,x)`.

At a frequency, exactly one of its two token functions equals one at each row. If both bits are zero, the contribution and its individual maximum are zero. If both bits are one, both quantities are one. If the bits differ, the individual maximum is one, and the row either attains it or loses one. Thus `F_S(e)` is precisely the minimum, over the sixteen rows, of a sum of nonnegative zero-or-one losses. In particular it is a nonnegative integer.

If `S` is contained in `S'`, then for every full class-bit assignment,

`F_S(e)<=F_S'(e)`,                                                   (1)

because additional nonnegative losses cannot decrease their minimum. This comparison makes no independence assumption about different frequencies.

The separation hypothesis makes the two endpoint bits at each individual frequency distinct independent fair bits. Their OR therefore has expectation `3/4`. Linearity of expectation gives

`E max_x T_S(e,x)=3N/4-E F_S(e)`.                                   (2)

For all fifteen frequencies this becomes

`A4(pi)=45/4-E F_full(e)`.                                          (3)

Consequently the contracted bound is equivalent to

`E F_full(e)>=9/16`.                                               (4)

Suppose a partial extension already satisfies `E F_S>=9/16`. Every allowed full extension preserves the existing class equalities and inequalities. Its existing class bits still have the same independent fair marginal distribution, and every genuinely new class receives an additional independent fair bit. Integrating (1) over those full bits proves (4) for every completion of that partial extension. This is the only mathematical pruning rule used below.

## 3. Exact finite evaluation of the pruning rule

Consider a partial partition with C currently present classes. At every row there is exactly one token function equal to one per retained frequency. Hence complementing all C class bits gives

`T_S(1-e,x)=N-T_S(e,x)`.

Pair each bit assignment with its complement, and choose as representatives the `h=2^(C-1)` assignments whose last class bit is zero. Set

`R(e)=max_x T_S(e,x)-min_x T_S(e,x)`,

and let `Rsum` be the sum of R over all h representatives. The sum of the two maxima in one complementary pair is `N+R(e)`. Thus

`E max_x T_S(e,x)=N/2+Rsum/(2h)`

and, by (2),

`E F_S=N/4-Rsum/(2h)`.

The exact test for `E F_S>=9/16` is therefore

`8 Rsum <= (4N-9) h`.                                              (5)

Equality is accepted. There is no floating-point comparison in (5).

For completeness, the implemented evaluation of Rsum is as follows. For each class c and each of the sixteen rows, form its contribution vector

`v_c(x)=sum_((a,b) in c, a in S) L_(a,b)(x)`.

Begin at the all-zero assignment with every row score zero. Enumerate the h assignments of the first `C-1` bits in binary reflected Gray order. Each transition flips one bit c, so add `v_c` to the sixteen row scores when that bit changes from zero to one and subtract it for the reverse change. At every assignment add the difference between the greatest and least of the sixteen scores to Rsum. This enumerates exactly all representatives and retains all sharing of actual class bits. The row loop explicitly includes `x=0`.

## 4. Canonical traversal of every extension

Fix the r seed class names exactly as displayed, even for N7, whose displayed names are not in first-appearance order. Traverse the outside tokens in the order

`(8,0),(8,1),(9,0),(9,1),...,(15,0),(15,1)`.

If C names are currently present, the next token may take any existing name `0,...,C-1` or the one new name C. If it takes the new name, increase C. At the second token of a frequency exclude exactly the name used by its first token. No other identification is excluded.

This is a bijection between the traversal leaves and all allowed extensions before the symmetry in Section 5: given an extension, distinguish its seed classes by their prescribed nonempty seed intersections and rename every genuinely new class by first appearance in this outside scan. Conversely, a leaf preserves all seed equalities and inequalities, has no empty class, separates each frequency pair, and imposes no other condition. The largest possible number of births is sixteen, so it covers exactly the required range `r<=C<=r+16`.

The following recurrence counts completions independently of any score test. Let `B(C,k;j)` count canonical completions with k frequency pairs still to assign and j final classes. Then

`B(C,0;j)=1` if `j=C`, and zero otherwise,

and

`B(C,k;j)=C(C-1) B(C,k-1;j)`

`             +2C B(C+1,k-1;j)+B(C+2,k-1;j)`.                       (6)

The disjoint cases are two distinct old names, exactly one new name at either endpoint, and two distinct new names. Their multiplicities are respectively `C(C-1)`, `2C`, and one. Thus (6) accounts for every permitted class birth, including a new singleton at the last token. A pruned partial branch is credited its full vector of B counts only after (5) succeeds.

## 5. The sole symmetry reduction

Translate the row by `t=(0,0,0,1)`. At frequencies in H this leaves both token functions unchanged. At every outside frequency it interchanges `L_(a,0)` and `L_(a,1)`. Therefore swapping the two endpoints at every outside frequency preserves the literal H restriction and the score, using the row bijection `x -> x+t`.

At frequency 8, the branch `(u,v)` with two distinct old names is thereby in bijection with `(v,u)`. The branch whose first name is new and second name old is in bijection with the one having those roles reversed; recanonicalize the names of genuinely new classes afterwards. These bijections preserve final class count and map full extension spaces to full extension spaces.

It suffices, at this first pair only, to retain pairs with `u<v`. Their coverage weight is two except when the pair introduces two new names. That latter branch is carried to itself after exchanging the two new class names and is retained with weight one; its entire extension space is searched without a further quotient. After these weights the first-pair coefficients are again exactly `r(r-1),2r,1`, as required by (6). No other frequency, class, row, or graph symmetry is assumed.

## 6. The finite procedure and why its successful completion proves the claim

The full independently written mathematical source is

`EVIDENCE/NINE_SEED_RECON_v1/recon_search_v3.cpp`

and its byte-identical fresh copy

`EVIDENCE/NINE_SEED_RECON_v1/recon_search_v4.cpp`.

Both have SHA256 `3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a`. These source files are part of this computer-assisted proof and contain the complete literal seed list and executable procedure. They import no external mathematical source or theorem.

At depth d the assigned frequencies are exactly `1,...,7+d`. At depths at least three, the procedure computes (5). On success it credits the whole completion vector (6) to `discharged` and returns. If the test fails at depth eight, the full leaf is recorded in `bad`. At every other unpruned node it enumerates precisely the canonical next-pair choices of Section 4, using Section 5 only at the root. A time limit records the affected whole subtrees in `unresolved`; it never credits them as discharged. Depths zero through two omit the score test only to save work, not to discard cases.

The maintained invariants follow by induction on this traversal. At each node, the prefix is its stated original shared-bit partition; the remaining full objects are exactly its B vector; and the four outcomes—discharge, failed full leaf, unresolved subtree, or disjoint canonical children—preserve the weighted total for each final class count. The symmetry bijections justify the root weights separately. Therefore successful exhaustion, with every final count discharged and no unresolved or bad count, proves that every representative extension satisfies (4). Section 5 transfers the same bound to its paired extensions.

The source implements the vectors of Section 3 directly: at frequency a and row x, the `(a,0)` token contributes `parity(a & x)` and `(a,1)` contributes its complement to their respective class vectors. All sixteen rows are scanned. The Gray transition uses the single changed bit to add or subtract its vector; its maximum and minimum are the original row-score extrema. Thus the only pruner is exactly (5), not a surrogate objective.

All relevant arithmetic is exact and in range. Since each of the sixteen outside token names belongs to at most 23 classes, any completion count is at most `23^16<2^80`; the unsigned 128-bit count arithmetic cannot overflow. A weighted representative subtree counts distinct full objects and obeys the same full-domain bound. For scoring, `N<=15`, `C<=23`, `h<=2^22`, and `Rsum<=15*2^22<2^26`. Both sides of (5) are smaller than `2^29`, safely within signed 64-bit arithmetic. Individual row scores lie in `[0,N]`. Work counters are not used to establish a pruning inequality or a coverage total.

The first authorized compile attempt failed at a missing system header before any search and is preserved. A fresh registered runner then compiled the unchanged source with the system compiler and completed M1. Another fresh registered runner completed the remaining eight seeds. The runners gave compilation and search subprocesses explicit external timeouts and disconnected standard input. All actual mathematical searches ended normally before their internal limits. These operational limits therefore remove no case from the completed results.

| Seed | Every final class count | Search status | Unresolved | Bad leaves |
|---|---|---|---:|---:|
| M1 | 5,...,21 | `COMPLETE_BOUND` | 0 | 0 |
| M2 | 5,...,21 | `COMPLETE_BOUND` | 0 | 0 |
| M3 | 5,...,21 | `COMPLETE_BOUND` | 0 | 0 |
| M4 | 5,...,21 | `COMPLETE_BOUND` | 0 | 0 |
| M5 | 5,...,21 | `COMPLETE_BOUND` | 0 | 0 |
| M6 | 5,...,21 | `COMPLETE_BOUND` | 0 | 0 |
| N3 | 6,...,22 | `COMPLETE_BOUND` | 0 | 0 |
| N7 | 6,...,22 | `COMPLETE_BOUND` | 0 | 0 |
| U | 7,...,23 | `COMPLETE_BOUND` | 0 | 0 |

The exact output files are `recon_search_v3.M1.log` and `recon_search_v4.{M2,M3,M4,M5,M6,N3,N7,U}.log` under `EVIDENCE/NINE_SEED_RECON_v1`; all hashes are in the freeze manifest. Each lists every final class count separately with equal total and discharged counts, zero unresolved and bad counts, and successful accounting.

## 7. Independent finite-coverage and literal-input check

There is a second count of the full extension space, not using recurrence (6). Suppose exactly k new classes are present. Give them k temporary distinct names and require every new name to occur outside, while none of the r old names is required to occur outside. With q available names, each outside frequency has exactly `q(q-1)` allowed ordered pairs, so there are `[q(q-1)]^8` assignments. Inclusion-exclusion over the k required new names, followed by forgetting their temporary labels, gives

`D(r,k)=(1/k!) sum_(j=0)^k (-1)^j binom(k,j)`

`                         * [(r+k-j)(r+k-j-1)]^8`.                  (7)

The division by k! is valid because all k new names occur, so their permutation action is free and every extension has exactly k! such descriptions. Old seed classes are distinguished by the seed tokens and are not divided out. Thus (7) independently counts exactly all extensions ending at `C=r+k`, for every `0<=k<=16`. In particular it includes both boundaries: `D(r,0)=[r(r-1)]^8` and `D(r,16)=1`.

The separately written checker `EVIDENCE/NINE_SEED_RECON_v1/coverage_check_v1.py`, SHA256 `7d4d5a44925cb84ce4ff1c9a593714241f5a0e48ead6684d46184f861ef82cf8`, uses arbitrary-precision integers to evaluate (7). It verifies the fixed hashes of its allowed inputs and own search outputs; parses the actual contract and source seed rows to compare every endpoint orientation and r literally; requires exactly all nine names and all seventeen final counts per seed; and compares each reported total and discharged count to (7), requiring zero unresolved and bad counts and a complete final status. It does not import or execute the search algorithm.

Its separately registered, bounded execution exited zero. Its immutable output, SHA256 `68a3415fdec03d4bbf5e323d87095aea71a906a12737e25377a1481eefa9ad93`, records nine literal-input passes, all closed-form counts, and

`INDEPENDENT_COVERAGE_PASS entries=153 seeds=9`.

This independent arithmetic check addresses total finite coverage. The pruning inequality, correctness of each row score, uniqueness of canonical extension descriptions, and symmetry coverage remain the separate mathematical arguments already proved above; they are not inferred from matching totals alone.

## 8. Conclusion and scope

Fix any of the nine seeds and any all-separated partition in its exact contracted domain. The canonical traversal and root symmetry put its extension in a fully discharged represented subtree. Equations (1) and (5), or their full-depth instance, give `E F_full>=9/16`. Applying (3),

`A4(pi)<=45/4-9/16=171/16`.

This proves each of the nine universal inequalities, with every specified final class count. No gap in extension coverage, pruning, symmetry, endpoint conventions, or stated quantifier range is left as an assumption in this reconstruction. Its computational dependencies are the included finite sources and their recorded executions; this is a computer-assisted candidate argument, not a formal proof-assistant certificate or an assigned verification status.

The reasoning permits arbitrary growth of seed classes, arbitrary reuse of new classes, new singleton classes, disconnected class graphs, parallel frequency edges, high-degree classes, and any other sharp restrictions. It does not test or assume any such graph or local-score condition. It uses no catalogue completeness, local-score classification, selected-sharp result, or global all-low-local premise. It does not assert that any arbitrary partition contains one of these seeds, does not resolve S-0001 or an infinite-game bound, and does not assign promotion or outside-family independence. The unseen original candidate has not been assessed.
