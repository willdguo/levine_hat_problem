# SUPPORT-LOSS-001 proof-blind reconstruction v1

Status: candidate. This is a complete reconstruction of the exact claim contract, not a verdict on an unseen candidate proof, and it does not promote any claim. This file is frozen on creation.

## Inputs, scope, and dependencies

The only mathematical inputs read were:

1. `STATEMENT.md`, fixed S-0001, SHA-256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
2. `CANDIDATES/SUPPORT_LOSS_v1/CLAIM_CONTRACT_v1.md`, SHA-256 `cca49af8cd8977cd7f9272e206b125f0bc0c7e61f368b29f0aca3f79d876dc7b`.
3. `CANDIDATES/SUPPORT_LOSS_v1/PREAUDIT_BRIEF_v1.md`, SHA-256 `47981e6832ea7d7a2ba139bfef31f1204d4f0e6cc02cd8c715041c9a36d810a3`.

The assigned contract and brief hashes were verified. The immediate input manifest is `RECONSTRUCTION_INPUT_MANIFEST_v1.md`; the preliminary argument was saved as `RECONSTRUCTION_EARLY_ARGUMENT_v1.md` before this proof was developed. Neither preliminary artifact supplies a mathematical dependency.

No promoted dependencies are used. All identities and event estimates specific to this problem are proved below from the fixed definitions and elementary finite mathematics. No candidate proof, other audit, search artifact, registry, root state, FAILED material, other conversation, or normative source named inside S-0001 was read. No web access, mathematical executable, computational enumeration, or child agent was used. File reading, hashing, directory creation, and writing these artifacts were administrative operations only.

The assertion proved is that every all-separated partition in dimension four satisfies

    E_e Delta_pi(e) >= 3/32.

There is no none-sharp hypothesis. This document asserts neither optimality of the constant nor the complete S-0001 target.

## 1. Scores and complementary assignments

Fix any all-separated partition. Its nonempty classes form a finite vertex set V. For each nonzero frequency a in F_2^4, write u_a for the class of (a,0) and v_a for the class of (a,1). Separation means u_a != v_a. Construct an undirected multigraph G with vertex set V and one edge labelled a joining u_a and v_a. Thus G has exactly fifteen edges and no loops; parallel edges and disconnected components are allowed.

For an assignment e in {0,1}^V, let e^c be its componentwise complement. Define its cut support by

    S(e) = {a != 0 : e_(u_a) != e_(v_a)}.

In particular, S(e^c)=S(e). The probability law throughout is the original law of mutually independent fair bits on all vertices V.

Write f_e(x) for the global selected score and f_(H,e)(x) for its restriction to a three-dimensional linear hyperplane H. Every row x in F_2^4 is retained. For each frequency and every row, the two complementary affine bits sum to one. Therefore

    f_(e^c)(x) = 15 - f_e(x),
    f_(H,e^c)(x) = 7 - f_(H,e)(x).                         (1)

Every fixed nonzero frequency a lies in exactly seven of the fifteen hyperplanes H_z. Indeed the solutions of a dot z=0 form a three-dimensional subspace of F_2^4 with eight elements, and exactly seven of these z are nonzero. Consequently, for every e and every row x,

    sum_H f_(H,e)(x) = 7 f_e(x).                         (2)

Choose a global maximizing row x for e. Using (2), the support loss is

    Delta_pi(e)
      = sum_H [max_t f_(H,e)(t) - f_(H,e)(x)].           (3)

Every summand is a nonnegative integer. Thus Delta_pi(e) is a nonnegative integer. Moreover, if Delta_pi(e)=0, every summand in (3) is zero: this chosen global maximizing row also maximizes every actual hyperplane restriction. This holds for any choice of the global maximizing row.

## 2. Two zero losses forbid an additive triple in the cut

We first prove the elementary fact that a constant restricted score has no cut frequencies on its restriction. For a nonzero a let

    chi_a(x) = (-1)^(a dot x).

Because the affine bits are integer-valued zero or one,

    L_(a,0)(x) = (1-chi_a(x))/2,
    L_(a,1)(x) = (1+chi_a(x))/2.

Hence for any frequency subset T,

    sum_(a in T) [e_(u_a)L_(a,0)(x)+e_(v_a)L_(a,1)(x)]
      = (1/2) sum_(a in T) (e_(u_a)+e_(v_a))
        + (1/2) sum_(a in T) (e_(v_a)-e_(u_a)) chi_a(x). (4)

