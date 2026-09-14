# R-WALSH independent wave 18 mathematical deliverable v1

Wave 17 proved the complete nine-class selected-pair layer.  The theorem below is not an
extrapolation from nine colors: it gives one exact prefix certificate that quantifies
simultaneously over every newly reachable continuation with 10 through 17 global classes.  It
therefore closes all remaining class counts in the selected-pair route.  No universal merge
descent, class-splitting monotonicity, neighboring-count inference, sampled bound, or overarching
counterexample search is used.

## 1. Exact class-count-uniform theorem

Let (H) be an oriented loopless class multigraph with fifteen edges bijectively labeled by
(mathbb F_2^4\setminus\{0\}), with the original shared class bits, selected sharp-pair skeleton
cover, and true loss (ho_H).

**Theorem (uniform selected-pair completion certificate).**  If (H) is a proper coarsening of
one of the 1,856 authenticated selected sharp-pair skeletons and has
(C\in\{10,11,\ldots,17\}) nonempty classes, then

\[
\boxed{\mathbb E\rho_H\ge\frac9{16}}.
\]

The certificate is stronger than the exactly-two-sharp assertion: it covers every proper
selected-pair coarsening, including a coarsening that acquires additional sharp planes.  Hence, in
particular, every relation with exactly two sharp three-plane restrictions and any remaining class
count (C=10,\ldots,17) satisfies the bound.

For the associated all-separated partition,

\[
A_4(\Pi)=\frac{45}{4}-\mathbb E\rho_H
\le \frac{45}{4}-\frac9{16}=\boxed{\frac{171}{16}}.
\]

The 1,856 skeletons have at most seventeen blocks.  Thus (C=10,\ldots,17) is the entire range
left after the authenticated lower-count and wave-17 nine-count selected-pair certificates; there
is no untested higher class count in this route.

## 2. Completion-monotone normalized signature

For a proper restricted-growth prefix (p), retain the labeled edges (E_p) whose endpoint
blocks are both colored.  With (u) active class bits put

\[
c_p(x,\eta)=\sum_{a\in E_p}
  1_{\{\eta_{t_a}\ne\eta_{h_a}\}}
  1_{\{a\cdot x\ne\eta_{h_a}\}},
\qquad
L_u(p)=\sum_{\eta\in\mathbb F_2^u}\min_x c_p(x,\eta).
\]

For every completion (H), omitted edges add a nonnegative integer to each fixed row cost, so
state by state

\[
\rho_H(\eta)\ge \min_xc_p(x,\eta).                                      \tag{1}
\]

If the final relation has (C\ge u) colors, its (C-u) future bits are dormant for the colored
edges.  Every active assignment has exactly (2^{C-u}) extensions, giving the exact identity

\[
L_C(p)=2^{C-u}L_u(p),\qquad \frac{L_C(p)}{2^C}=\frac{L_u(p)}{2^u}.          \tag{2}
\]

Consequently the single target-free predicate

\[
\boxed{16L_u(p)\ge9\,2^u}                                                \tag{3}
\]

certifies every proper completion of (p) at every feasible target count.  The decisive run
included 594,097 safe nodes at exact equality, so its comparison was the required weak inequality,
not an accidentally stronger strict test.

## 3. Exact complement-pair evaluation through seventeen active colors

Fix active color 0 to bit 0 and pair every active state with its global complement.  For a colored
edge, use ternary digit 0 when inactive, 1 when active with head bit 0, and 2 when active with head
bit 1.  Global complementation fixes activation and swaps digits 1 and 2.  Thus
(2^{u-1}) representatives give all (2^u) active states for every (u=1,\ldots,17); no equality
of the two losses in a pair is assumed.

All

\[
3^{15}=14,348,907
\]

ternary edge words were evaluated over all sixteen Walsh rows, for exactly 229,582,512 row checks.
The target-free pair sum is exactly (L_u(p)), so (3) is tested by integer cross multiplication.
The independent reconstruction used

\[
c_x=\operatorname{popcount}\bigl((A\cap W_x)\mathbin\triangle O\bigr),
\]

where (A) is the active-label mask and (O\subseteq A) the head-one mask.  It obtained

