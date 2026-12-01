# Five-cycle output graphs against an arbitrary opponent

Let $X,Y$ be independent stacks of independent fair signs. Let $f(Y)$ and $g(X)$ be the chosen physical labels. Join two distinct physical $X$-labels $i,j$ if the unordered pair $\{f(Y),f(-Y)\}=\{i,j\}$ has positive probability. Suppose this graph admits a homomorphism to $C_5$. Then every measurable opposing rule satisfies
$$
 u=4P-1\le25/64,\qquad P\le89/256<7/20.
$$
The local eight-arrow inequality proved below is sharp. Attainment of the displayed game bound is not required for the conclusion.

## The eight translates

Write $A=(X_{f(Y)}-X_{f(-Y)})/2$ and $B=(Y_{g(X)}-Y_{g(-X)})/2$. Averaging under the two independent global sign reversals gives $u=\mathbb E AB$. Label the cycle in order by the integers $1,2,3,4,5$ regarded as three-bit vectors. Its edges include $5,1$. For $t\in\mathbb F_2^3$ put $w_i(t)=(-1)^{i\cdot t}$. If a physical label has color $i$, multiply its sign by $w_i(t)$ to form the translated input $X^t$. Isolated labels can be colored arbitrarily. Each translation preserves the product law on all finite cylinders, hence on the full stack.

Fix $X=x$. Bob's eight half-differences on $x^t$ are fixed physical arrows
$$
 B_t(Y)=\big(Y_{g(x^t)}-Y_{g(-x^t)}\big)/2.
$$
For fixed $Y$ at which Alice's choice is nonzero, its endpoints have adjacent colors and the eight values of her half-difference have the form $(a w_i-b w_j)/2$ for signs $a,b$ and an edge $ij$ of $C_5$. There are only countably many disallowed physical pairs and their union is null. On a tie all eight values vanish. With cyclic subscripts define
$$
 F_i(B)=\sum_t w_i(t)B_t,\qquad
 H(B)=\tfrac12\max_{1\le i\le5}\big(|F_i(B)|+|F_{i+1}(B)|\big).
$$
Maximizing the two phases gives exactly $H(B)$. Averaging the translates yields $8u\le\mathbb E_X\mathbb E_Y H(B)$. It suffices to show $\mathbb E_Y H(B)\le25/8$ for every eight fixed physical arrows. Ties are harmless: replace each tied arrow by its own fresh independent fair physical arrow. Its conditional mean is zero and $H$ is convex.

## The support filter

Number translation slots by their three-bit integer $t$. The support of $(a w_i-bw_j)/2$ is a four-point coset perpendicular to $i+j$. The five cycle edges give four distinct nonzero directions, $1,3,4,7$. Their eight cosets have masks
$$
 15,85,102,105,150,153,170,240
$$
with bit zero corresponding to $t=0$. Write $\mathcal P$ for these masks. At any physical sign assignment let $z$ be the set of arrows with unequal endpoint signs. Then
$$
 H(B)\le h(z):=\max_{Q\in\mathcal P}|z\cap Q|.
$$

Ignore isolated physical vertices. For every remaining vertex $v$, let its star $s_v\in\mathbb F_2^8$ indicate its incident slots, counted as distinct even for parallel edges. The cut vector $z$ is the binary sum of the stars at the positive vertices. It is uniform on $C=\operatorname{span}\{s_v\}$ because every fiber of this linear map has equal size. No coordinate is identically zero, as the arrows are nonzero. Thus $z$ has full coordinate support in this sense. Write $r=\dim C$. If $8\sum_{z\in C}h(z)\le25\,2^r$, the desired inequality already holds in every orientation.

To check the remaining possibilities, enumerate the reduced row-echelon bases on the eight slots, from the least significant column first. Fix the set of pivot columns, put the identity there, and independently choose the free entries at nonpivot columns strictly to the right of each row's pivot. This enumerates every nonzero subspace exactly once. Translation of the slot indices by any $v\in\mathbb F_2^3$ multiplies each $F_i$ by the fixed sign $w_i(v)$, so preserves $H$ for every arrow word after this reindexing. For the residual spaces retain the lexicographically least sorted word list among their eight translates.

| Rank $r$ | Nonzero spaces | Full coordinate support | Residual spaces | Translation representatives |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 255 | 1 | 0 | 0 |
| 2 | 10,795 | 1,093 | 0 | 0 |
| 3 | 97,155 | 34,041 | 281 | 50 |
| 4 | 200,787 | 122,861 | 1,434 | 206 |
| 5 | 97,155 | 77,527 | 294 | 47 |
| 6 | 10,795 | 9,807 | 6 | 3 |
| 7 | 255 | 247 | 0 | 0 |
| 8 | 1 | 1 | 0 | 0 |

