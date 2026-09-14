# Pre-audit reconstruction brief: R-WALSH-SELECTED-ONE-001, version 3

## Input boundary

A reconstruction may read only `STATEMENT.md`, the separately supplied exact
`CLAIM_CONTRACT_v2.md`, this brief, and the separately supplied
`PROMOTED_DEPENDENCIES_v2.md`. The promoted-dependency list is empty. The candidate proof,
producing route, evidence, campaign ledgers, audit records, earlier candidate or brief versions,
and every other candidate file are forbidden reconstruction inputs.

## Exact claim contract

The complete exact contract follows verbatim.

# Exact claim contract: R-WALSH-SELECTED-ONE-001, version 2

## 1. Global objects and endpoint convention

Let \(V=\mathbb F_2^4\) and
\[
 \Omega=(V\setminus\{0\})\times\mathbb F_2.
\]
For every \(a\ne0\), the token \((a,0)\) is the tail of the directed edge
labelled \(a\), and \((a,1)\) is its head.  A global relation \(H\) is an
equivalence relation on all thirty labelled tokens, or equivalently a set
partition into \(C=C(H)\) nonempty classes.  It is **all-separated** when
\[
                (a,0)\not\sim_H(a,1)\qquad(a\ne0).                    \tag{1}
\]
No restriction is placed on identifications between tokens having different
frequency labels.

Assign one independent uniform bit to every global class and write
\(\eta_{[(a,b)]}\) for the bit of the class containing \((a,b)\).  For
\(\eta\in\mathbb F_2^C\), define
\[
 \rho_H(\eta)=\min_{x\in V}\sum_{a\ne0}
  {\bf1}\{\eta_{[(a,0)]}\ne\eta_{[(a,1)]}\}
  {\bf1}\{a\cdot x\ne\eta_{[(a,1)]}\}.                              \tag{2}
\]
The minimum includes all sixteen rows, including \(x=0\), and
\(\mathbb E\rho_H=2^{-C}\sum_{\eta\in\mathbb F_2^C}\rho_H(\eta)\).

## 2. Intrinsic definition of the 3,920-member catalog

Use the nonzero binary vectors of \(W=\mathbb F_2^3\), encoded by the integers
\(1,\ldots,7\), as seven directed labels.  An ordered pair in the following
list specifies the tail and head vertex of that label:
\[
\begin{aligned}
T_0={}&(01,01,23,02,12,13,03),\\
T_1={}&(01,01,02,03,13,13,03),\\
T_2={}&(01,01,23,04,14,14,04),\\
T_3={}&(01,02,03,04,14,24,34),\\
T_4={}&(01,02,03,04,14,24,45).
\end{aligned}                                                        \tag{3}
\]
For a seven-bit integer \(m\), reverse pair \(a\) exactly when bit
\(2^{a-1}\) of \(m\) is one.  Retain precisely the masks satisfying
\[
\begin{array}{c|c}
j&\text{mask equations over }\mathbb F_2\\ \hline
0,1,2&\operatorname{par}(m\mathbin{\&}75)=0,
       \quad\operatorname{par}(m\mathbin{\&}51)=0,\\
3&\operatorname{par}(m\mathbin{\&}75)=
   \operatorname{par}(m\mathbin{\&}45)=
   \operatorname{par}(m\mathbin{\&}30)=0,\\
4&\operatorname{par}(m\mathbin{\&}75)=1,
   \quad\operatorname{par}(m\mathbin{\&}45)=
   \operatorname{par}(m\mathbin{\&}30)=0.
\end{array}                                                         \tag{4}
\]
Apply every element of \(GL(3,2)\) to the seven labels, interpret common
vertex names as equality classes of the fourteen ordered endpoint tokens, and
canonicalize class names by their first occurrence in the scan
\((1,0),(1,1),\ldots,(7,0),(7,1)\).  Let \(\mathcal S_W\) be the union of the
resulting five sets.  They are disjoint with sizes
\[
                 1344,\ 672,\ 112,\ 448,\ 1344,                      \tag{5}
\]
so \(|\mathcal S_W|=3920\).

For a three-dimensional linear subspace \(P\le V\), choose a linear
isomorphism \(W\to P\) and transport labels, retaining endpoint bit \(b\).
Because (3)--(4) are closed under \(GL(3,2)\), the resulting set
\(\mathcal S_P\) is independent of the chosen isomorphism.  This
constructively defined set is the **exact 3,920-member sharp catalog** used in
this contract.  Every member is all-separated and has seven-edge normalized
loss exactly \(3/16\).  The theorem below requires literal membership in this
set and does not require a broader classification of all possible local
relations.

## 3. The contracted theorem