\[
\sum\rho=29,852,188,\qquad
\sum(\rho+\rho\circ\mathrm{swap})=59,704,376,\qquad
\max(\rho+\rho\circ\mathrm{swap})=11.
\]

It also checked 33,816,573 endpoint-orientation complement cases, all dormant projection factors
through target 17, and 2,872,340 exact inequality/equality lifts of (3).

## 4. One traversal covers every target (C=10,\ldots,17)

Order the blocks of a skeleton canonically.  At a prefix with (v) colored blocks and (u) used
colors, the traversal assigns the next block to every conflict-compatible old color and to the
unique next restricted-growth color.  Its only target-range rejection is

\[
u+(n-v)<10.                                                               \tag{4}
\]

If (4) is false, at least one terminal class count in (10,\ldots,n\) remains possible.  If it is
true, none is possible.  The independent checker verified this equivalence on all 1,140 abstract
prefix states with (0\le v\le n\le17).  Therefore every proper coloring with any final count
(C=10,\ldots,17) occurs exactly once unless an earlier prefix certifies it by (3).

At a safe prefix let the existing independent color classes be
(A_0,\ldots,A_{u-1}) and let (M) be the remaining blocks.  A completion uniquely chooses a
disjoint independent extension

\[
I_i\subseteq M\setminus N(A_i)
\]

for each existing class.  The leftover blocks are partitioned into (C-u) new nonempty
independent classes by the least-block recurrence

\[
F(M,k)=\sum_{\substack{I\subseteq M\text{ independent}\\m=\min M\in I}}
F(M\setminus I,k-1).                                                      \tag{5}
\]

Sequential old-class extensions followed by (5) are bijective.  The decisive source evaluated the
entire completion vector (C=10,\ldots,17) at each safe prefix, rather than rerunning or
extrapolating a neighboring target.

## 5. Independent proper counts and decisive reconciliation

An independent source checked every skeleton record and exact EOF and evaluated (5) with unsigned
128-bit arithmetic.  It reproduced all controlling counts through (C=9) and obtained

\[
\begin{array}{c|r}
C&\text{proper selected-pair coarsenings}\\\hline
9&25,987,806,080\\
10&13,224,678,656\\
11&3,945,158,912\\
12&717,552,512\\
13&80,934,880\\
14&5,628,832\\
15&232,704\\
16&5,200\\
17&48
\end{array}
\]

The uniform decisive run then gave

\[
\begin{array}{l|r}
\text{restricted-growth nodes}&69,175,178\\
\text{uniformly safe prefix nodes}&46,248,740\\
\text{exact-threshold safe nodes}&594,097\\
\text{complement-pair lookups}&6,176,666,392\\
\text{pattern copy/update operations}&14,881,295,496\\
\text{independent-submask visits}&10,811,931,886
\end{array}
\]

For every target separately, the safe-subtree count equaled the independent total:

\[
\begin{array}{c|r|r|r}
C&\text{safe relations}&\text{unsafe terminals}&\text{independent total}\\\hline
10&13,224,678,656&0&13,224,678,656\\
11&3,945,158,912&0&3,945,158,912\\
12&717,552,512&0&717,552,512\\
13&80,934,880&0&80,934,880\\
14&5,628,832&0&5,628,832\\
15&232,704&0&232,704\\
16&5,200&0&5,200\\
17&48&0&48
\end{array}
\]

The unrestricted finite envelopes computed before finalization were 176,230,074,647,040 prefix
nodes and 19,458,858,627,583,552 complement-pair lookups.  The compiled operational caps were
500,000,000,000 nodes, 5,000,000,000,000 lookups, 20,000,000,000,000 pattern operations, and
20,000,000,000,000 independent-submask visits.  No cap or timeout was hit.  Hence every proper
coloring at every remaining target lies in an individually certified subtree; there is no unsafe
terminal and no missing count.

## 6. Independent reconstruction and selected-pair coverage

The independent outer source rebuilt the 3,920-member local sharp catalog, all skeleton record
invariants, and the block/chromatic censuses.  It verified that the finest relation of every one of
the 1,856 skeletons has sharp set exactly \(\{1,2\}\).  It independently recomputed every
per-skeleton proper count for (C=4,\ldots,17), reconciled the new per-skeleton safe/unsafe vectors,
and also reproduced the controlling wave-17 nine-color certificate:
73,627,972 nodes, 55,699,864 safe nodes, 25,987,806,080 accounted relations, and zero unsafe
terminals.

