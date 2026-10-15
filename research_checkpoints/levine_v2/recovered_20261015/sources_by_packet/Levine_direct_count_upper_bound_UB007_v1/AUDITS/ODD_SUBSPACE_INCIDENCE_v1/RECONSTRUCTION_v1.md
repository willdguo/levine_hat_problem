# Independent reconstruction: odd-subspace incidence, v1

## Scope and result

This is a proof-blind reconstruction of every conclusion in the supplied theorem-only contract, for all integers d >= 3 and all subsets A of F_2^d minus {0}, including the arbitrary-law conclusion. All conclusions follow from the elementary arguments below. There is no unresolved gap or additional domain restriction. This document does not evaluate any unseen candidate proof, assign promotion status, or make any graph or game-value claim.

The only existing campaign inputs read were STATEMENT.md, the designated CONTRACT_v1.md, and its BRIEF_v1.md. No author proof, external source, other campaign material, mathematical computation, or delegated mathematical work was used. The contract is the statement to prove, not a premise. The statement baseline's unverified game bounds are not dependencies.

## 1. Definitions and elementary counting facts

Fix d >= 3, V = F_2^d, and A contained in V minus {0}. An odd relation is an odd-cardinality subset of distinct vectors with zero sum. Let N(A) count the three-dimensional linear subspaces U of V for which A intersect U contains an odd relation. A binary line is the set of three nonzero vectors of a two-dimensional linear subspace.

For a hyperplane H, put D = A intersect H and j = |D|; let L(D) count binary lines contained in D. Set

s = 2^(d-3), r = 2^(d-2)-1, k = 2^(d-1)-1,
T = (2^d-1)(2^d-2)(2^d-4)/168.

All vector-space facts used here can be obtained by selecting a maximal independent list: such a list spans; a list of n independent vectors has precisely 2^n distinct binary linear combinations; and an independent list can be extended to a basis by adding vectors outside its span. Thus an n-dimensional binary space has 2^n elements. Quotienting by an m-dimensional subspace reduces dimension by m, as seen by extending its basis. Subspaces containing a fixed subspace correspond bijectively to subspaces of the quotient, by image and inverse image. We use these elementary facts explicitly below.

An ordered independent triple in V can be selected in (2^d-1)(2^d-2)(2^d-4) ways: exclude respectively the span of zero, one, and two previously selected independent vectors. Each triple spans exactly one three-dimensional subspace. Each such subspace has (8-1)(8-2)(8-4) = 168 ordered bases. Dividing proves that the number of three-dimensional subspaces is exactly T. Consequently 0 <= N(A) <= T.

Every hyperplane has 2^(d-1) elements, so 0 <= j <= k.

## 2. Odd relations in dimension three

In any subset of a three-dimensional binary space that omits zero, an odd relation exists if and only if a binary line is contained in the subset.

One direction is immediate: the nonzero vectors of a two-dimensional space are a, b, a+b, whose sum is zero. For the converse, choose an odd relation R of smallest cardinality. It has no nonempty proper zero-sum subset S: if |S| is odd, S is a smaller odd relation; if |S| is even, R minus S is a smaller nonempty odd relation. Therefore every proper subset of R is linearly independent. Indeed, any dependence over F_2 is a nonempty zero-sum subset. Deleting one vector from R leaves an independent set of size |R|-1 in a space of dimension three. Hence |R| <= 4. Its size is odd and cannot be one because zero is excluded, so |R| = 3. Three distinct nonzero vectors summing to zero are exactly a binary line.

## 3. Hyperplane incidence bound

Fix any hyperplane H. No minimizing property is imposed. Choose a nonzero linear functional f with H = ker(f): choose a basis of H, extend it by one vector, assign f the value zero on the former basis and one on the added vector, and extend linearly.

Every three-dimensional U not contained in H meets H in a two-dimensional subspace W. To see this, f restricted to U is nonzero; choose u in U with f(u)=1 and express U as its kernel plus the one-dimensional span of u. Thus its kernel has dimension two.

