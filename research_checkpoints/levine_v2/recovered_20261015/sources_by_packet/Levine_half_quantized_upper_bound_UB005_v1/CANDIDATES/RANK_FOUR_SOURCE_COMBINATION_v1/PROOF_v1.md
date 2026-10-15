# Rank-four source combination: complete modular proof v1

Status: candidate only; no verification, promotion, or numerical game consequence is claimed.

## Premise boundary

The only imported mathematical results are the exact six contracts reproduced unchanged in DEPENDENCIES. Their full source paths and SHA256 hashes appear in AUTHOR_INPUT_MANIFEST_v1.md. EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 authorization admit these exact statements as promoted premises despite their unchanged historical candidate headers. We use only their explicit conclusions on their explicit domains. In particular, no connected combination theorem, disconnected extension, or odd-zero-sum equivalence is imported.

Write V = F_2^4 and Q_z = {a in V: a dot z = 1} for nonzero z. All graph edges below remain separate objects, even when endpoints coincide across distinct edges.

## 1. The pointwise odd-zero-sum equivalence

We prove the following directly for every subset A of V \ {0}:

A contains an odd-cardinality subset summing to zero if and only if A is contained in no Q_z with z nonzero.

If A is contained in Q_z and S is any subset of A summing to zero, linearity of the dot product gives

0 = (sum_{a in S} a) dot z = sum_{a in S} (a dot z) = |S| modulo 2.

Thus S cannot be odd.

Conversely, suppose A contains no odd zero-sum subset. If A is empty it is contained in every Q_z, so the desired converse holds. Assume A is nonempty. For any x in the linear span H of A, choose coefficients c_a in F_2 with x = sum_{a in A} c_a a, and define f(x) = sum_{a in A} c_a. This is well-defined: if c and d represent the same x, then the subset with coefficients c_a+d_a = 1 has vector sum zero. Its cardinality is even by hypothesis, so sum_a c_a = sum_a d_a. Addition of coefficient vectors shows that f is linear. For every a in A its one-term representation gives f(a) = 1.

Extend f to a linear functional F on V as follows. Choose a basis of H by successively retaining vectors that are outside the span of those already retained. Adjoin vectors outside the current span until the resulting list spans V. Give each newly adjoined basis vector value zero and keep f's values on the basis of H; linear extension defines F on V and agrees with f on H. With s_1,...,s_4 the standard coordinate vectors, set z = (F(s_1),...,F(s_4)). For every x, expanding x in these coordinate vectors gives F(x) = x dot z. Since A is nonempty and F(a) = 1 on A, F is not the zero functional and z is nonzero. Therefore A is contained in Q_z. This proves both directions, including the empty-set case.

The construction just given proves the needed linear-functional assertion directly; no additional source theorem is being assumed.

## 2. Removing unused vertices without changing the probability

Start with a graph G as in the contract. Let W be its set of vertices incident to at least one edge, and let G_0 be the graph on W with exactly the same edge objects and labels. All edge endpoints are in W. The restrictions of independent fair bits on B to W are still independent and fair: for every specified assignment on W there are exactly 2^{|B|-|W|} extensions to B. Every edge activity indicator depends only on that restriction. Consequently the full joint distribution of the fifteen labelled edge indicators, and hence of the active-label set, is identical for G and G_0. Since there are fifteen edges, W is nonempty. Every component of G_0 has an edge and at least two vertices.

## 3. A connected replacement preserving the full joint cut law

Let the vertex sets of the connected components of G_0 be W_1,...,W_k. Choose a root r_i in each W_i. Construct H by identifying precisely these k roots to one vertex r and making no other identifications. Formally, H has vertex set

{r} disjoint union the sets W_i \ {r_i},

and an edge object of G_0 is given the endpoints obtained by replacing r_i by r within its own component. Keep its label and, if supplied, its corresponding endpoint orientation. Thus H has fifteen edge objects and the identical bijection onto V \ {0}.

There are no loops: an original edge has distinct endpoints in one component, and the vertex map restricted to that component is injective. Each image component is connected and contains r, so H is connected. Every remaining nonroot vertex is incident to an edge, and r is incident to an edge because each original root was nonisolated. Thus H has no isolated vertices. Its vertex count is

C = 1 + sum_i (|W_i|-1) = |W|-k+1.

This construction also preserves the number m of distinct unordered endpoint pairs. Within a component the vertex map is injective, so two endpoint pairs have the same image exactly when they were the same pair. Between different components a coincident image pair would have to have both its vertices in the intersection of the two image vertex sets, which is {r}. That would be a loop and has already been excluded. Thus no new endpoint-pair coincidence is introduced. Parallel edges remain exactly the originally parallel edge objects.

We now prove equality of the full joint edge-cut distributions, rather than merely equality of individual edge marginals. In G_0 let epsilon be the original independent fair vertex bits. Define, for every nonroot v in W_i,

x_v = epsilon_v + epsilon_{r_i},

