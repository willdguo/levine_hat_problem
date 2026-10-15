# Direct odd-subspace incidence theorem v1

Date: 2026-10-08 UTC. New generic candidate packet; no promoted premises, inherited gates, independent-audit claim, or promotion. Frozen on delivery; corrections require new versions.

## Complete theorem

Let d >= 3 be an integer and V = F_2^d. For A contained in V minus {0}, let N(A) be the number of three-dimensional linear subspaces U of V for which A intersect U contains a subset of distinct vectors having odd cardinality and sum zero. A binary line means the three nonzero vectors of a two-dimensional linear subspace. For every hyperplane H of V, put D = A intersect H, j = |D|, and let L(D) be the number of binary lines contained in D. Define

s = 2^(d-3), r = 2^(d-2)-1, k = 2^(d-1)-1,
T = (2^d-1)(2^d-2)(2^d-4)/168.

Then, for every such A and every such H, without a minimizing assumption,

N(A) <= srj - s binom(j,2) + (2s-1)L(D).                 (1)

Here 0 <= j <= k. For any nonnegative integer j define lambda(0)=0, and for j >= 1 define

lambda(j) = floor(j(j-1)/6) - epsilon(j),

epsilon(j) = 1 if 6 divides j(j-1) and j+1 is not a power of two,
and epsilon(j) = 0 otherwise.

For every D as above,

L(D) <= lambda(j) <= floor(j(j-1)/6).                     (2)

In particular lambda(0)=lambda(1)=lambda(2)=0, lambda(3)=1, lambda(4)=1, and lambda(9)=11. Values exceeding the available domain j <= k are merely values of the universal line bound, not extra possible sizes in H. Consequently, with

B_d(j) = min{T, srj - s binom(j,2) + (2s-1)lambda(j)},

one has

N(A) <= B_d(j),
N(A) <= srj - ((s+1)/3) binom(j,2) <= srj.               (3)

Define

tau(A) = min_{f: V -> F_2 linear, f != 0} |A intersect ker(f)|.

This is also the minimum over all hyperplanes H, and also the minimum over nonzero t in F_2^d of |A intersect {x: sum_i t_i x_i = 0}|. In addition, tau(A)=0 if and only if A has no odd-cardinality zero-sum subset of distinct vectors.

Now let A be a random subset with any probability law on the finite set of subsets of V minus {0}, and let p in [0,1]. If, for every three-dimensional U <= V, the odd-relation event defining N has probability at least p under this same law, then

E[tau(A)] >= pT/(sr)
          = p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)).             (4)

There is no assumption of independence, symmetry, graph realizability, or a special support of the law. In dimension three (4) is E[tau] >= p; in dimension four it is E[tau] >= 5p/2. The coefficient in (4) is retained exactly in every dimension.

## 1. Elementary finite-space facts and the local odd event

A space with a basis of n vectors over F_2 has 2^n vectors, since the binary coefficients of a basis expansion are unique. A one-dimensional subspace over F_2 has exactly one nonzero vector. For a subspace W of a space X, the subspaces of X containing W are in bijection with subspaces of X/W: taking an image and taking the inverse image are inverse operations, and an extension of W by one independent vector corresponds to a one-dimensional quotient subspace. These facts follow directly from basis expansion and will justify each incidence count below.

In a three-dimensional U there are seven nonzero vectors. Their sum is zero: relative to a basis, each coordinate occurs as 1 in precisely four of them. A subset of these nonzero vectors of odd size has size 1, 3, 5, or 7. Size 1 cannot have sum zero. Size 3 has sum zero exactly when its points are {a,b,a+b}; distinct nonzero a,b are independent over F_2, so this is a binary line. Size 5 cannot have sum zero: the complementary pair would have sum zero, contrary to its points being distinct. Size 7 contains a binary line by taking any two distinct nonzero vectors and their sum. Conversely a binary line is itself an odd zero-sum subset. Thus

