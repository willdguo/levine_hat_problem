# Quantized joint range defect: complete candidate proof v1

Status: candidate only, 2026-10-07. This document claims neither verification nor promotion. The theorem is auxiliary and makes no assertion about a game value or an all-low branch.

## 1. Authorized premises and conventions

The only imported mathematical results are the exact four statement copies in DEPENDENCIES:

- WEIGHTED_RANGE_AMPLIFICATION_PROMOTED_STATEMENT_v1.md (WRA).
- SUBSPACE_DELETION_AVERAGING_PROMOTED_STATEMENT_v1.md (SDA).
- RANK_THREE_SHARP_DELETION_PROMOTED_STATEMENT_v1.md (R3).
- RANK_FOUR_SOURCE_COMBINATION_PROMOTED_STATEMENT_v1.md (R4).

These are used as explicitly authorized premises, including R4 despite the historical candidate-status language preserved in its exact copy. No further dependencies named inside those statements are imported or inspected. The root candidate note is source guidance, not a premise. STATEMENT.md supplies campaign scope, not a mathematical estimate used below.

Fix an integer d >= 4, write V = F_2^d and V* = V minus {0}, and set q = 2^d - 1 and k = 2^(d-1) - 1. All vector sums and dot products are over F_2. A graph here has a finite vertex set B and q distinguishable edge objects E, each joining two distinct vertices. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V*. Give each edge a fixed orientation (u_e,v_e); orientations are arbitrary and are chosen independently of the random bits in the sense that they are deterministic model data.

The probability space is {0,1}^B with its uniform product law. Its coordinate bits epsilon_b, b in B, are independent and fair. Bits are interpreted as ordinary integers when taking differences of bits, and as elements of F_2 when discussing their parity. For a = ell(e), define

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                 x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

Thus c_a belongs to {0,1/2,-1/2}. Define the oriented incidence row of a vertex b to be the real-valued function

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)].

Edge occurrences, including parallel ones, are counted separately. Then F_epsilon = sum_b epsilon_b f_b. This definition specifies the vertex rows if the function is regarded as a row sum. An evaluation row is simply an index x in V; every range below is over all such x, with no restriction on epsilon.

Let H range over all distinct linear hyperplanes of V, that is, codimension-one linear subspaces. For t in V*, write t-perp = {a in V: a dot t = 0}. Each hyperplane is t-perp for a unique nonzero t. To see this, a hyperplane admits a basis extended by one vector to a basis of V; the linear functional zero on its basis and one on the added vector has that hyperplane as kernel. A functional is represented by dot product with the vector of its values on the standard coordinate basis. Over F_2 two nonzero functionals with the same kernel coincide, since both have value one outside that kernel. There are consequently q distinct hyperplanes, each with 2^(d-1) vectors and exactly k nonzero vectors.

Set

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

Empty sums are zero. All sets and sample spaces are finite, so every statistic is measurable and every expectation exists. In particular tau is an integer in [0,k]. Define I(epsilon) to be 1 when tau(epsilon)>0 and 0 otherwise.

For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1).

Here sqrt is the nonnegative real square root, and ceil is the least integer greater than or equal to its argument. The definition is a minimum of a finite nonempty set with positive denominators. The theorem uses m=k, which is at least 7.

## 2. Quantization and the pointwise inequality

For each fixed bit assignment and x,y in V, each character difference chi_a(x)-chi_a(y) belongs to {0,2,-2}. Since c_a is 0 or plus or minus 1/2, each product c_a(chi_a(x)-chi_a(y)) is an integer. Summation proves that F_epsilon(x)-F_epsilon(y) is an integer. The identical argument after restricting the summation proves this for every F_{epsilon,H}. Maxima and minima are attained on finite V, so all the ranges appearing in R are nonnegative integers. Because k is an integer, R itself is an integer. This does not assume that the individual values of F are integers; they need not be.

Apply WRA in dimension d with its coefficient-index set V* and the displayed coefficients. Zero coefficients are permitted by that premise. For every nonzero t,

    sum_{a in V*, a dot t=0} c_a^2
        = |A(epsilon) intersect t-perp|/4.

The coefficient-square minimum is therefore tau/4. The hyperplanes and ranges in WRA are precisely the ones defined above. Its conclusion gives

    R >= 2 sqrt(tau/4) = sqrt(tau).

The integrality just proved yields R >= ceil(sqrt(tau)). In particular R >= 0, including assignments with empty A or identically zero F.

