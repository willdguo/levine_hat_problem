# Pre-audit reconstruction brief: R-WALSH-SELECTED-ONE-001, version 2

## Input boundary

A reconstruction may read only `STATEMENT.md`, this brief, and exact promoted
dependency statements named below.  The promoted-dependency list is empty.
The candidate proof, producing route, evidence, campaign baselines, audit
records, earlier candidate versions, and every other candidate file are
forbidden reconstruction inputs.

## Self-contained objects

Let \(V=\mathbb F_2^4\), let
\(\Omega=(V\setminus\{0\})\times\mathbb F_2\), and let \(H\) be an
equivalence relation on all thirty tokens satisfying
\((a,0)\not\sim_H(a,1)\) for every \(a\ne0\).  Give the \(C(H)\) global
classes independent uniform bits and define
\[
 \rho_H(\eta)=\min_{x\in V}\sum_{a\ne0}
 {\bf1}\{\eta_{[(a,0)]}\ne\eta_{[(a,1)]}\}
 {\bf1}\{a\cdot x\ne\eta_{[(a,1)]}\}.
\]

Define a local catalog on the nonzero labels \(1,\ldots,7\) of
\(\mathbb F_2^3\) from the five ordered-arc templates
\[
(01,01,23,02,12,13,03),\ (01,01,02,03,13,13,03),\
(01,01,23,04,14,14,04),\ (01,02,03,04,14,24,34),\
(01,02,03,04,14,24,45).
\]
For orientation mask \(m\), swap pair \(a\) when bit \(2^{a-1}\) is one;
types 0--2 require
\(\operatorname{par}(m\&75)=\operatorname{par}(m\&51)=0\), type 3 requires
zero parity for \(m\&75,m\&45,m\&30\), and type 4 requires parity one for
\(m\&75\) and parity zero for \(m\&45,m\&30\).
Apply every \(GL(3,2)\) label map and identify endpoints carrying the same
template vertex; the five disjoint image sets have sizes
\(1344,672,112,448,1344\), and their 3,920-member union is \(\mathcal S\).
Transport \(\mathcal S\) to any three-dimensional linear subspace
\(P\le V\) by any linear isomorphism; the result \(\mathcal S_P\) is
well-defined and every member has normalized seven-edge loss \(3/16\).

## Exact theorem and scope

For every such all-separated \(H\), existence of a plane \(P\) with
\(H|_{(P\setminus\{0\})\times\mathbb F_2}\in\mathcal S_P\) implies
\[
                         \mathbb E\rho_H\ge9/16
 \quad\text{and}\quad A_4(H)\le171/16.
\]
The maximum/minimum ranges include all sixteen rows, global class bits remain
shared across every restriction, additional catalog planes are allowed,
equality at the threshold is safe, and exact integer/rational reasoning is
required.  The claim does not cover same-class complementary pairs or
all-separated relations with no catalog plane, does not assert a broader
classification of local sharpness, and does not by itself prove the universal
finite conjecture or its infinite-game consequence.

## Intrinsically defined finite outputs

The catalog local-block histogram for \(r=4,5,6\) is respectively
\(2016,560,1344\), and the corresponding unnormalized local-loss sums are
\(3,6,12\).  The fixed-plane catalog has five orbits with sorted sizes
\(112,448,672,1344,1344\), and their extension graphs are
\(K_r\sqcup8K_2\) for \(r=4,4,5,5,6\).

For a pair-boundary prefix with \(u\) used classes, define
\(L_u(p)=\sum_{\eta\in\mathbb F_2^u}\min_x c_p(x,\eta)\), where \(c_p\)
contains exactly the seven selected-plane edges and the completed off-plane
pairs.  A prefix is safe when \(16L_u(p)\ge9\,2^u\).  The visited-prefix set
is the least set containing the five canonical roots and every proper
restricted-growth child of each unsafe nonterminal member; safe members and
depth-eight members have no children.  This set has 781,019,068 members,
767,919,851 safe members, and 3,948,255 safe members at equality.  Its
depthwise visited/safe counts are
\[
\begin{array}{c|r|r}
0&5&0\\1&147&0\\2&5347&18\\3&235803&8225\\
4&12115186&6351273\\5&368678869&362657786\\
6&344985849&344081015\\7&46334006&46157678\\8&8663856&8663856.
\end{array}
\]

For final class counts \(C=4,\ldots,22\), the exact accounted terminal totals
are
\[
\begin{array}{c|r@{\quad}c|r}
4&859963392&5&101540036608\\
6&2522429981696&7&20019511331072\\
8&67359850116352&9&114793520902272\\
10&111147315207104&11&66056814147968\\
12&25422197183200&13&6576670457376\\
14&1173176073936&15&146624747424\\
16&12934168256&17&804135024\\
18&34813992&19&1021552\\
20&19274&21&210\\22&1&&
\end{array}
\]
with zero unsafe terminals for every target and no residual terminal.  The
ternary loss domain has \(3^{15}=14,348,907\) words and sixteen literal rows
per word, hence 229,582,512 defined row evaluations.  Full reconciliation of
these mathematical outputs is denoted
`INDEPENDENT_SELECTED_ONE_RECONCILED`.

Counters called `pair_lookups` and `pattern_operations` in a producing
implementation are not claim outputs; no value or counting convention for
either is part of this reconstruction.
