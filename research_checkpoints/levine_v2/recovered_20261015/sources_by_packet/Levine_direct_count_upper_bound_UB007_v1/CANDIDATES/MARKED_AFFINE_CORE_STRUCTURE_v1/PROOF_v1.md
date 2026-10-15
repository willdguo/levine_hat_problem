# Marked affine-core structure: standalone candidate proof

Date: 2026-10-07 UTC. Version: v1. Status: candidate only.

## Theorem and full model

Let G be a finite loopless multigraph with vertex set V and exactly 31 distinct edge objects. For each unordered pair of distinct vertices, at most two edge objects have that endpoint pair. Let lambda be a bijection from the edge objects onto the nonzero vectors of F_2^5. Edge orientations, if assigned, are arbitrary; connectivity and endpoint pairs in this theorem refer to the underlying undirected graph. The original vertex set is retained, including all isolated or unused vertices.

Fix a nonzero vector a in F_2^5 and distinct marked vertices u,v in V. Let F be a family of distinct linear functionals h:F_2^5 -> F_2 satisfying h(a)=1. For each h in F, let G_h be the full spanning subgraph consisting of all edges e for which h(lambda(e))=0. Assume that G_h has exactly one connected component containing an edge, that this component has five vertices, and that its vertex set W_h does not contain both u and v. All other vertices of G_h are isolated.

Then |F|<=6. If |F|>=3, there is a set Z contained in V with exactly six elements such that W_h is contained in Z for every h in F and u,v are not both in Z.

Neither adjacency of u and v nor a doubled endpoint pair is assumed.

## 1. Linear incidences, proved in the stated domain

All linear algebra here is over F_2. The dual space of F_2^5 has five coordinate functionals as a basis: a linear functional is uniquely determined by its values on the five standard basis vectors. Thus it has 32 elements, and F is finite.

We will use the following kernel count, with its justification. If r linearly independent functionals on F_2^5 are specified, extend them to a basis of the dual space. Such an extension can be obtained by repeatedly choosing a functional outside the span of the current independent list until that span is the full five-dimensional dual space. The map taking a vector to the five values of the resulting basis of functionals is injective: if all five values vanish, all functionals vanish on that vector, including the coordinate functionals, so the vector is zero. The map is therefore bijective between two sets each of size 32. Requiring the first r values to vanish leaves exactly 2^(5-r) choices for the remaining values. Hence the common kernel contains exactly 2^(5-r) vectors, of which exactly one is zero.

Every h in F is nonzero because h(a)=1. Each kernel consequently has 15 nonzero vectors, so its full kernel graph G_h has exactly 15 edge objects by the label bijection.

Two distinct members h,k of F are independent. A dependence between two nonzero functionals over F_2 would have both coefficients equal to one and would say h=k. Their kernels therefore have exactly seven common nonzero vectors. The full kernel graphs share precisely seven edge objects, since an edge belongs to both if and only if its label belongs to both kernels. Their edge union has 15+15-7=23 edge objects.

Any three distinct members h_1,h_2,h_3 of F are also independent. A nonempty dependence with one term would make a functional zero, and one with two terms would identify two of them. The only other possible dependence is h_1+h_2+h_3=0. Evaluating it at a yields 1+1+1=0, which is false in F_2. Their kernels consequently have exactly three common nonzero vectors.

This triple-independence argument uses only the common condition h(a)=1. It requires no second fixed vector or second prescribed functional value.

## 2. Capacities and distinct supports

For any t-element vertex set S, at most t(t-1) edge objects of G can have both endpoints in S. Indeed, looplessness leaves exactly t(t-1)/2 unordered pairs, and each pair supports at most two edge objects. In particular the capacities on three, four, and five vertices are six, twelve, and twenty, respectively. These bounds apply to all edge objects of G together, not separately to its subgraphs.

By hypothesis every edge of G_h has both endpoints in W_h: every component outside its unique component containing an edge is isolated. Each W_h has five elements.

Take distinct h,k in F. Their seven common edges all have both endpoints in W_h intersect W_k. If this intersection had at most three vertices, its capacity would be at most six, a contradiction. Hence |W_h intersect W_k|>=4.