## All physical realizations of a residual space

A physical realization of $C$ has a multiset of nonzero stars in $C$ that spans $C$, covering each slot exactly twice. Conversely every such multiset defines a loopless physical multigraph with the prescribed cut space: make a distinct vertex for each star occurrence, and join the two occurrences covering each slot. Repeated stars represent distinct vertices and are allowed. Reversing any subset of the eight arrows supplies all orientations.

There are at most $2r$ nonisolated vertices. Indeed, if there are $v$ vertices and $c$ connected components, the sign-bit assignments with zero cut are exactly the $2^c$ assignments constant in each component. Hence $r=v-c$, and $v\ge2c$ gives $v\le2r$. The verifier chooses the least slot not yet covered twice and appends each possible star containing that slot that avoids every saturated slot. While the selected slot stays the same the appended masks must be nondecreasing. Every admissible multiset has exactly one such ordering, obtained by taking its remaining stars at the least unsaturated slot in sorted order. Reject a completed multiset if its binary rank differs from $r$. This enumerates physical vertex labels only up to permutation and preserves all eight labelled slots.

Orient each slot initially from its earlier to its later star occurrence. Fix its direction at the least slot of every connected component and enumerate all other direction flips. Reversing all arrows in one component has the same joint law as negating the physical signs in that component. Fix also the final physical vertex to have negative sign when summing the objective: negating all physical signs negates all arrows and preserves $H$. For each remaining sign assignment and orientation directly evaluate $H$. It is integral, since the parities of the five Walsh sums are all $|z|\bmod 2$. Only integer sums and comparisons are required.

| $r$ | Physical star multisets on retained spaces | Sign/orientation evaluations | Largest $\mathbb E H$ there |
| ---: | ---: | ---: | ---: |
| 3 | 88 | 90,112 | $3$ |
| 4 | 1,594 | 3,264,512 | $25/8$ |
| 5 | 5,637 | 23,089,152 | $25/8$ |
| 6 | 15,009 | 122,953,728 | $97/32$ |

These checks give $\mathbb E H\le25/8$ in the residual cases as well. The exact verifier implements the two tables, the incidence recursion, and all signed evaluations. Its bounded calculation uses 417,198 subspaces, 306 residual representatives, and 22,328 physical incidence multisets on those representatives. [Verifier](verify.cpp)

The eight physical arrows, in slot order,
$$
 (0,1),(2,0),(3,4),(1,0),(0,3),(4,1),(1,4),(4,2)
$$
attain the local bound. On the 32 assignments of the five physical signs the values $0,2,3,4$ of $H$ occur $2,6,8,16$ times respectively. Thus the local maximum is exactly $25/8$. Dividing by eight and returning to $P$ proves the stated one-sided upper bound.

## Quantitative and renewal consequences

Fix any assignment of cycle colors to the physical output hats on one side, and let $e$ be the probability that a nonzero antipodal arrow joins equal or nonadjacent colors. Every such pair has a common neighbor in $C_5$. Give each color a fresh hat, select a fixed common neighbor color for each bad unordered pair, and route the bad arrow along the path through that hat. A single fair coin chooses the first or second path edge in a canonical ordering of the old endpoints. Reverse this chosen arrow when the original orientation reverses, so each fixed coin gives a legal measurable five-cycle rule. Telescoping along the path, the coin-averaged half-difference is the original one divided by two. Conditional on the observed input, the old edge crosses with probability $1/2$. Hence the mean correlation lost is at most $e/4$, and averaging the bound on the two deterministic rules gives
$$
 u\le25/64+e/4.
$$
A strategy with $P>7/20$ requires $e>3/80$ for every assignment of five-cycle colors on each output side. [Path repair](../../PATH_REPAIR.md)

In the [heterogeneous graph-renewal theorem](../../../finite_five/GRAPH_RANK_RENEWAL.md), one can also admit any stage where one of the two current quotient graphs maps to $C_5$. If the two quotient ranks satisfy $r+s\ge6$, the new bound is $25/64\le(2/5)(1-2^{-r-s})$. For $r+s\le5$ the smaller rank is at most two, so the original small-rank estimates apply. This extension uses colorability after collapsing the earlier flat constraints at that stage.
