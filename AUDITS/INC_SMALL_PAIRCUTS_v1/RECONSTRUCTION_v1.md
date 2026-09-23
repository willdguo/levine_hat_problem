# Independent reconstruction — `INC-SMALL-PAIRCUTS-001`, version 1

Status: **candidate**. Completeness: **incomplete**. This record does not validate any unseen candidate proof. Promoted dependencies: none. No outside-family review has run.

## Exact scope and inputs

The reconstruction attempted exactly the contract in `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CLAIM_CONTRACT_v1.md`: for every connected simple graph with fifteen edges, every bijective edge labeling by the nonzero vectors of \(\mathbb F_2^4\), and \(C\in\{7,8,9\}\), prove the three stated lower bounds for the probability of a cut support not contained in any affine chart \(Q_z\). The graph assumptions and labeling assumptions have not been changed.

The only mathematical inputs read were `STATEMENT.md`, the contract, and `PREAUDIT_BRIEF_v1.md`. Their exact hashes and all other exposures are in `RECONSTRUCTION_INPUT_MANIFEST_v1.md`. The accepted brief suggested neighbor-transfer graph compressions, universal vertices, singleton and two-vertex cuts, and hyperplane components. This attempt reconstructs the latter two counting ingredients. It does not reconstruct a justified compression or an extremal inequality strong enough to finish the contract.

## Candidate derivation: cut space and hyperplane components

For a vertex subset \(S\subseteq B\), let \(\delta(S)\subseteq E\) be its edge boundary. Let \(\mathcal K\) be the set of distinct cuts \(\delta(S)\). Connectedness implies
\[
\delta(S)=\delta(T)\quad\Longleftrightarrow\quad S=T\ \text{or}\ S=B\setminus T.
\]
Indeed, equality is equivalent to \(\delta(S\mathbin\triangle T)=\varnothing\), and a connected graph has no nonempty proper vertex subset with empty boundary. Consequently, \(\lvert\mathcal K\rvert=2^{C-1}\), and the original uniform vertex-bit distribution assigns probability \(2^{1-C}\) to each distinct cut. This accounts for both complementary assignments and the empty cut.

For each nonzero \(z\), let \(F_z\) be the spanning subgraph of \(G\) consisting of edges whose labels satisfy \(a\cdot z=0\). It has exactly seven edges. Write \(k_z\) for its number of connected components, counting isolated vertices. A cut belongs to the family
\[
\mathcal K_z=\{\delta(S):\ell(\delta(S))\subseteq Q_z\}
\]
exactly when \(S\) is a union of connected components of \(F_z\). Thus
\[
\lvert\mathcal K_z\rvert=2^{k_z-1}.
\]
The good-cut family is \(\mathcal G=\bigcup_{z\ne0}\mathcal K_z\), and the required probability is exactly
\[
p(G,\ell)=1-\frac{\lvert\mathcal G\rvert}{2^{C-1}}.
\]
The fifteen families are not treated as independent.

## Candidate derivation: removing singleton and two-vertex cuts from the union bound

Because \(C\ge7\), every nonzero cut having a side of size one or two has a unique such side. Define \(s_1\) and \(s_2\) to be the numbers of good cuts with that side of size one and two, respectively. Let \(i_z\) and \(j_z\) count the components of \(F_z\) of orders one and two. Within \(\mathcal K_z\), the number of these small nonzero cuts is
\[
t_z=i_z+\binom{i_z}{2}+j_z.
\]
Here singleton cuts correspond to isolated vertices; a two-vertex cut comes either from two isolated vertices or from one component of order two. These possibilities are distinct and exhaustive.

Put
\[
R_z=2^{k_z-1}-1-i_z-\binom{i_z}{2}-j_z.
\]
This is exactly the number of cuts in \(\mathcal K_z\) whose two sides both have size at least three. Counting each good small cut once and applying a union bound only to the remaining cuts gives
\[
\lvert\mathcal G\rvert\le1+s_1+s_2+\sum_{z\ne0}R_z. \tag{1}
\]
The empty cut contributes exactly one. No independence or uniqueness of a witness \(z\) is assumed.