If A intersect U contains an odd relation, that relation must contain a vector of H. Otherwise each of its odd number of terms has f-value one, so its sum has f-value one and cannot be zero. Therefore every such U counted by N(A) and not contained in H satisfies D intersect W nonempty.

For each fixed two-dimensional W contained in H, exactly s three-dimensional U satisfy U intersect H = W. In V/W these U correspond to one-dimensional subspaces outside H/W. Over F_2 each one-dimensional subspace has a unique nonzero vector. There are 2^(d-2)-2^(d-3) = s vectors outside H/W. This proves the count, including d=3.

Count the two-dimensional subspaces W of H meeting D. Put m_W = |D intersect W|, which is one of 0, 1, 2, 3. Directly for these four possibilities,

1_{m_W > 0} = m_W - binom(m_W,2) + 1_{m_W=3}.

Each nonzero a in D belongs to exactly r two-dimensional subspaces of H. Such subspaces correspond to the one-dimensional subspaces of H/span(a), of which there are 2^(d-2)-1 = r. Each unordered pair of distinct members of D spans a unique two-dimensional subspace of H, since distinct nonzero vectors over F_2 are independent. Finally m_W=3 holds exactly when the binary line W minus {0} is contained in D. Summing the displayed identity gives

#{W <= H: dim W=2, D intersect W nonempty}
= rj - binom(j,2) + L(D).

It follows that the number of relevant U not contained in H is at most

s r j - s binom(j,2) + s L(D).

For U contained in H, Section 2 shows that every U counted by N(A) contains a binary line of D. A fixed binary line spans a two-dimensional W contained in H. Three-dimensional U contained in H and containing W correspond to one-dimensional subspaces of H/W, and their number is 2^(d-3)-1 = s-1. This remains zero when d=3. Counting incidences with such lines, which can only overcount these U, bounds their number by (s-1)L(D).

Adding the two disjoint cases proves, for every H,

N(A) <= s r j - s binom(j,2) + (2s-1)L(D).                 (1)

## 4. Line bound and its integer improvement

Each binary line in D uses three unordered pairs from D. A pair of distinct nonzero vectors determines its line uniquely, so these sets of pairs are disjoint for distinct lines. Thus

3 L(D) <= binom(j,2),
L(D) <= floor(j(j-1)/6).                                (2)

If equality 3 L(D) = binom(j,2) holds, every pair of distinct vectors x,y in D has x+y in D. It follows that D union {0} is closed under addition: pairs involving zero are immediate, equal pairs sum to zero, and distinct nonzero pairs were just covered. Scalar closure over F_2 is automatic. Hence D union {0} is a linear subspace. Its size j+1 must be a power of two, by the elementary basis count in Section 1.

Define lambda(0)=0. For j>=1 define

lambda(j) = floor(j(j-1)/6) - epsilon(j),

where epsilon(j)=1 precisely when 6 divides j(j-1) and j+1 is not a power of two, and otherwise epsilon(j)=0. When epsilon(j)=1, equality in (2)'s unrounded bound would imply that j+1 is a power of two, a contradiction. Since L(D) is an integer and j(j-1)/6 is then an integer, its bound improves by at least one. In all other cases (2) suffices. For j=0 the line count is zero. Therefore in every case

L(D) <= lambda(j) <= floor(j(j-1)/6).                    (3)

The stipulated boundary values follow directly: j=0,1,2 give zero; j=3 gives floor(6/6)=1 with epsilon=0 because 4 is a power of two; j=4 gives 12/6-1=1; and j=9 gives 72/6-1=11 because 10 is not a power of two. These evaluations of lambda do not assert that every listed j occurs in every dimension.

Since s>=1, the coefficient 2s-1 in (1) is positive. Substitute (3) into (1), and combine with N(A)<=T, to obtain

N(A) <= B_d(j)
= min{T, s r j - s binom(j,2) + (2s-1)lambda(j)}.