The average of chi_b over all sixteen rows is zero for b != 0: select a coordinate in which b is one, and translation by the corresponding coordinate vector pairs rows with opposite character values. Also chi_a chi_b=chi_(a+b), so the average of chi_a chi_b is one if a=b and zero otherwise. If the function on the left of (4) is constant, multiply (4) by chi_a and average over all rows. For every a in T, this gives

    0 = (e_(v_a)-e_(u_a))/2.

Thus e_(u_a)=e_(v_a) for every a in T, as claimed. In particular, this conclusion applies both to a hyperplane restriction and to the global score.

Now suppose simultaneously that

    Delta_pi(e) = Delta_pi(e^c) = 0.                    (5)

Let x maximize f_e, and let y maximize f_(e^c). By (1), y minimizes f_e. By (3) and its counterpart for e^c, x maximizes f_(H,e) and y minimizes f_(H,e) for every hyperplane H.

Put z=x+y, with addition in F_2^4. If z=0, the same row both maximizes and minimizes f_e, so f_e is constant. The preceding character argument gives S(e) empty.

If z != 0, consider the actual hyperplane H_z={a:a dot z=0}. For every a in H_z and either b, the rows x and y give the same value to L_(a,b). It follows that

    f_(H_z,e)(x) = f_(H_z,e)(y).

The left side is the maximum and the right side the minimum of this restricted score. The restricted score is therefore constant on all rows. Applying (4) gives

    S(e) intersect H_z = empty,

or, equivalently,

    S(e) is contained in {a:a dot z=1}.                (6)

Call an unordered triple {a,b,a+b}, with a and b distinct and nonzero, an additive triple. Its three frequencies are distinct and nonzero. No additive triple can lie in the set in (6): the three dot products with z would all equal one, while their sum must equal (a+b+(a+b)) dot z=0. Nor can the empty set contain an additive triple.

Define the event

    B = {S(e) contains an additive triple}.

We have proved that B excludes (5). Since both losses are nonnegative integers, this gives the pointwise estimate

    Delta_pi(e) + Delta_pi(e^c) >= 1_B(e).              (7)

This step uses actual restrictions with their original shared bits. No independence between restrictions is asserted or needed.

## 3. A cut-probability lemma for fifteen labelled edges

We prove that the class graph always satisfies

    P(B) >= 3/16.                                     (8)

For a set F of three edge labels, let A_F be the event that all three edges cross the random class cut. When F is an additive triple, A_F is a subset of B.

### 3.1. Parallel edges

Suppose two different frequency edges a and b have the same unordered pair of endpoints. The third frequency c=a+b is distinct from both a and b. On the event that the common endpoint bits differ, both a and b cross the cut. This event has probability 1/2.

If the edge c has the same unordered endpoints too, it crosses automatically on this event. Otherwise it is a different nonloop edge. If it has one endpoint in common with the parallel pair, its other endpoint has a fair independent bit, so its conditional probability of crossing is 1/2. If it has no endpoint in common, its two independent fair endpoint bits differ with probability 1/2, independently of the first event. Thus in all cases

    P(A_{a,b,c}) >= 1/4.

This proves (8) whenever G has parallel edges.

### 3.2. At least five additive triples are forests in a simple graph

It remains to consider a simple graph G with fifteen edges. There are exactly thirty-five additive triples in F_2^4 minus zero: there are 15*14/2 unordered pairs of distinct nonzero frequencies, and each additive triple is counted by exactly its three constituent pairs. Thus the number of triples is (15*14/2)/3=35.

We need a rough bound on the number of ordinary graph triangles in G. Every nonempty subgraph of G has a vertex of degree at most five. Otherwise that subgraph would have minimum degree at least six, hence at least seven vertices, and consequently at least 7*6/2=21 edges, more than the fifteen available.

Successively remove a vertex of degree at most five until no vertices remain. For a vertex at the moment of removal, write d for its number of remaining neighbors. Assign each graph triangle to its earliest removed vertex. That vertex is incident to at most d(d-1)/2 assigned triangles. For every integer d between zero and five,

    d(d-1)/2 <= 2d.

Every graph edge is counted in exactly one of the removal degrees d. Hence the number of graph triangles is at most

    sum_vertices d(d-1)/2 <= 2 sum_vertices d = 30.

