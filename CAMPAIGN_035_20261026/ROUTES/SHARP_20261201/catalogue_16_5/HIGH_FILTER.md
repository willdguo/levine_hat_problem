# Exact pricing filters before a high-rank physical scan

For a single quotient $E=S+D$ represented in the native coordinates, let $P$ be the image of the prospective annihilator $A=S^perp$ under restriction to the four simplex bits. This restriction is injective on $A$. Every actual $A$ picks exactly one lift of each $sin P$. A key belonging to $A$ cannot be a physical column, since that would make its physical position a zero column in $S$.

For each unsigned necessary price $k$ in the pinned graph scan write $F_k(z)$ for its integer Fourier coefficient in $E$. Use the same scaling as the native implementation. The total uses $5$ times the Fourier coefficient of the raw uniform sum and threshold $30|E|$. The 15 marked-position and 210 paired exterior prices use $5$ times the Fourier coefficient of the doubled exterior sum with threshold $32|E|$. In each case admissibility requires a strict inequality $sum_{zin A}F_k(z)>T_k$.

For each nonzero $s$ compute $M_k(s)=max_{z|D=s}F_k(z)$ over eligible lifts. At zero the required term is exactly $F_k(0)$. A lift $z$ of $s$ cannot appear in any admissible section of $P$ if for any $k$ one has
$$
 F_k(z)+F_k(0)+sum_{t
e0,s, tin P}M_k(t)le T_k.
$$
All subspace extensions containing an ineligible lift are thus safely omitted. For the final two independent generators of a section, write their lifts as $x,y$ and the previously built subspace as $H$. The four disjoint cosets are $H,H+x,H+y,H+x+y$. For a fixed $H$, each price sum on a translated coset depends only on the translate. Caching the eligible coset sums once allows the exact final uniform total and a second weighted necessary price to be checked directly for each pair. The retained sections are processed by the original graphic-minor and signed-gradient code. These two changes only move existing necessary tests earlier.

The optional forced-$K_4$ screen adds a structural inequality. A nondegenerate formal tetrahedron has labels $a,b,c,a+b,a+c,b+c$, with $a,b,c$ linearly independent in the formal four-space. Suppose the corresponding $E$-columns obey all three formal additive relations, so four triangular cycles are forced. In any physical realization its six edges form either a genuine $K_4$ or a doubled triangle; see the adjacent catalogue/analytic/RANK_EIGHT.md for the endpoint incidence proof. The doubled case requires identical cut columns on opposite edge labels. Their common column difference in $E$ is $t=operatorname{col}(a)+operatorname{col}(b)+operatorname{col}(c)$. If $tin A$, this particular screening step is skipped. If $t
otin A$, the core must be a genuine $K_4$.

For any orientation of a genuine core, at least one of its three $2+2$ splits $U$ has negative product of its four crossing signs. This parity is invariant under flipping all vertex signs, and no Walsh character can compensate it, since the four formal labels sum to zero. On that cut a mask whose core equals $U$ loses at least two from the unsigned total. For each split precompute the Walsh transform of
$$
 h(c)-f_U(c),qquad h(c)=max_{a
e0}|ccap H_a|,qquad
 f_U(c)=max_{a
e0}{|ccap H_a|-2,1_{ccap K=H_acap K=U}}.
$$
For every physical pair there is at least one qualifying split. If the three mean corrected totals all obey $mathbb E_S f_Ule6$, its signed total cannot exceed six, excluding strict $B>16/5$. This is computed exactly from the transform at the selected annihilator terms. The test applies separately to each forced tetrahedron. It is sound when extra physical incidences involve any edge of the core.
