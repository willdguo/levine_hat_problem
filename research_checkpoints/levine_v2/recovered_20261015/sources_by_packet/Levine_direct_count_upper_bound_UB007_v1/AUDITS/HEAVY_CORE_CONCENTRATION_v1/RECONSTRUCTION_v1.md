# Independent reconstruction of the heavy-core concentration contract

Version: 1. Date: 2026-10-08 UTC.

## Scope and result

This is a fresh reconstruction from the frozen finite-object contract, not a review or verdict on any accompanying proof. Every assertion in CONTRACT_v1.md follows from the argument below. There is no remaining mathematical gap in this reconstruction. No conclusion about the infinite Levine game, unrestricted multigraph q/20 bounds, audit status, or promotion follows from this document.

The only campaign files read were:

- STATEMENT.md, frozen S0001, SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md, SHA-256 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md, SHA-256 f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46.

The statement supplies context only. Its background bounds are not premises. The contract is the mathematical specification, and its conclusions are proved rather than assumed. All substantive probabilistic and graph estimates used below are proved here. There were no external sources, mathematical execution, or further delegation.

## 1. Setup

Fix an integer d >= 1. Put N = 2^d, q = N - 1, and A = F_2^d minus {0}. For each a in A there is one oriented edge (u_a, v_a), with distinct endpoints in a finite vertex set V. Parallel edges with different labels and isolated vertices are permitted. All edge counts and degrees below count multiplicity. Give the vertices independent fair bits e_v.

For x in the full row set F_2^d, define

L_e(x) = sum over a in A of 1{e_{u_a} = a dot x and e_{v_a} = 1 + a dot x},

delta_e = min over x in F_2^d of L_e(x).

Fix a deterministic H subset V. Let B, C, and M be the numbers of edges with respectively two, one, and zero endpoints in H. Let S subset A be the labels of the C crossing edges. Thus B + C + M = q and |S| = C. For each v outside H let D_v be its original degree, and put

T = sum over v outside H of D_v^2.

For t in F_2^d write w_S(t) = |{a in S: a dot t = 1}|, and set

W(S) = max over t of w_S(t),     D(S) = C - W(S).

Every expectation is with respect to the independent fair vertex bits. In particular E delta is the expectation of the realized minimum.

## 2. A finite bounded-difference minimum estimate

We first prove the needed probability estimate directly. Let Z_1, ..., Z_m be independent fair bits and let f_j(Z), indexed by a finite set J of cardinality n >= 2, be real-valued functions. Suppose changing coordinate i changes f_j by at most c_i, for every j. Put R = sum_i c_i^2 and mu_j = E f_j.

Then

E min_j f_j >= min_j mu_j - sqrt(R log n / 2).

Here is a proof, including R = 0. Fix j and reveal the bits successively. The Doob martingale for f_j has differences Delta_i. Given the first i-1 bits, let b_0 and b_1 be the two conditional expectations obtained by setting Z_i to 0 and 1 and averaging over the remaining bits. Pairing identical remaining-bit configurations shows |b_1 - b_0| <= c_i. Since Z_i is fair, Delta_i takes the two values +(b_1-b_0)/2 and -(b_1-b_0)/2 with equal conditional probabilities. Therefore, for every real lambda,

E[exp(lambda Delta_i) | Z_1, ..., Z_{i-1}]
= cosh(lambda(b_1-b_0)/2)
<= exp(lambda^2 c_i^2 / 8).

The elementary inequality cosh u <= exp(u^2/2) follows, for example, by comparing power-series terms: (2r)! >= 2^r r! for every integer r >= 0. Iterating the displayed conditional estimate gives

E exp(lambda(mu_j - f_j)) <= exp(lambda^2 R / 8).

For lambda > 0, the exponential of a maximum is at most the sum of the exponentials. Jensen's inequality consequently gives

E max_j(mu_j-f_j)
<= (1/lambda) log E exp(lambda max_j(mu_j-f_j))
<= (log n)/lambda + lambda R/8.

Pointwise, min_j f_j >= min_j mu_j - max_j(mu_j-f_j). If R > 0, choose lambda = sqrt(8 log n / R). The two error terms then sum to sqrt(R log n / 2), proving the estimate.

If R = 0, every c_i is zero. A function unchanged under each single-coordinate flip is constant on the finite bit cube, so f_j = mu_j for every j. The claimed estimate holds with equality. This also covers m = 0.

## 3. Conditional means and restricted-row diameter

Condition on a fixed configuration h = (e_v)_{v in H}. The remaining vertex bits are still independent and fair. Write