U is counted by N(A) if and only if A intersect U contains a complete binary line.  (5)

This statement concerns each deterministic restriction and does not change any probability law.

## 2. Incidences with an arbitrary hyperplane

Fix A and any hyperplane H, without requiring it to minimize anything. A basis of H can be extended by a vector outside H to a basis of V. Define f to vanish on the former basis and to equal 1 on that extra vector, and extend linearly. Then f is nonzero and H=ker(f).

For a nonzero a in H, two-dimensional subspaces W of H containing a correspond to one-dimensional subspaces of H/span(a). The quotient has dimension d-2, so their number is 2^(d-2)-1=r. Two distinct points a,b of H minus {0} belong to exactly one binary line, namely the nonzero part of span(a,b). Let n_m be the number of binary lines in H having exactly m selected points in D, for m=0,1,2,3. Counting point-line incidences and selected pairs gives, respectively,

rj = n_1 + 2n_2 + 3n_3,
binom(j,2) = n_2 + 3n_3,
L(D) = n_3.

Therefore the number M of binary lines of H that meet D is

M = n_1+n_2+n_3 = rj - binom(j,2) + L(D).                (6)

These identities also hold when D is empty.

For a three-space U not contained in H, the restriction f|_U is nonzero. Choose u in U with f(u)=1; every element of U can be written uniquely as w+cu with w in ker(f|_U) and c in F_2. Hence W=U intersect H has dimension two. If U is counted by N(A), apply f to any odd zero-sum subset S witnessing the event. The number of points of S outside H is even. Thus S contains an odd and in particular positive number of points in H. Accordingly W meets D.

For any fixed two-dimensional W <= H, the three-spaces U with U intersect H=W correspond to the one-dimensional subspaces of V/W not contained in H/W. Because the field is binary, these are precisely the nonzero quotient vectors outside H/W. There are

2^(d-2) - 2^(d-3) = 2^(d-3) = s

such vectors. Each resulting extension has intersection exactly W with H because its quotient line is outside H/W. The number of counted U outside H is therefore at most sM.

For a three-space U contained in H, f|_U is the zero functional and is not used as a nonzero local functional. By (5), any counted such U contains a binary line wholly in D. For each two-dimensional W whose line is wholly in D, the three-spaces of H containing W correspond to one-dimensional subspaces of H/W. Their number is 2^(d-3)-1=s-1. Counting pairs (complete line, containing three-space), with overlaps allowed, bounds the number of counted U contained in H by (s-1)L(D). When d=3 this count is zero, exactly as required because H then has dimension two.

Adding the two disjoint classes and using (6) gives

N(A) <= sM+(s-1)L(D)
     = srj - s binom(j,2) + (2s-1)L(D),

proving (1) for the entire stated domain. Equivalently, substitution of binom(j,2)=n_2+3n_3 gives

N(A) <= srj - s n_2 - (s+1)n_3.                         (7)

The two displayed forms are algebraically identical; neither is an extra assumed inequality.

## 3. Pair bound and the exact closure correction

Each complete binary line in D uses exactly three unordered pairs of distinct points in D. No pair belongs to two different lines, by uniqueness of span(a,b). Thus 3L(D) <= binom(j,2), which gives the floor bound in (2).

Suppose j >= 1, j(j-1) is divisible by 6, and equality holds in the unrounded bound L(D)=j(j-1)/6. All pairs in D are then used by complete lines. Hence, for any distinct x,y in D, the vector x+y lies in D. The set E=D union {0} is closed under addition: this assertion treats distinct nonzero summands; equal summands add to zero; and addition with zero preserves the other summand. It contains zero and is closed under both scalar multiplications over F_2, so E is a linear subspace. To see directly that its size must be a power of two, choose a maximal independent list in E. Such a list exists by finiteness. Every point of E is in its span, since otherwise it could be appended while retaining independence. Its binary sums are distinct and exhaust E, giving |E|=2^h for the size h of that list. Consequently j+1 must be a power of two.