Alternatively use L(D)<=binom(j,2)/3 in (1). The coefficient of binom(j,2) becomes -s+(2s-1)/3 = -(s+1)/3, proving

N(A) <= s r j - ((s+1)/3)binom(j,2) <= s r j.           (4)

The last inequality uses binom(j,2)>=0. This establishes all deterministic bounds for arbitrary hyperplanes.

## 5. The minimum tau and absence of odd relations

Define tau(A) as the minimum of |A intersect ker(f)| over nonzero linear functionals f:V->F_2. Every such kernel is a hyperplane, and every hyperplane is such a kernel by the basis construction in Section 3. In standard coordinates, every functional has the form f(x)=sum_i t_i x_i, with t_i=f(e_i); it is nonzero exactly when the coordinate vector t is nonzero. This proves both alternative descriptions of the minimum.

There are finitely many such functionals and at least one, so the minimum is attained. Every intersection size lies between zero and k. Taking a minimizing hyperplane in the already proved bounds gives

0 <= tau(A) <= k,
N(A) <= B_d(tau(A)),
N(A) <= s r tau(A).

If tau(A)=0, there is a nonzero f with f(a)=1 for all a in A. Applying f to the sum of an odd number of distinct members of A gives one, so A has no odd relation.

Conversely, suppose A has no odd relation. For A empty, every hyperplane intersection is empty, so tau(A)=0. For A nonempty, define a map h on span(A) as follows: represent v as the sum of a subset S of A, and set h(v)=|S| modulo two. This is well-defined. If S and S' represent the same vector, their symmetric difference is a zero-sum subset of A; it has even size because odd relations were excluded. Thus |S| and |S'| have the same parity. The symmetric difference of representations represents their vector sum, which also shows that h is additive, hence linear over F_2. For every a in A, h(a)=1. Extend a basis of span(A) to a basis of V and extend h linearly, assigning arbitrary values, for example zero, on the additional basis vectors. The resulting f is nonzero because A is nonempty and f(a)=1. Its kernel misses A, so tau(A)=0. This proves the claimed equivalence in all cases.

## 6. Arbitrary probability laws

Let A have any probability law on the finite set of subsets of V minus {0}, and let p in [0,1]. Assume that for every three-dimensional U the probability that A intersect U has an odd relation, under this same law, is at least p. For each U let I_U(A) be the indicator of that event. Pointwise N(A)=sum_U I_U(A). Finite additivity of expectation and the exact subspace count give

E[N(A)] = sum_U P(I_U(A)=1) >= p T.

The pointwise deterministic bound in Section 5 gives E[N(A)] <= s r E[tau(A)]. Since d>=3 implies s>=1 and r>=1, division is legitimate, and

E[tau(A)] >= p T/(s r).

Use 2^d-2=2(2^(d-1)-1) and 2^d-4=4r to simplify:

T = (2^d-1)(2^(d-1)-1)r/21,
E[tau(A)] >= p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)).

For d=3 the coefficient is 7*3/21=1; for d=4 it is 15*7/42=5/2. No independence, symmetry, graph realization, or support assumption was used. All random variables are bounded functions on a finite sample set, so there is no integrability or measurability qualification.

## 7. Dependencies, exposure, and limits

The proof is self-contained apart from elementary definitions of finite-dimensional binary vector spaces, integers, subsets, and finite probability laws; the needed counting and structural facts are proved above. No numerical experiment or mathematical software execution was performed. Administrative shell/Python usage only read the three admissible inputs, calculated cryptographic hashes, and created these two versioned deliverables exclusively.

Exact input SHA-256 hashes:

- STATEMENT.md: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md: 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0

The companion input manifest records non-file exposure and the hash of this reconstruction. The exact hash of the manifest itself is supplied separately in the completion report, avoiding a self-referential hash requirement. This work proves the specified incidence contract only; it does not settle the frozen Levine-game conjecture.