mu_h(x) = E[L_e(x) | (e_v)_{v in H} = h].

Changing a bit at v outside H changes at most D_v edge indicators, each by at most one. Thus the lemma in Section 2, with the N rows as its indices, yields

E[delta_e | h] >= min_x mu_h(x) - sqrt(T log N / 2).      (1)

This is valid for every h, including when T = 0. The internal-edge terms depend only on h and x and are unchanged by any outside-bit flip.

Let I_h(x) be the number of successful edges internal to H at row x. It is nonnegative. An edge with no endpoint in H has conditional success probability 1/4, since its two endpoints are distinct independent fair bits.

For a crossing label a, let p(a) be its unique endpoint in H. Define b_a = 0 if p(a) = u_a, and b_a = 1 if p(a) = v_a. The bit at the endpoint in H must equal a dot x + b_a. If it does, the independent outside bit meets its requirement with probability 1/2. Define

sigma_a(h) = (-1)^(e_{p(a)} + b_a),
F_h(x) = sum over a in S of sigma_a(h)(-1)^(a dot x).

Linearity of expectation, which does not require different crossing edges to have different outside endpoints, now gives

mu_h(x) = I_h(x) + M/4 + C/4 + F_h(x)/4.

Hence

min_x mu_h(x) >= M/4 + C/4 + (1/4) min_x F_h(x).      (2)

For any rows x and y, their characters at label a differ precisely when a dot (x+y) = 1. Each such label contributes a difference of absolute value two to F_h(x)-F_h(y); other labels contribute zero. It follows that

|F_h(x)-F_h(y)| <= 2 w_S(x+y) <= 2 W(S),

and therefore

max_x F_h(x) - min_x F_h(x) <= 2 W(S).      (3)

Complement every bit in H. This is a measure-preserving bijection of the uniform configurations h, and changes every crossing coefficient sigma_a(h) to its negative. Thus F_h is changed to -F_h, and

E_h min_x F_h(x) = -E_h max_x F_h(x).

Combining this identity with (3),

2 E_h min_x F_h(x)
= E_h[min_x F_h(x) - max_x F_h(x)]
>= -2 W(S).

Consequently E_h min_x F_h(x) >= -W(S). If S is empty, F_h is identically zero, and every identity remains valid. In particular when H is empty its unique bit configuration causes no problem: then S is empty as well. No distinctness assumption on the restricted row words has been used.

Taking expectations in (1) and (2) proves

E delta >= [M + C - W(S)]/4 - sqrt(T log N / 2)
        = [M + D(S)]/4 - sqrt(T log N / 2).      (4)

## 4. The two simplified fixed-set bounds

For t = 0, w_S(t) = 0. For nonzero t, choose a coordinate j with t_j = 1. The involution a -> a + e_j on F_2^d pairs one vector with dot product zero with one vector with dot product one. Exactly N/2 vectors have dot product one. None is zero, so exactly N/2 labels in A have dot product one. As S is a set of distinct labels,

W(S) <= min(C, N/2).

Thus

D(S) = C - W(S) >= (C - N/2)_+.

Also

M + (C-N/2)_+
= M+C - min(C,N/2)
>= q-B-N/2
= (q-1)/2-B.

Substitution in (4) establishes the entire claimed chain:

E delta >= [M+D(S)]/4-sqrt(T log N/2)
        >= [M+(C-N/2)_+]/4-sqrt(T log N/2)
        >= (q-1)/8-B/4-sqrt(T log N/2).      (5)

In the middle line, the notation means [M+(C-N/2)_+]/4 minus the square-root term. These arguments apply to every d >= 1 and every fixed H, without any restriction on orientations or multiplicities.

## 5. Necessary core inequalities

Suppose E delta < q/20. The last line of (5) gives

(q-1)/8-B/4-sqrt(T log N/2) < q/20.

Multiplying by four and rearranging proves, for every fixed H,

B + sqrt(8 T log N) > 3q/10 - 1/2.      (6)

For later use, the same rearrangement with E delta <= q/20-r gives

B + sqrt(8 T log N) >= 3q/10 - 1/2 + 4r.      (7)

Now put tau = q/(400 log N) and define deterministically

H_400 = {v: deg_G(v) > tau}.

Both q and log N are positive because d >= 1. Let h = |H_400|. The sum of all degrees, with multiplicity, is 2q. If h > 0, the strict defining inequality for membership gives

h tau < sum over v in H_400 of deg_G(v) <= 2q,

so h < 800 log N. If h = 0, the same conclusion follows from log N > 0. This proves the unconditional size assertion.