At most thirty of the thirty-five additive triples can therefore form graph triangles. At least five additive triples do not form graph triangles. In a simple graph, any set of three distinct edges which contains a cycle must be precisely a triangle. Consequently each of these at least five triples is a three-edge forest.

### 3.3. Cut events for three-edge forests

For any three-edge forest F, its event A_F has probability 1/8. To see this directly, each nontrivial tree component with t edges has t+1 vertices. Requiring every one of its edges to cross the cut fixes the alternating bipartition bits once one vertex bit is chosen, so exactly two of its 2^(t+1) assignments work. Its success probability is 2^(-t). Distinct components involve disjoint original independent class bits. Multiplying their probabilities, and leaving all vertices outside F unrestricted, gives 2^(-3)=1/8.

Fix a three-edge forest F. Conditional on A_F, all vertices in each tree component have the two alternating bipartition values, and the choice of which side receives which bit is an independent fair choice for each component. Every isolated vertex is also a separate component with an independent fair bit. It follows that, for any unordered pair of distinct vertices u,v:

- if they lie in opposite bipartition parts of the same component, e_u != e_v is forced;
- if they lie in the same bipartition part of one component, e_u != e_v is impossible;
- if they lie in different components, its conditional probability is 1/2.

There are at most four vertex pairs for which difference is forced. Here is the complete count. A forest with three edges has one of the following nontrivial component patterns: one tree on four vertices; one tree on three vertices and one tree on two vertices; or three trees on two vertices. In the first pattern the bipartition sizes are 1 and 3, or 2 and 2, producing respectively three or four cross-part vertex pairs. In the second pattern they produce two plus one pairs, for a total of three. In the last pattern they produce one plus one plus one, also three. Isolated vertices produce none.

Because G is simple, at most four graph edges have endpoint pairs whose difference is forced by A_F. If a different three-edge forest F' has exactly the same event A_(F')=A_F, then all three edges of F' must be among those at most four edges. Thus at most four distinct three-edge subsets, and hence at most four distinct additive triples, can give one and the same forest cut event.

There are at least five forest additive triples by Section 3.2. Therefore two of them, F and F', have distinct events A_F and A_(F'). Both events have probability 1/8. We next show

    P(A_F intersect A_(F')) <= 1/16.                   (9)

If every edge of F' were forced to cross on A_F, we would have A_F contained in A_(F'). Since both events have the same probability and every elementary assignment has strictly positive probability, the events would be equal. Their distinctness therefore supplies an edge of F' which is not forced to cross on A_F. The preceding component analysis says that, conditional on A_F, this edge crosses with probability either zero or 1/2. Since A_(F') requires it to cross, (9) follows from P(A_F)=1/8.

Both chosen triples are additive, so their union event is contained in B. Using (9) gives

    P(B) >= P(A_F union A_(F'))
         = P(A_F)+P(A_(F'))-P(A_F intersect A_(F'))
         >= 1/8+1/8-1/16
         = 3/16.

This finishes the proof of (8), including both the simple and multigraph cases.

## 4. Expected support loss

The original product law is invariant under e -> e^c. Taking expectations in (7), and then applying (8), gives

    2 E_e Delta_pi(e)
      = E_e [Delta_pi(e)+Delta_pi(e^c)]
      >= P(B)
      >= 3/16.

Therefore

    E_e Delta_pi(e) >= 3/32,

which is exactly the universal claim of SUPPORT-LOSS-001.

## 5. Coverage and dependency closure

The argument used only the separation condition to exclude graph loops. Parallel edges were treated directly; disconnected components and singleton classes are allowed throughout. There is no restriction on class count, vertex degrees, or identifications between different frequencies. Bits of locally absent classes remain in the global product space and impose no restriction; the proof never resamples or separates local bits. All row maxima use the sixteen original rows, and the character calculation averages over all sixteen rows including zero. The only row comparison is x versus y with z=x+y, so both frequency and constant terms retain their prescribed affine values.

Every specialized identity, graph estimate, and probability bound needed by the proof appears above. There is no catalog classification, symmetry reduction, unproved reformulation of S-0001, or imported theorem. The proof reconstructs the assigned support-loss statement only. No comparison with an unseen proof, promotion decision, or claim of cross-family review is made.