If it is not, equality is impossible, and integrality of L gives L <= j(j-1)/6-1. This proves precisely the correction defining lambda. The empty case is separate: L=0, and lambda(0)=0, with no subtraction. For j=1,2 there are no triples and the bound is 0. For j=3 the uncorrected value is 1 and j+1=4 is a power of two. For j=4, the uncorrected value is 2, but 5 is not a power of two, giving 1. For j=9, the uncorrected value is 12, but 10 is not a power of two, giving 11. The corrected expression is nonnegative: a subtracted case cannot have j=1,2,3, while j>=4 has floor(j(j-1)/6)>=2. This verifies the small-j boundary and the definition's full integer domain without asserting attainability for every size.

Since s>=1, the coefficient 2s-1 is positive. Inserting (2) into (1) therefore preserves the inequality. Alternatively inserting L <= binom(j,2)/3 into (1) gives

N(A) <= srj + [-s+(2s-1)/3]binom(j,2)
     = srj - ((s+1)/3)binom(j,2) <= srj.                 (8)

The total-space cap T used in B_d will now be counted directly.

## 4. Total counts, nonzero functionals, and the zero-deletion boundary

Count ordered independent triples of V: the first vector has 2^d-1 choices; the second avoids its two-element span and has 2^d-2 choices; the third avoids their four-element span and has 2^d-4 choices. Each triple spans a unique three-space. In a fixed three-space the same procedure gives (8-1)(8-2)(8-4)=168 ordered bases. Therefore the total number of three-spaces is exactly T as defined in the theorem. Since N counts some of them, N<=T, finishing the proof of all assertions in (3).

For a nonzero linear f, choose u with f(u)=1. The unique decomposition x=(x+f(x)u)+f(x)u shows that its kernel has codimension one. Conversely every hyperplane is the kernel of a nonzero functional constructed from an extended basis, as in Section 2. In standard coordinates, put t_i=f(e_i) for the standard basis e_i. Linearity gives f(x)=sum_i t_i x_i. Nonzero f has nonzero t, and conversely nonzero t gives a functional nonzero on some e_i. Thus all three definitions of tau agree. The possible choices are finite and nonempty, so the minimum is attained without any selection issue. Each kernel contains exactly k nonzero vectors, and hence 0<=tau<=k. Applying (8) to a minimizing hyperplane gives

N(A) <= sr tau(A).                                     (9)

For clarity, the global zero-deletion equivalence also has an internal proof. If tau=0, a nonzero f equals 1 on every point of A. Applying it to any zero-sum subset forces the cardinality of that subset to be even. Conversely suppose A has no odd zero-sum subset. Every vector in span(A) can be represented by a sum of distinct points of A, since repeated summands cancel. Assign to that vector the parity of the number of summands. Two such representations differ by their symmetric difference, a zero-sum subset of A. The assumption forces that difference to have even cardinality, so the assigned parity is well defined. Symmetric difference of representations shows that it is additive, hence F_2-linear, and it takes value 1 on A. Extend a basis of span(A) to a basis of V and assign any values, say zero, to the additional basis vectors. This extends the functional to V. When A is nonempty it remains nonzero. When A is empty choose instead any nonzero coordinate functional on V. In both cases A misses the resulting kernel, so tau=0. The argument includes empty A and does not assume that globally odd relations must be confined to a three-space.

## 5. Arbitrary-law consequence without changing the law

All quantities are bounded functions on the finite set of possible A, so their expectations and finite sums are defined for every probability law. Write pi(B)=P(A=B). Then for any quantity g(A), E[g(A)]=sum_B pi(B)g(B). Distributing this finite sum proves linearity of expectation; termwise comparison proves monotonicity. Thus no independence or limiting theorem is needed.

