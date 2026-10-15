# Modular sharp high-rank odd-relation theorem: proof v1

2026-10-07 UTC. New candidate production, version 2. Not promoted, independently reconstructed, or an independent search wave. No gate status is inherited from version 1, whose failed conditional-union argument is not used here.

## 1. Theorem and exact imported premises

For every integer d >= 5, let B be a finite vertex set, E a set of exactly 2^d-1 loopless edge objects on B, and ell:E -> F_2^d minus {0} a bijection. Parallel edges, disconnectedness, isolated vertices, and arbitrary orientations are allowed. With independent fair bits epsilon_w on all original vertices, call xy active when epsilon_x+epsilon_y=1. Let O be the event that the active labels contain an odd-cardinality subset summing to zero. Then Pr(O) >= 1/2. The constant is attained by an actual graph in each dimension d >= 5.

Only two externally proved statements are assumed:

- R4C001, the exact adjacent file PREMISES/R4C001_STATEMENT_v1.md, SHA-256 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334. We use its lower bound 3/8 for every loopless full-nonzero-labelled rank-four graph under independent fair original vertex bits.
- CDP001, the exact adjacent file PREMISES/CDP001_STATEMENT_v2.md, SHA-256 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58. In the full rank-five graph of multiplicity at most two with a doubled pair labelled a,b, its event Q is that this pair is active and the (a+b)-labelled edge inactive. It supplies Pr(Q)=1/4 and Pr(O | Q) >= 3/8.

These are admitted as promoted premises by MODULAR_HALF_PRODUCTION_BRIEF_v2.md. Their unchanged historical wording remains intact, including headers and embedded dependency references. Those references do not introduce additional direct premises here: in particular MAC001 and the six historical rank-four contracts are not read or invoked separately. All other ingredients used in this proof are established below. Exposure to the old proof is provenance, not a premise or verification credit.

We first establish the theorem in dimension five. Let V=F_2^5 for Sections 2–6.

## 2. Elementary facts proved from definitions

### 2.1 The functional criterion

For any A subset of V minus {0}, the following are equivalent: A has no odd zero-sum subset; there exists a nonzero linear functional z on V with z(a)=1 for every a in A.

If such z exists, applying it to an odd zero sum gives 0=1, a contradiction. Conversely, suppose no odd zero-sum subset exists. A representation of a vector of span(A) by a sum of members of A is assigned the parity of its number of summands. If two representations give the same vector, cancel the labels occurring an even number of times in their combined list. The remaining distinct labels form a zero-sum subset, whose cardinality must be even. Thus the two parities agree. This defines a well-defined linear functional on span(A), by concatenation of representations. It equals one on A. When A is nonempty it is nonzero and extends to V by extending a basis and assigning arbitrary values on added basis vectors. If A is empty choose any nonzero functional on V. This proves the criterion in every case.

For nonzero z let H_z=ker(z), and let F_z be the event that all edges labelled by H_z minus {0} are inactive. Every H_z has dimension four and exactly fifteen nonzero labels. Applying the criterion to the active labels gives the exact event identity

O^c = union over nonzero z of F_z.                              (2.1)

The same proof of the criterion works in every positive ambient dimension.

### 2.2 Incidence rank, counting, and conditioning

For an edge set K on B, its incidence row for edge xy is the vector with ones at x,y and zeros elsewhere, over F_2. Write r(K) for the rank of these rows. In each connected component the equations epsilon_x+epsilon_y=0 on all its edges force a common bit, and any common bit satisfies them. Thus if nontrivial component sizes are n_i, the homogeneous system has one free bit per such component and per isolate, and rank-nullity gives

r(K)=sum_i(n_i-1).                                             (2.2)

A consistent system prescribing edge activity values is a translate of this homogeneous solution space. Under the original independent fair vertex bits, its probability is therefore 2^{-r(K)}; an inconsistent system has probability zero. This is a vertex-bit calculation, not an independent-edge model.

Conditional on K being inactive, its component bits are independent fair bits: each choice of those common bits is one distinct original assignment and has the same probability. Consequently, if u,v are in the same K component, K-inactivity precludes uv activity. If they are in different components, imposing uv activity is consistent and adds one to the rank. Hence