For every all-separated global relation \(H\) on \(\Omega\), if there exists
at least one three-dimensional linear subspace \(P\le V\) such that
\[
                         H|_{(P\setminus\{0\})\times\mathbb F_2}
                         \in\mathcal S_P,                              \tag{6}
\]
then
\[
                         \boxed{\mathbb E\rho_H\ge {9\over16}}.       \tag{7}
\]
For the exact score \(A_4\) in `STATEMENT.md`, every all-separated relation
satisfies
\[
                         A_4(H)={45\over4}-\mathbb E\rho_H,            \tag{8}
\]
and therefore (7) gives
\[
                         \boxed{A_4(H)\le {171\over16}}.              \tag{9}
\]

The existential quantifier in (6) includes exactly-one-catalog-plane
relations and relations having two or more catalog-plane restrictions.  The
proof may select any one eligible plane; no uniqueness, compatibility among
several local witnesses, or independence among their class bits is assumed.

## 4. Exact finite-certificate outputs

The catalog members have local-block and unnormalized local-loss histograms
\[
\begin{array}{c|ccc}
r&4&5&6\\ \hline
\#\text{ catalog members}&2016&560&1344\\
\sum_{\eta\in\mathbb F_2^r}\rho_{\rm local}(\eta)&3&6&12.
\end{array}                                                         \tag{10}
\]
Under the fixed-plane symmetry there are five catalog orbits, with sorted
sizes \(112,448,672,1344,1344\), and their global extension conflict graphs
are \(K_r\sqcup8K_2\) for \(r=4,4,5,5,6\).

For the following traversal counts, a visited node means one restricted-growth
prefix at a boundary between ordered off-plane pairs for which \(L_u(p)\) is
evaluated.  The visited-prefix set is defined recursively from the five root
prefixes: a safe prefix has no children, an unsafe prefix with fewer than
eight completed pairs has every proper restricted-growth child, and an unsafe
prefix with eight completed pairs is terminal.  A safe node satisfies
\(16L_u(p)\ge9\,2^u\), and an exact-threshold safe node satisfies equality.
With these intrinsic definitions, the traversal has 781,019,068 visited
nodes, 767,919,851 safe nodes, and 3,948,255 exact-threshold safe nodes.
For final class counts \(C=4,\ldots,22\), its exact accounted totals are
\[
\begin{array}{c|r@{\qquad}c|r}
4&859963392&5&101540036608\\
6&2522429981696&7&20019511331072\\
8&67359850116352&9&114793520902272\\
10&111147315207104&11&66056814147968\\
12&25422197183200&13&6576670457376\\
14&1173176073936&15&146624747424\\
16&12934168256&17&804135024\\
18&34813992&19&1021552\\
20&19274&21&210\\
22&1&&
\end{array}                                                         \tag{11}
\]
and the unsafe total is zero for every entry.  The residual output is exactly
`no_residual_terminal`; no completion-signature DP premise is used.  The
independent outer output is exactly the verdict
`INDEPENDENT_SELECTED_ONE_RECONCILED`.

The archived producing program also reports counters named `pair_lookups` and
`pattern_operations`.  Those counters measure implementation-specific table
access and array-update work.  They are noncontractual evidence metadata: no
atomic-operation, evaluation-order, caching, batching, or replay-count
convention is imposed, and neither counter or its recorded value is a claim
output or reconstruction obligation.

## 5. Edge cases and nonclaims

- Global class bits remain shared wherever a class meets several labels or
  both the selected plane and its complement; restriction never splits or
  merges surviving global classes.
- Equality in \(16L=9\,2^u\) is certified safe; every comparison is integer
  exact, with no floating-point tolerance or sampling.
- The selected catalog restrictions use \(r\in\{4,5,6\}\) classes and there
  are sixteen off-plane tokens, so every contracted relation has
  \(4\le C\le22\); no extra bound on identifications is imposed.
- Empty global classes are forbidden, while local restriction deletes empty
  intersections exactly as in `STATEMENT.md`.
- The theorem does not cover a relation having a same-class complementary
  pair, an all-separated relation with no catalog plane, or the universal set
  of partitions by itself.
- It does not prove the finite conjecture or the bound on \(V_2\), does not
  assert any zero-sharp candidate count, and does not use a retracted Direct
  claim or a transformed-ancestor/set-only interface.
- The constructive catalog is the object quantified in (6); no claim that a
  different intrinsic definition of local sharpness has no additional
  members is part of R-WALSH-SELECTED-ONE-001.

## 6. Version boundary

Version 1 remains immutable and its failed reconstruction verdict remains in
force.  Version 2 changes no mathematical object, theorem, proof inequality,
catalog member, traversal prefix, terminal count, or zero-unsafe conclusion.
It removes only the undefined implementation-work counters from the required
output interface and supplies a no-hint reconstruction brief.  Version 2 must
complete a fresh full verification cadence; no v1 verdict is inherited.


## Reconstruction hints

None.