## Candidate derivation: local bounds obtainable from seven simple edges

Let \(r_z=C-k_z\), the sum over nontrivial components of their orders minus one. Seven edges in a simple graph force \(r_z\ge4\): among graphs with \(r_z\le3\), concentrating all available component rank in a single component of order four gives at most \(\binom42=6\) edges. To justify that concentration bound, for positive integers \(a,b\),
\[
\binom{a+1}{2}+\binom{b+1}{2}\le\binom{a+b+1}{2},
\]
so combining two component-rank budgets never decreases the maximal edge count.

If \(r_z=4\), the only possible nontrivial component-order lists supporting seven edges are \((5)\) and \((4,2)\). Every other partition of the rank budget permits at most six edges. Substituting their isolated-vertex counts in the definition of \(R_z\) gives the rank-four entries below. For larger ranks, enumerate the partitions of \(C\) into \(k_z=C-r_z\) positive component orders; in each case the quantity being maximized is
\[
2^{k_z-1}-1-i_z-\binom{i_z}{2}-j_z.
\]
The complete resulting upper bounds are:

| \(C\) | \(r_z=4\) | \(r_z=5\) | \(r_z=6\) | \(r_z=7\) | \(r_z=8\) |
|---|---:|---:|---:|---:|---:|
| \(7\) | \(1\) | \(1\) | \(0\) | inapplicable | inapplicable |
| \(8\) | \(3\) | \(2\) | \(1\) | \(0\) | inapplicable |
| \(9\) | \(8\) | \(5\) | \(3\) | \(1\) | \(0\) |

For clarity, the potentially largest entries beyond rank four have the following direct checks. At \(C=7,r_z=5\), there are two components, so the bound is at most one. At \(C=8,r_z=5\), three components have total order eight; at least one component has order at most two, and hence \(t_z\ge1\), giving \(R_z\le3-1=2\). At \(C=9,r_z=5\), four components have total order nine; if there are at least two isolated vertices then \(t_z\ge3\), if exactly one then another component has order at most two and \(t_z\ge2\), and if none then at least three components have order two and \(t_z\ge3\). Thus \(R_z\le7-2=5\). With three components the unconditional bound is three, with two it is one, and with one it is zero. These observations cover the remaining entries.

Since \(s_1+s_2\le C+\binom C2\), equation (1) alone therefore yields only
\[
\begin{array}{c|c|c}
C&\lvert\mathcal G\rvert\text{ upper bound}&p(G,\ell)\text{ lower bound}\\
7&44&5/16\\
8&82&23/64\\
9&166&45/128
\end{array}
\]
These are auxiliary candidate inequalities, not the contract's bounds.

## Exact unresolved step

A sufficient missing global inequality for this counting route would be
\[
\begin{aligned}
C=7&\implies s_1+s_2+\sum_{z\ne0}R_z\le31,\\
C=8&\implies s_1+s_2+\sum_{z\ne0}R_z\le74,\\
C=9&\implies s_1+s_2+\sum_{z\ne0}R_z\le145.
\end{aligned} \tag{2}
\]
Equation (2) has not been established. It couples the good singleton and two-vertex cuts with the component patterns of all fifteen hyperplane subgraphs. Local maximization of each term loses precisely the compatibility information needed here. Nor has any neighbor-transfer operation been justified as preserving a usable upper bound for this coupled quantity or for the good-cut count. An unproved monotonicity claim for such an operation cannot serve as a dependency.

The decisive next test for this attempted reconstruction is an analytic proof of an explicitly stated compression inequality or of (2), with its direction and preservation of every graph and labeling hypothesis checked. The original contract remains incomplete in this record; the displayed auxiliary bounds cannot advance the unseen candidate's status.