For every m >= 2 and admissible j, the numerator in the definition of alpha_m is positive. Also sqrt(j) <= j for integer j >= 1, so ceil(sqrt(j)) <= j. Each quotient is thus in (0,1], and hence 0 < alpha_m <= 1. This includes m=2, when alpha_2=1.

If tau=0, R >= 0 = alpha_k tau + (1-alpha_k)I. If tau=1, R >= 1 = alpha_k tau + (1-alpha_k)I. If 2 <= tau <= k, the defining minimum gives

    alpha_k <= (ceil(sqrt(tau))-1)/(tau-1),

and multiplication by the strictly positive denominator gives

    ceil(sqrt(tau)) >= 1 + alpha_k(tau-1)
                          = alpha_k tau + (1-alpha_k)I.

Consequently, for every bit assignment,

    R >= ceil(sqrt(tau))
      >= alpha_k tau + (1-alpha_k) 1_{tau>0}.             (1)

Every possible boundary value of tau has been covered.

## 3. Odd relations and the parity-functional equivalence

We prove the required equivalence for any subset D of V*, without a probabilistic hypothesis:

    min_{t in V*} |D intersect t-perp| = 0
      if and only if D contains no odd-cardinality subset with vector sum zero. (2)

If the minimum is zero, choose nonzero t realizing it. Each a in D then has a dot t = 1. If S is an odd-cardinality subset of D, then (sum_{a in S} a) dot t = 1, so its sum cannot be zero.

Conversely suppose that D has no odd-cardinality zero-sum subset. If D is empty, choose any nonzero t (possible since d>=4), and the minimum is zero. This empty-set case is essential because a zero functional by itself would not be an allowed minimizing t.

For nonempty D let W be its linear span. For w in W choose a representation w=sum_{a in D} lambda_a a with lambda_a in F_2 and define L(w)=sum_{a in D} lambda_a in F_2. If two representations give w, their coefficientwise difference gives a zero-sum subset of D. By the assumption this subset has even size, so the two parities agree. Thus L is well-defined. Adding representations shows L(w+w')=L(w)+L(w'), and L(0)=0, so L is linear. Moreover L(a)=1 for every a in D, making L nonzero.

Choose a basis of W and extend it to a basis of V by successively adjoining vectors outside the current span until the span is V. Extend L to a functional on V by prescribing zero on the additional basis vectors. A vector t whose i-th coordinate is the value of the extended functional on the i-th standard coordinate vector satisfies L_extended(v)=v dot t for all v. Since this functional takes value one on every element of nonempty D, t is nonzero. Hence every a in D has a dot t=1 and D intersect t-perp is empty. This proves (2).

In particular tau>0 holds exactly when A contains an odd zero-sum subset. It is also equivalent to A being contained in none of the affine level sets {a in V: a dot t=1}, t nonzero. Both equivalences include empty A with the correct false value for tau>0.

## 4. Restriction preserves the exact graph and probability model

Let r be 3 or 4, and let U be any r-dimensional linear subspace of V. Keep all original vertices B, all original independent fair bits, and exactly the edge objects whose labels lie in U minus {0}. There are precisely 2^r-1 such edges. The resulting graph remains finite and loopless; its possible parallel edges, isolated vertices, and disconnected components are permitted by R3 and R4. Its orientations may be retained unchanged.

Choose any linear isomorphism T: F_2^r -> U and label the retained edge of ambient label a by T^(-1)a. This is a bijection onto F_2^r minus {0}. On the same original sample space, its active-label set is exactly

    A_U' = T^(-1)(A intersect U).

In particular, no new edge bits, independence between edges, conditioning, or change of vertex-bit law has been introduced. Since T is injective and linear, a subset of A_U' has odd size and sum zero if and only if the corresponding subset of A intersect U does. These are equal events on the original product space, not merely distributions with an asserted resemblance.

For completeness the pairing and range conventions also match intrinsic coordinates, even though we will use only the odd-relation conclusions of R3 and R4. Write T as a d-by-r matrix in standard bases. For y in F_2^r and x in V,

    (Ty) dot x = y dot (T^transpose x).

The map x -> T^transpose x onto F_2^r is surjective: any functional on U extends to V by the basis-extension construction already given, and all such extensions are represented by ambient dot products. Thus the intrinsic restricted function with frequencies y takes exactly the same set of values as the ambient restricted function with frequencies Ty, so their ranges agree. A nonzero intrinsic functional on U likewise has an ambient extension, and its kernel in U is the corresponding intrinsic hyperplane. No replacement of the intrinsic nonzero-functional minimum by the ambient nonzero-functional minimum is made: an ambient functional may vanish on U, which is why those minima must not simply be identified.

