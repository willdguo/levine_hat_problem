# Modular conditional doubled-pair theorem v2

Date: 2026-10-07 UTC. Status: candidate conditional proof; no promotion asserted.

## Scope, dependency, and provenance

This proves exactly the domain and both conclusions of CONTRACT_v1.md in this directory, conditional on MAC001. The sole assumed mathematical premise is the promoted marked affine-core structure contract, CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md, SHA-256 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33. Its exact bytes are copied to PREMISES/MAC001_STATEMENT_v1.md. No claim about the infinite Levine-hat target follows here.

The older CONDITIONAL_DOUBLE_PAIR_v1 reconstruction was read as candidate proof-bearing provenance. Its mathematical assertions are not assumed. This production is not proof-blind, is not independent search credit, and does not inherit any earlier proof's gates. Every probabilistic, incidence, and rank assertion used below is proved here. MAC001 alone supplies the structural conclusion at its explicitly identified invocation.

## 1. Conditioning on original vertex bits

All linear algebra is over F_2. Let a and b be the labels of the two edge objects with endpoint pair {u,v}; write c=a+b. Bijectivity makes a and b distinct and nonzero, hence linearly independent: the only nonzero scalar in F_2 is 1. Thus c is nonzero and is different from both a and b. The unique c-labelled edge has endpoints x,y with x different from y. Its unordered endpoint pair differs from {u,v}, since a third edge on that pair would violate the multiplicity bound.

Set L=epsilon_u+epsilon_v and M=epsilon_x+epsilon_y. As linear forms on the original finite bit space F_2^B, L and M are nonzero and distinct: their supports are precisely their unordered endpoint pairs. Hence they are linearly independent. The map epsilon -> (L,M) has rank two and is onto F_2^2. Each fiber is a translate of its kernel and has 2^{|B|-2} elements. Uniform independent bits therefore give each output probability 1/4. Since Q={L=1,M=0},

Pr(Q)=1/4.

All subsequent conditioning uses this event in the original bit space.

## 2. A functional description of the failure event

For any subset D of F_2^5 minus {0}, there is no odd-cardinality zero-sum subset of D if and only if a linear functional h on F_2^5 equals 1 on every element of D.

For the forward implication, consider the linear map from the coefficient space F_2^D to F_2^5 taking (t_s) to sum t_s s. Every vector in its kernel has even coefficient sum, by the assumed absence of an odd zero-sum subset. Consequently the coefficient-sum functional factors through the image span(D): define h(sum t_s s)=sum t_s. Two representations differ by a kernel vector, so this is well-defined and linear. Extend a basis of span(D) to one of F_2^5 and set h arbitrarily on the added basis vectors. The result has h(s)=1 for all s in D. Conversely, such an h applied to a zero sum shows that its number of distinct summands is even. For D empty the coefficient space is zero-dimensional and the same proof applies.

On Q, both a and b belong to the active label set D. Thus all possible witnessing functionals lie in

H={h:F_2^5 -> F_2 linear : h(a)=h(b)=1}.

Extend a,b to a basis of F_2^5. Values on its last three vectors are freely chosen, so H has eight elements. Each is nonzero, and each satisfies h(c)=0.

For h in H let G_h be the full spanning graph of the edge objects whose labels s satisfy h(s)=0, and let A_h mean that every edge of G_h is inactive. A nonzero h has kernel dimension four, so G_h has exactly fifteen edge objects, one for each nonzero kernel vector. The statement that h equals 1 on all active labels is precisely A_h. The equivalence just proved gives

O^c intersect Q = Q intersect (union over h in H of A_h).

Every A_h implies M=0, since the c-labelled edge belongs to G_h.

## 3. Direct graph-rank and probability calculations

For any spanning subgraph J on B define r(J)=sum_C (|C|-1), summing over all connected components, including isolated vertices. Every edge of J is inactive exactly when the bits are constant on each component: equality propagates along paths, and constant component bits satisfy every edge. If J has m components, this permits exactly 2^m assignments of the |B| bits, so its probability is 2^{m-|B|}=2^{-r(J)}. Under this constraint, every assignment of the m component bits is equally likely, so those component bits are independent uniform bits.

If u,v lie in the same J-component then the constraint forces L=0. Otherwise their component bits are independent, and L is uniform. In particular, with r_h=r(G_h), because A_h implies M=0,

Pr(A_h | Q)=0 if u,v are connected in G_h,

Pr(A_h | Q)=2^{1-r_h} if u,v are not connected in G_h.

Indeed the second numerator Pr(A_h intersect Q) is 2^{-r_h}/2 and the denominator is 1/4.

A connected component on t+1 vertices can have at most 2 times binomial(t+1,2)=t(t+1) edge objects. Write t_1,...,t_j for the positive component ranks of G_h. Then

15 <= sum_i t_i(t_i+1) <= (sum_i t_i)((sum_i t_i)+1)=r_h(r_h+1),

because expanding the right-hand side adds the nonnegative cross terms 2 sum_{i<j}t_i t_j. For r_h<=3 the last bound is at most 12, so r_h>=4.