Pr(K inactive and uv active)=2^{-r(K)-1}                       (2.3)

in the latter case. Here singletons count as components.

If K has at most M edges per unordered endpoint pair, its edge count is at most

M sum_i binom(n_i,2) <= M binom(r(K)+1,2).                     (2.4)

The first bound counts pairs within each component. Put r_i=n_i-1; the difference between binom(sum_i r_i+1,2) and sum_i binom(r_i+1,2) is sum_{i<j}r_i r_j. This proves the second bound and shows that equality with positive total rank requires exactly one nontrivial component.

## 3. The simple-graph case

Assume all distinguished endpoint pairs are different. A kernel graph has fifteen edges, so (2.4) forces its rank to be at least five. Rank exactly five forces equality in (2.4): there is one nontrivial component on six vertices containing every possible pair, namely K_6.

At most one kernel graph has rank five. Indeed, distinct nonzero functionals on V are independent, so their kernels intersect in a three-dimensional subspace. Their full nonzero label sets have exactly seven common labels. If both kernel graphs were complete graphs on six-vertex supports S,T, simplicity would imply that their common edge objects were precisely the pairs from S intersect T. The number of common edges would be binom(|S intersect T|,2). For |S intersect T| from zero through six the possible values are 0,1,3,6,10,15, never seven. This is impossible.

There are 31 nonzero functionals. From (2.1), (2.2), and the union bound, if a rank-five kernel exists,

Pr(O^c) <= 2^{-5}+30*2^{-6}=1/2.

If none exists the bound is 31*2^{-6}<1/2. The theorem follows in the simple case.

## 4. Bundles and a checked contraction

A bundle is the full set of distinguished edge objects with one fixed unordered endpoint pair; identify it also with its label set. If any bundle contains an odd zero-sum subset, the event that its endpoints have different bits implies O. Its endpoints are distinct, so that event has probability 1/2 and proves the theorem.

Henceforth assume every bundle has no odd zero-sum subset. Fix a bundle P on u,v of size at least two. By the functional criterion there is a nonzero h with h(p)=1 for all p in P. Set H=ker(h). No label of P is in H.

Let I be the event epsilon_u=epsilon_v, of probability 1/2. Conditional on I, identify u,v as one vertex and retain exactly the edges labelled by H minus {0}. This is loopless: the only edges that could become loops under this identification are precisely the edges on the pair u,v, and none of their labels is retained. Other edges, including newly parallel edges, are allowed. There are exactly fifteen retained edges with the full nonzero label set of H.

For completeness, if |B|=n, each assignment to the common bit and the other n-2 original vertex bits corresponds to one original assignment of probability 2^{-n}. Dividing by Pr(I)=1/2 gives probability 2^{-(n-1)} for each assignment on the contracted vertex set. Thus its bits have exactly the independent fair law, simultaneously for all retained edge activities. A linear isomorphism H -> F_2^4 preserves zero sums and cardinalities. Every hypothesis of R4C001 is now satisfied, and its odd-relation event is contained in O. Therefore

Pr(O | I) >= 3/8,  and Pr(O intersect I) >= 3/16.             (4.1)

Only this explicitly checked conditional contraction invokes R4C001.

## 5. A bundle with at least three labels

Suppose P has at least three labels, still assuming no bundle contains an odd zero sum. Fix a in P and define U=span{p+a:p in P}. There are two distinct nonzero differences, linearly independent over F_2, so dim(U)>=2. The functional h from Section 4 vanishes on U and equals one on P. Hence P is disjoint from U.

Let A be uv activity, of probability 1/2, and K_U the full subgraph of edges labelled by U minus {0}. If O fails on A, the functional criterion supplies z equal to one on all active labels, hence on P. It vanishes on all p+a, thus on U. Any active label in U would have z-value one and zero simultaneously. Therefore failure on A implies K_U inactive.

Put rho=r(K_U). It is at least two. Rank zero is impossible because U has nonzero labels and their edges are loopless. If rho=1, (2.2) places all its edges on one endpoint pair. Choose independent x,y in U. The three labels x,y,x+y would then lie in that single bundle and form an odd zero sum, contradicting the standing assumption.