## 5. Averaged estimates and assembly

For every 3-dimensional U, apply the odd-relation probability conclusion of R3 to the restricted graph just constructed. The exact event equality gives

    P(A intersect U contains an odd zero-sum subset) >= 3/16.

SDA applies to the original random subset A of V*: its membership events are measurable, d>=3, r=3, and p=3/16 belongs to [0,1]. Its hypothesis has just been verified for every 3-dimensional U under the unchanged law. Hence

    E[tau] >= (3/16) (2^d-1)/(2^3-1) = 3q/112.        (3)

Separately choose any 4-dimensional U, which exists since d>=4. Apply R4 to its restricted graph. Its odd-relation conclusion, under exactly the original vertex-bit law, gives probability at least 3/8 that A intersect U contains an odd zero-sum subset. Such a subset is also a subset of A and its zero sum remains zero in V. By (2) its occurrence forces tau>0. Therefore

    P(tau>0) >= 3/8.                                 (4)

This step uses neither independence among different subspaces nor an averaging or union argument. One fixed U suffices, including U=V when d=4.

Taking expectations of (1), then applying (3) and (4), is legitimate because alpha_k and 1-alpha_k are nonnegative constants. We conclude

    E[R] >= alpha_k (3(2^d-1)/112) + (1-alpha_k)(3/8). (5)

No high-rank one-half probability bound is used.

## 6. Exact small alpha values and constants

We check the finite minima analytically, not by execution. For integers s>=2, the condition (s-1)^2 < j <= s^2 is equivalent to ceil(sqrt(j))=s. On this interval the quotient defining alpha is (s-1)/(j-1). The numerator is positive and fixed, and the denominator strictly increases with j, so the quotient strictly decreases along the interval. Therefore within each nonempty interval truncated by 2<=j<=m it suffices to check its largest integer: a square endpoint or the final m. This argument includes a final m that itself is a square and makes no omission at the lower boundary j=2.

For m=7 the only such endpoints are 4 and 7, giving respectively

    (2-1)/(4-1)=1/3,     (3-1)/(7-1)=2/6=1/3.

Thus alpha_7=1/3.

For m=15 the endpoints are 4, 9, and 15, giving

    1/3,     2/8=1/4,     3/14.

The last is smallest: 3/14<1/4 because 12<14, and 3/14<1/3 because 9<14. Thus alpha_15=3/14.

For m=31 the endpoints are 4, 9, 16, 25, and 31, giving

    1/3,     1/4,     3/15=1/5,     4/24=1/6,     5/30=1/6.

Hence alpha_31=1/6. In particular the endpoint 25 is retained; treating only the last endpoint would not justify the general minimum argument.

Substitution into (5) now gives the following exact checks.

- d=4: q=15 and k=7. The bound is (1/3)(45/112)+(2/3)(3/8) = 15/112+1/4 = 43/112.
- d=5: q=31 and k=15. The bound is (3/14)(93/112)+(11/14)(3/8) = 279/1568+33/112 = (279+462)/1568 = 741/1568.
- d=6: q=63 and k=31. The bound is (1/6)(189/112)+(5/6)(3/8) = 189/672+5/16 = 9/32+10/32 = 19/32.

All parameters of the requested universal formula and all three explicit constants have now been proved from the four authorized premises.

## 7. Boundary and scope audit

The proof allows arbitrary deterministic edge orientations and all graph degeneracies permitted in the contract. It does not assume independent edge activations, connectedness, a bounded number of vertices, or nonzero coefficients. The all-equal-bit assignment gives A empty, tau=0, F=0, and R=0, consistently with every pointwise statement. Hyperplane ranges are always over the full V. The use of three-dimensional restrictions is valid already at d=4, and a four-dimensional restriction exists at that boundary. The finite alpha minimum has no zero denominator; its only required domain is integers m>=2.

No mathematical defect in the requested auxiliary formula was found. A notational ambiguity in the source guidance is resolved explicitly by using integer-valued bits 0 and 1; replacing them by signs without adjusting the coefficient normalization would describe a different statistic. The absent campaign-root source-note path was a no-content path-resolution incident, corrected by the parent's explicit exact-path instruction. Neither issue supplies an additional premise.

Prospective applications to rank-four partitions, all-low scores, sharp high-rank half bounds, measurable strategy transfer, or the game target are outside this theorem. None is claimed or proved here, and none is imported into the argument. The candidate remains subject to independent review and promotion.