If r_h=4 and j>=2, the possible partitions of 4 into positive component ranks are (3,1), (2,2), (2,1,1), and (1,1,1,1). Their respective edge capacities are 14,12,10,8, all less than 15. Thus r_h=4 forces exactly one component containing edges, on five vertices, with every other vertex isolated.

Call h exceptional if r_h=4 and u,v are not connected in G_h. Its unique five-vertex component has vertex set W_h, and W_h does not contain both u and v. For an exceptional h,

Pr(A_h | Q)=1/8.

For every other h the conditional probability is at most 1/16: it is zero if u,v are connected, and otherwise nonexceptionality and r_h>=4 force r_h>=5. Let F be the family of exceptional functionals and k=|F|.

## 4. The explicit MAC001 invocation and the remaining incidence proof

The original graph is finite and loopless, has thirty-one labelled edge objects with maximum endpoint multiplicity two, retains every original vertex, and has the required bijection of labels. The vector a is nonzero and u,v are distinct. The family F consists of distinct linear functionals with h(a)=1. By Section 3, for each h in F its full spanning kernel graph has exactly one component containing edges, that component has five vertices, and all other vertices are isolated. Also W_h does not contain both marks. These verify every hypothesis of MAC001 without adding any assumption to our theorem.

Invoke MAC001. It gives k<=6 and, if k>=3, a six-element subset Z of B containing every W_h and not containing both u and v. This containment and marked-vertex exclusion are the only structural conclusions assumed from the premise. The size bound k<=6 is available but is not needed for the final numerical bound.

We prove separately the incidence facts needed for probabilities. For distinct exceptional h,j, these two nonzero functionals are linearly independent: over F_2 any nontrivial dependence between two distinct nonzero functionals is impossible. The joint kernel has dimension three and contains exactly seven nonzero vectors. Label bijectivity therefore gives exactly seven common edge objects in G_h and G_j, and their union has fifteen plus fifteen minus seven, or twenty-three, edge objects.

Every common edge has both endpoints in W_h intersect W_j. A set of at most three vertices supports at most 2 times binomial(3,2)=6 edge objects, so |W_h intersect W_j|>=4. Equality of the five-element sets is impossible: their union graph would then have twenty-three edge objects on five vertices, whose capacity is 2 times binomial(5,2)=20. Consequently

|W_h intersect W_j|=4, and |W_h union W_j|=6.

When k>=3, each union W_h union W_j is a six-element subset of the six-element Z supplied by MAC001, so it equals Z. Each of the two kernel graphs is connected on its own five-vertex set; their four common vertices ensure that their union is connected on Z. Requiring every edge of this union to be inactive is therefore exactly the event

T={all six original vertex bits on Z agree}.

It follows that A_h intersect A_j=T for every distinct exceptional pair. Moreover T is contained in every exceptional A_h, because all of its edge endpoints lie in Z. These are equalities and inclusions on the entire original probability space, not merely after conditioning.

## 5. Conditional union calculation and conclusion

If k<=2, apply the union bound on the conditional probability space Q and the estimates from Section 3:

Pr(O^c | Q) <= k/8+(8-k)/16=(8+k)/16 <=10/16.

If k>=3, use Z and T from Section 4. Out of the 2^6 assignments on Z exactly two have all bits equal, so Pr(T)=1/32. The c-labelled edge belongs to every exceptional kernel graph and hence has endpoints in Z. Thus T implies M=0. Since u,v are not both in Z, at least one of their bits remains outside Z. Conditional on T the outside bits are still independent fair bits, independent of the common bit on Z. If exactly one of u,v is outside, its fair bit makes L uniform; if both are outside, the sum of their independent fair bits makes L uniform. Therefore

Pr(T intersect Q)=Pr(T)/2=1/64,

Pr(T | Q)=(1/64)/(1/4)=1/16.

The k events A_h minus T for exceptional h are pairwise disjoint, since every pairwise intersection of the A_h is T. They and T partition the exceptional union. Additivity, with all probabilities conditional on Q, therefore gives

Pr(union over h in F of A_h | Q)
= Pr(T | Q)+sum_{h in F}(Pr(A_h | Q)-Pr(T | Q))
=1/16+k(1/8-1/16)=(k+1)/16.

Adding the union bound for the other 8-k events yields

Pr(O^c | Q) <= (k+1)/16+(8-k)/16=9/16<=10/16.

In either case Pr(O | Q)>=1-10/16=3/8. Together with Section 1 this is exactly the required pair of conclusions.

## 6. Domain and dependency check

Nothing was assumed about connectivity of the original graph. Isolated vertices are included throughout; extra components are included in r(J). Parallel edge objects were kept distinct for label counts, capacities and intersections. Orientations play no role in endpoint sums or connectivity. The empty active set is handled in Section 2 and does not satisfy O; on Q it cannot occur because a and b are active. The model always uses independent fair bits on original vertices, never newly postulated independent bits on a quotient graph. Component-bit distributions were derived by counting original assignments.

The sole unproved mathematical statement invoked is MAC001 at Section 4. The prior reconstruction is disclosed exposure, not a logical dependency. There is no remaining gap relative to MAC001, no strengthened universal conclusion claimed, and no assertion of a proof or refutation of V_2=7/20.