Let I_U(A) be the indicator of the odd-relation event for a fixed three-space U. Pointwise N(A)=sum_U I_U(A). Every I_U is evaluated on the same original random A, with no conditional law, resampling, choice of orientation, or local replacement. The hypothesis and finite linearity give E[N]>=pT. Taking expectations in (9) gives E[N]<=sr E[tau]. Since d>=3, both s>=1 and r>=1, so division is legitimate and yields E[tau]>=pT/(sr).

Finally 2^d-2=2(2^(d-1)-1) and 2^d-4=4(2^(d-2)-1)=4r. Consequently

T = (2^d-1)(2^(d-1)-1)r/21,
T/(sr) = (2^d-1)(2^(d-1)-1)/(21*2^(d-3)),

which proves (4), including p=0 and p=1. No graph or game theorem has been used.

## 6. Dimension-three and dimension-four boundary checks

For d=3, s=r=T=1 and k=3. For a fixed H, j=0,1,2,3. The respective complete-line counts are L=0,0,0,1, since H itself has exactly three nonzero points. Formula (1) has respective right-hand sides 0,1,1,1. There are no three-spaces contained in H and exactly one three-space in V, in agreement with all incidence counts. The arbitrary-law coefficient is 7*3/21=1; hence E[tau]>=p. This case needs neither a weakening nor a d>=4 proviso.

For d=4, s=2, r=3, k=7 and T=15, obtained also from 15*14*12/168=15. Formula (1) becomes N<=6j-2 binom(j,2)+3L. For j=0,1,2,3,4, the universal line bounds give right-hand sides 0,6,10,15,15 respectively, all before imposing the total-space cap. In particular the closure correction at j=4 is accounted for. The exact expectation coefficient is T/(sr)=15/6=5/2, equivalently 15*7/42=5/2.

For comparison only, the difference between the exact coefficient in (4) and (2^d-1)/6 equals

(2^d-1)(s-2)/(42s),

because 2^(d-1)=4s. Thus these coefficients coincide at d=4 and the exact coefficient is larger for every d>4. At d=3 the difference is negative, and the proved coefficient is still exactly 1. No weaker constant is substituted into the theorem.

## 7. Source grouping, exposure, and scope

Two exact direct-count presentations were exposed and are recorded as equivalent-source bookkeeping:

- ROUTES/MULTISCALE_RANGE_AMPLIFICATION/SEARCH_DELIVERABLE_W9_v1.md, Section 3, SHA-256 59d2dfaf3fec525df7f362a16ced2ae1de91f460a67e9cb78959f49b148ec944: the form (1), stated there for a minimizing hyperplane in dimension at least four.
- AUDITS/REFINED_DELETION_INCIDENCE_v1/RECONSTRUCTION_v1.md, Section 2, SHA-256 175ffabdad91580af860edd251318406965b77439fb7c4050603dc86c9c87695: the form (7), stated there for an arbitrary hyperplane in dimension at least four.

Their equivalence is the internally proved selected-pair identity in Section 2. The exact grouping record read was CANDIDATES/ODD_SUBSPACE_INCIDENCE_GROUP_v1/GROUP_MANIFEST_v1.md, SHA-256 2ecd748c19053ba032e8e365065aad457a85006d4a22e8435db209007e701fbd. This records shared mechanism and prior exposure, not independent novelty, mathematical authority, or inherited verification. W9 also exposed the closure correction; the reconstruction exposed the arbitrary-law interface. The present proof is not proof-blind. All ingredients used here are proved internally, including the stronger d>=3 domain and the unreduced coefficient. No graph contracts, source dependencies named inside exposed files, root notes, or other proof artifacts were opened or admitted as premises.

The companion manifest records every input and output digest and all exposure. This packet is a new candidate with zero production credits or promoted premises. No leakage gate, hostile audit, independent reconstruction, comparison result, or promotion transfers from either source or the grouping. It neither concludes the frozen Levine conjecture nor changes any campaign status outside these four new files. No mathematical execution was used.