For a vertex outside H_400, D_v <= tau. Consequently

T <= tau sum over v outside H_400 of D_v
  <= 2q tau
  = q^2/(200 log N).

In particular,

sqrt(8 T log N) <= q/5,
sqrt(T log N/2) <= q/20.      (8)

Apply (6) and (8) to this deterministic H. If E delta < q/20, then

B_400 > q/10 - 1/2.

Similarly, (7) and (8) show that for every r > 0,

E delta <= q/20-r  implies  B_400 >= q/10 - 1/2 + 4r.

These are necessary conditions only. The proof has counted parallel edges separately throughout.

## 6. Simple graphs in dimension at least 32

Suppose the graph is simple. With h = |H_400|, there is at most one edge for each unordered pair of core vertices. Therefore

B_400 <= h(h-1)/2 <= h^2/2 < 320000 (log N)^2.

The last strict inequality also holds when h = 0, since log N > 0. Using log 2 < 1, we obtain

B_400 < 320000 d^2.      (9)

The inequality log 2 < 1 follows by integrating 1/t < 1 from 1 to 2.

For all integers d >= 32,

2^d - 6 >= 3200000 d^2.      (10)

For completeness, at d = 32 the left side is 4,294,967,290 and the right side is 3,276,800,000. If (10) holds for d >= 32, then

2^(d+1)-6 = 2(2^d-6)+6
          >= 6400000 d^2+6
          >= 3200000 (d+1)^2,

because 2d^2 >= (d+1)^2 for d >= 3. This proves (10) by induction.

By (9) and (10),

B_400 < (2^d-6)/10 = q/10-1/2.

If E delta < q/20, Section 5 would give the opposite strict inequality B_400 > q/10-1/2. That is impossible. Therefore every simple graph in the contract satisfies

E delta >= q/20 whenever d >= 32.

For 1 <= d <= 31, every L_e(x) is a nonnegative count, so E delta >= 0, while q <= 2^31-1. Hence

E delta >= q/20-(2^31-1)/20.

For d >= 32 the already proved stronger bound implies this same inequality. It consequently holds for every d >= 1.

## 7. Fixed degeneracy, including multiplicities

Assume k >= 1 is an integer and the multigraph is k-degenerate with multiplicities in the precise sense of the contract. Any induced subgraph on h vertices has at most kh edges counted with multiplicity. Indeed, remove a vertex of current degree at most k, then repeat on the remaining induced subgraph. Each edge is counted exactly once, when its first endpoint is removed, so summing the removed degrees gives at most kh. When h = 0 the assertion holds with both sides zero.

Apply this to H_400. Its induced edge count satisfies

B_400 <= k |H_400| < 800k log N.

In particular B_400 <= 800k log N. The last line of (5), followed by (8), gives

E delta >= (q-1)/8-B_400/4-q/20
        = 3q/40-1/8-B_400/4
        >= 3q/40-1/8-200k log N.

Equivalently, using q = N-1,

q/20-E delta
<= 200k log N-q/40+1/8
 = 200k log N-N/40+3/20.      (11)

For every positive real u, log u <= u-1. This follows, for instance, since u-1-log u has derivative 1-1/u, is decreasing up to u = 1, increasing after u = 1, and equals zero there. Set u = N/(8000k), which is positive. Then

200k log N-N/40
= 200k[log(8000k)+log u-u]
<= 200k[log(8000k)-1].

Combining with (11) proves, in every d >= 1,

E delta >= q/20-C(k),
C(k) = 200k[log(8000k)-1]+3/20.

This argument genuinely uses degrees counted with multiplicity in the removal step. Degeneracy of the underlying simple support alone does not supply that estimate and is not a premise here.

## 8. Coverage and limitations

The arguments establish all conclusions of the supplied contract, with the exact constants and strict versus non-strict inequalities stated there. They cover empty H, empty S, T = 0, repeated restricted row words, isolated vertices, arbitrary fixed orientations, parallel edges where the claim permits them, d = 1, and all larger dimensions. All minima and maxima are over the full finite row set, including the zero row. The finite vertex set and row set make every conditional expectation and extremum well-defined; no interchange of a minimum with expectation has been assumed.

H was fixed independently of the random bits throughout. H_400 satisfies this requirement because it is defined only from the graph. The argument does not assert a formula at d = 0, where the contract expressly makes no claim involving log N.

This is an independent finite-object reconstruction only. It provides neither an infinite-game correspondence nor a universal q/20 estimate for arbitrary loopless multigraphs. No unseen proof was read, evaluated, or given a verdict, and no result was promoted.