Distinct nonzero normals in (mathbb F_2^4) are linearly independent, and (GL(4,2)) is transitive
on unordered pairs.  Send any selected sharp pair to \(\{1,2\}\).  Its two induced local relations
belong to the complete sharp catalog; their equality closure and permanent conflicts give one of
the authenticated skeletons.  Every global class is a union of skeleton blocks, and conflicting
blocks cannot merge, so the global relation is a proper skeleton coloring.  Conversely every
proper coloring preserves both selected local relations.  Canonical first-token block names and
restricted-growth color names make the representation injective for a fixed selected pair.  An
exactly-two-sharp relation has a unique pair.  Extra sharp planes do not invalidate the stronger
selected-pair loss certificate.

These arguments prove the theorem in Section 1.

## 7. Control reproduction, failed-closed amendment, and exact evidence

Before mathematical use, the assigned manifest digest

    a9638d50d180e429b6f9a353d8b67dcbc1b774e935154d24a93a7aa4602daa8b

was reproduced.  A recursive fail-closed verifier opened a dependency only after obtaining its
pathname and expected digest from an already verified authorization container.  It verified
28,568 exact files across 55 authorization containers, parsed 28,974 pins, reproduced all 82
wave-17 evidence entries, and found no mismatch, conflict, missing file, or out-of-scope path.

The first uniform source failed closed at compilation because a historical nested include canceled
an outer entry-point rename.  It emitted no binary or mathematical certificate.  The preserved
build amendment identifies `wave18_uniform_cover_v2.cpp` as the decisive corrected source; no
failed artifact supports the theorem.

All formal computations had a saved pre-run domain/runtime/memory/disk/I/O plan, named versioned
sources, exact integer arithmetic, hard caps, closed standard input, finite internal and independent
outer timeouts, versioned outputs/logs/certificates, and independent reconstruction.  The recursive
input inventory and the complete wave-18 artifact hash inventories bind the exact evidence.

## 8. Exact scope and proof-first next test

This theorem closes the complete remaining (C=10,\ldots,17) selected-pair layer and therefore the
remaining exactly-two-sharp class counts.  It does **not** prove the all-separated problem for
relations with zero or one sharp plane.  It does not claim universal refinement/merge monotonicity,
a signed-contraction inequality, or a universal lower bound for the auxiliary (B(H)).

The next positive target is the complete exactly-one-sharp layer.  Fix its unique normal by
(GL(4,2)), authenticate the canonical one-plane skeleton cover from all 3,920 sharp local
relations, and prove its coverage/injectivity under the stabilizer of that normal.  Apply the same
target-uniform predicate (3) first.  For its unresolved frontier, use the exact completion-signature
DP specified in `EVIDENCE/R-WALSH-MAX/wave18_exactly_one_next_test_v1.md`: the key retains the
remaining conflict graph, ordered existing class masks and allowed neighborhoods, every active
complement-pair ternary pattern, and the feasible target interval.  Prove key sufficiency, compute
the exact minimum completion-loss vector over every new shared class bit, and reconcile all safe
subtrees and filtered extra-sharp terminals to independent proper counts.  The positive test ends
only with zero unresolved terminal.  It is not permission to search for an overarching
counterexample.

## 9. Isolation declaration

I read only the exact files authorized by
`ROUTES/R-WALSH-MAX/input_manifest_wave18_v1.md`, including its recursively hash-locked same-route
dependency chain, and files newly authored by this assignment under `ROUTES/R-WALSH-MAX/` and
`EVIDENCE/R-WALSH-MAX/`.  I did **not** read current top-level `AUDIT_CHECKLIST.md`, `FAILED.md`,
`PROVED.md`, `REGISTRY.md`, or `RUN_STATE.md`; any other route; `CANDIDATES`; `AUDITS`; the source
PDF; transcript or conversation files; root synthesis; or live work.  No forbidden input
contributed pathname content, mathematics, code, or state.  I modified no shared durable ledger.