If K_U connects u,v, its inactivity is incompatible with A. Otherwise (2.3) and Pr(A)=1/2 give

Pr(K_U inactive | A)=2^{-rho}<=1/4.

Thus in either case Pr(O | A)>=3/4. Together with (4.1),

Pr(O)>= (1/2)(3/8)+(1/2)(3/4)=9/16>=1/2.                    (5.1)

This completes all cases with a bundle of size at least three.

## 6. The doubled-pair case: direct use of CDP001

The only remaining case is maximum multiplicity at most two, with at least one doubled pair u,v. Denote its labels by a,b and put c=a+b. Distinct nonzero vectors over F_2 are independent, so c is nonzero and different from a,b. Its unique labelled edge cannot be on u,v, since that pair already has exactly two edges.

Partition the original vertex-bit space into

I = {uv inactive},
J = {uv active and the c-labelled edge active},
Q = {uv active and the c-labelled edge inactive}.

The incidence rows for uv and the c edge are distinct nonzero vectors, since their unordered pairs differ. Two distinct nonzero vectors over F_2 are independent. By the consistent affine-system count of Section 2.2, their two activity values are jointly uniform: the rank-two linear map onto F_2^2 has equally sized fibers. Therefore Pr(I)=1/2 and Pr(J)=Pr(Q)=1/4. On J, the active labels a,b,c form an odd zero sum, so Pr(O intersect J)=1/4.

The graph has exactly 31 loopless edge objects, a bijection with F_2^5 minus {0}, multiplicity at most two, and the doubled pair required by CDP001. The bits are still the original independent fair vertex bits; Q and O are exactly the events in that premise. Thus CDP001 supplies Pr(O | Q)>=3/8, without any conditional union or forest argument being assumed or reconstructed here. For I, Section 4 applies to the two-label bundle, giving (4.1). Summing disjoint branches yields

Pr(O)>=3/16+1/4+(1/4)(3/8)=17/32>=1/2.                     (6.1)

This use of the admitted conditional theorem replaces the failed proof-bearing branch of version 1. It imports neither that branch's derivation nor any old success status.

The simple case, odd-relation bundle case, larger-bundle case, and this doubled-pair case exhaust all loopless full-labelled rank-five graphs. The dimension-five theorem is proved.

## 7. Full-label restriction and sharpness in every dimension

For d>=5 choose any five-dimensional linear subspace L of F_2^d. Retain exactly the edge objects whose labels belong to L minus {0}. There are exactly 31, with a bijection onto that full nonzero label set. Keep every original vertex and its bit. The resulting graph is loopless; arbitrary parallels, orientations, isolates, and disconnected components remain permitted. Restricting edges imposes no condition on the bits and changes none of their joint distribution. Identify L linearly with F_2^5 and apply the dimension-five result. An odd zero relation among retained active labels is also an odd zero relation among the original active labels, since the inclusion L -> F_2^d preserves addition. Thus Pr(O)>=1/2 for every d>=5, under the actual original probability law.

For sharpness fix d>=5, take two vertices u,v, and place one edge with those endpoints for each of the 2^d-1 nonzero labels. The graph is loopless and has the required bijection. When epsilon_u=epsilon_v the active label set is empty and O fails. When epsilon_u differs from epsilon_v, all labels are active. For any independent x,y in F_2^d, the three distinct nonzero labels x,y,x+y sum to zero. Thus O holds exactly when the two bits differ, which has probability 1/2. This is an actual sharp witness for each required dimension. Orientations and extra isolated vertices do not affect it.

## 8. Scope and status

The result is solely this sharp graph probability theorem relative to the two admitted premises. No equality classification or numerical Levine-game conclusion is asserted. All other branch arguments, rank facts, probability laws, contraction checks, subspace restrictions, and witnesses were proved internally. No mathematical execution was used. The old packet and its failed gates are preserved untouched; this packet requires its own future reviews and is not promoted. Full source exposure and administrative hashes are recorded separately in AUTHOR_INPUT_MANIFEST_v1.md.