and set x_{r_i}=0 for purposes of formulas. The mapping from all epsilon bits to the tuple consisting of the k bits epsilon_{r_i} and all |W|-k nonroot bits x_v is a bijection of binary assignment sets: its inverse is epsilon_v = x_v + epsilon_{r_i}. Therefore all coordinates of this tuple are independent and fair. In particular, the entire vector (x_v) over all nonroot vertices is uniform on F_2^{|W|-k}, jointly across different components.

Adjoin one independent fair bit t. Define bits eta on H by eta_r = t and eta_v = t+x_v at every nonroot vertex. The map (t,(x_v)) -> (eta_r,(eta_v)) is again a bijection, with inverse t = eta_r and x_v = eta_v+eta_r. Since its input is uniform on F_2^C, the eta bits are independent and fair on all vertices of H.

For any edge uv in component W_i, interpret a root endpoint's x value as zero. In the original graph,

epsilon_u+epsilon_v = x_u+x_v,

because the two copies of epsilon_{r_i} cancel. In H its corresponding endpoints have bits t+x_u and t+x_v, whose sum is also x_u+x_v. Thus in this coupling every one of the fifteen labelled edge activity indicators agrees simultaneously. The active-label sets are equal for every outcome of this coupling. Consequently G_0 and H have exactly the same active-label-set law under their respective independent original-vertex-bit models. The shared t creates no forbidden dependence in H: the bijection above proves its vertex bits are independent. We have not conditioned either graph's vertex bits or assumed that the unmodified root-identification map preserves their law.

## 4. Exhaustive connected case coverage

It remains to prove the noncontainment probability bound for H. Let m be its number of distinct unordered endpoint pairs, C its vertex count, and

p = Pr[for every nonzero z in V, D_H is not a subset of Q_z],

where H has the independent fair eta bits established above. Since H has fifteen edge objects, 1 <= m <= 15. The following cases are exhaustive.

### Case 4.1: m <= 13

H is finite, connected, loopless, has fifteen edges with bijective nonzero rank-four labels, and uses independent fair original-vertex bits. The first alternative in INC_DENSE_SUPPORT_v1 applies and gives p >= 3/8. There is no vertex-count restriction needed for this application.

### Case 4.2: m = 14

All hypotheses of INC_SINGLE_DOUBLE_v1 hold: H is finite, connected, loopless, has precisely fifteen edge objects and precisely fourteen distinct unordered endpoint pairs, with the required bijection and independent fair bits. Hence p >= 3/8 for every C.

### Case 4.3: m = 15

There are fifteen distinct endpoint pairs and fifteen edge objects. Therefore no pair is repeated; because loops are excluded, H is simple as an undirected graph. Directions, if supplied, are irrelevant to this undirected graph and to every edge-cut indicator.

If C <= 6, the second alternative in INC_DENSE_SUPPORT_v1 applies and gives p >= 3/8.

If C is 7, 8, or 9, let K count the four-element vertex subsets inducing all six pairs. This is the same quantity in INC_CLIQUE_BOUND_v1 and INC_CLIQUE_PROBABILITY_v1. H is connected, simple, has fifteen edges, and is in their stated vertex-count range. The first contract gives respectively K <= 9, K <= 6, or K <= 5. Applying the second contract with the very same H and labeling yields:

- C = 7: p >= (41-K)/64 >= (41-9)/64 = 32/64 >= 24/64 = 3/8.
- C = 8: p >= (59-K)/128 >= (59-6)/128 = 53/128 >= 48/128 = 3/8.
- C = 9: p >= (120-2K)/256 >= (120-10)/256 = 110/256 >= 96/256 = 3/8.

If C = 10, H satisfies INC_RANK_NINE_TREE_v1: it is connected and loopless with ten vertices, fifteen edges, and at least fourteen represented endpoint pairs (indeed fifteen), with the required labeling and independent bits. Hence p >= 201/512 >= 192/512 = 3/8.

If C >= 11, H has no isolated vertices, fifteen edges, and at least fourteen endpoint pairs. Its number of components is one, so C-1 >= 10. These are exactly the relevant graph hypotheses of INC_SPARSE_SHORT_CYCLES_v1; the labeling and bit-law hypotheses also hold. Therefore p >= 13/32 >= 12/32 = 3/8.

Every possible integer C falls in exactly one of the displayed vertex-count ranges in Case 4.3. Thus every possible H satisfies p >= 3/8.

## 5. Conclusion in the original scope

Sections 2 and 3 show that the original graph G and the connected replacement H have identical laws for their full active-label sets. Section 4 therefore gives

Pr_G[for every nonzero z, D(epsilon) is not a subset of Q_z] >= 3/8

under the original independent fair bits on all vertices of B, including unused ones. Apply the pointwise equivalence of Section 1 to A = D(epsilon) for each assignment. Its event is exactly the existence of an odd zero-sum subset, so that event has the same probability and the same lower bound.

Orientations do not enter any definition except as optional decorations: epsilon_u+epsilon_v is symmetric in its endpoints. All constructions retain edge objects and their distinct labels, and all allowed disconnected graphs, parallel edges, and unused vertices have been addressed. This proves the entire contract from exactly the six authorized premises. No conclusion outside that contract is asserted.