The supports cannot be equal. If W_h=W_k, all 23 edges in the union of the two kernel graphs would lie on that five-element set, whose capacity is twenty. Therefore W_h and W_k are distinct, and two distinct five-element sets intersect in at most four elements. We have proved

|W_h intersect W_k|=4 for all distinct h,k in F.

In particular the map h -> W_h is injective.

## 3. Excluding three supports with a common four-element core

Suppose three distinct members of F have supports of the form

W_1=C union {p}, W_2=C union {q}, W_3=C union {r},

where |C|=4 and p,q,r are distinct vertices outside C. We show this is impossible.

Let K_i be the set of nonzero vectors annihilated by h_i. Each pairwise intersection K_i intersect K_j has seven elements. The triple intersection T=K_1 intersect K_2 intersect K_3 has three elements, by Section 1. The three sets

(K_1 intersect K_2) minus T,
(K_1 intersect K_3) minus T,
(K_2 intersect K_3) minus T

are pairwise disjoint: membership in two of them would give membership in all three K_i and hence in T. Each has four elements. Together with T, they give 3+4+4+4=15 distinct labels belonging to at least two of the kernels.

The edge carrying any of these labels belongs to at least two full kernel graphs. Its endpoints therefore lie in the intersection of the corresponding supports, which in the displayed configuration is C for every pair. The label bijection now places fifteen distinct edge objects on C. This contradicts the twelve-edge capacity of a four-element set. The displayed three-support configuration is impossible.

## 4. The common six-element container

Assume |F|>=3, and choose two distinct members with supports W_1 and W_2. By Section 2 there is a four-element set C and distinct vertices p,q outside C such that

W_1=C union {p}, W_2=C union {q}.

Put Z=C union {p,q}; it has six elements.

Consider the support W of any other member of F. Set t=|W intersect C|. Since W intersects each of W_1 and W_2 in four elements, we have

t+1_{p in W}=4 and t+1_{q in W}=4.

The indicator values are either zero or one, so t is either four or three.

If t=4, both indicators are zero. Since W has five elements, it has the form C union {r} for a vertex r outside C union {p,q}. Together with W_1 and W_2 this is precisely the impossible configuration of Section 3. Thus t cannot be four.

If t=3, both indicators are one. Those three elements of C together with p and q account for all five elements of W, so W is contained in Z.

This proves that every support other than the first two is contained in Z; the first two are contained in Z by construction. No vertex outside Z can occur in any of the supports.

## 5. The marked vertices and the family bound

Still assume |F|>=3. Distinct members have distinct supports, and every support is a five-element subset of the six-element set Z. Therefore each support omits exactly one vertex of Z, with different supports omitting different vertices. There are at least three distinct omitted vertices.

If both u and v belonged to Z, at least one of these three omitted vertices would be different from u and v, since u and v are just two distinct vertices. The corresponding support would contain both u and v, contrary to the hypothesis. Thus u and v are not both in Z.

There are exactly six five-element subsets of Z: each is determined uniquely by its single omitted vertex, and each of the six vertices can be omitted. Injectivity of h -> W_h gives |F|<=6 when |F|>=3. When |F| is zero, one, or two, the same bound is immediate. This proves both required conclusions.

## Scope check and provenance

The proof uses only the stated graph, label, functional, and marked-support hypotheses. Original isolated vertices are never removed or identified. Orientations have no effect because the argument uses only endpoints and undirected components. No edge is required to join u to v, and no multiplicity-two pair is required to exist. Although a is necessarily one of the labels, the location of its edge is never used. There is no second fixed label in the argument.

The permitted conditional doubled-pair reconstruction supplied provenance for the candidate mechanism, not an assumed lemma. All linear incidences, edge capacities, and support-set arguments needed for this theorem were proved above. No probability claim, game claim, validation of that source theorem, or conclusion concerning the infinite target in STATEMENT.md is made. No defect was found in this broader structural assertion during production. This is an immutable candidate submission, not an independent audit or promotion.
