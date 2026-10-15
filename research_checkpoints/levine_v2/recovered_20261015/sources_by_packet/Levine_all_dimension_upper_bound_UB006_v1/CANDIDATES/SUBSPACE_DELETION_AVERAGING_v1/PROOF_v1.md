# Arbitrary-law subspace deletion averaging

Version: v1. Frozen auxiliary production. No campaign credit, promotion, independent verification, or game-theoretic consequence is asserted.

## Theorem

Let d and r be integers with d >= r >= 2. Write V = F_2^d, V* = V \ {0}, and use the standard bilinear pairing t · a = sum_i t_i a_i in F_2. For t in V*, set t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be any probability space. Let A(omega) be a subset of V* such that every membership indicator 1_{a in A} is measurable. For a linear subspace U of dimension r, let E_U be the event that there is a subset B of A intersect U with odd cardinality and sum_{b in B} b = 0 in V. Let p be a real number in [0,1], and suppose P(E_U) >= p for every such U. Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

Then

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

No restriction on the law of A beyond the stated measurability is imposed.

## 1. Finite geometry and the incidence constant

Let G be the collection of all r-dimensional linear subspaces of V and let N = |G|. It is finite because V is finite. It is nonempty because the span of the first r coordinate vectors has dimension r. A vector space with a basis of s elements over F_2 has exactly 2^s elements: each vector has a unique expression as a sum of a subset of its basis. Thus |V*| = 2^d - 1 and |U \ {0}| = 2^r - 1 for every U in G.

For a in V*, let k_a be the number of U in G containing a. We establish that this number is independent of a. Given a,b in V*, extend the one-element independent lists (a) and (b) to bases (a,v_2,...,v_d) and (b,w_2,...,w_d) of V. For completeness, the extension can be performed by repeatedly adjoining a vector outside the current span whenever that span is not V. Such an adjunction preserves independence: any dependence with coefficient 1 on the newly adjoined vector would put it in the previous span. The resulting independent list cannot have more than d elements, since its distinct binary sums would otherwise give more than 2^d elements of V. The process therefore terminates in a spanning independent list, which has exactly d elements by the unique binary-sum count.

Define L by sending a to b and v_i to w_i and extending by linearity. Unique basis coordinates show that L is well-defined, linear, and invertible; its inverse sends the second basis to the first. For each U in G, the image L(U) is a linear subspace whose basis is the image of any basis of U, hence has dimension r. The map U -> L(U) is a bijection on G, with inverse induced by L^{-1}, and it takes subspaces containing a exactly to subspaces containing b. Consequently k_a = k_b. Denote this common nonnegative integer by k.

Count the finite set of pairs (a,U) with a in V*, U in G, and a in U. Counting first by a and then by U gives

    (2^d - 1) k = N (2^r - 1).

Since N > 0 and 2^r - 1 > 0, we have k > 0. This establishes the entire incidence relation needed below without any formula for N or any outside geometric premise.

## 2. A pointwise deletion implication

Fix an arbitrary deterministic subset S of V*. The finite nonempty set V* contains a minimizer t of |S intersect t-perp|. Put D = S intersect t-perp, so |D| = tau(S).

Every a in S \ D satisfies t · a = 1, because the only elements of F_2 are 0 and 1. If B is an odd-cardinality subset of S \ D, distributivity of the coordinate pairing gives

    t · (sum_{b in B} b) = sum_{b in B} (t · b) = |B| mod 2 = 1.

Therefore such a B cannot sum to 0. In particular, whenever S intersect U contains an odd-cardinality zero-sum subset B, that subset must meet D. Hence D intersect U is nonempty. This implication holds simultaneously for every U in G for this fixed S and this one minimizing D; it makes no assumption about witnesses being the same in different subspaces.

Let q_U(S) equal 1 when S intersect U contains an odd-cardinality zero-sum subset and equal 0 otherwise. The implication yields, for each U,

    q_U(S) <= |D intersect U|.

Summing over U and counting membership of each point of D gives

    sum_{U in G} q_U(S)
      <= sum_{U in G} |D intersect U|
       = sum_{a in D} |{U in G : a in U}|
       = k |D|
       = k tau(S).

This is a deterministic inequality for every S subset of V*. The minimizing t and D need not be chosen as random variables: the conclusion contains neither, and holds for each S separately.

## 3. Arbitrary probability spaces

For each t in V*, the function |A intersect t-perp| is a finite sum of the measurable membership indicators. Its minimum over the finite nonempty set V* is measurable, so tau(A) is measurable and bounded between 0 and 2^d - 1.

For each U in G, there are only finitely many subsets B of U \ {0}. Restrict to those B having odd cardinality and zero sum. For each such B the event B subset of A is a finite intersection of measurable membership events. The event E_U is the union of these finitely many events, and is therefore measurable; if there are no such B the union is the empty event. Thus q_U(A) = 1_{E_U} is measurable.

Apply the pointwise inequality from Section 2 to S = A(omega). Taking expectations and using linearity for a finite sum of bounded random variables gives

    k E[tau(A)] >= sum_{U in G} E[q_U(A)]
                       = sum_{U in G} P(E_U)
                      >= N p.

Divide by k > 0 and substitute N/k = (2^d - 1)/(2^r - 1) from Section 1 to obtain the claimed inequality.

All arguments apply without independence, without a uniform distribution on subsets, without a finite underlying probability space, and without graph structure or coefficient-sign assumptions. The cases p = 0, p = 1, and r = d are included without modification. This proves exactly the stated auxiliary theorem and makes no assertion about the Levine game value.
