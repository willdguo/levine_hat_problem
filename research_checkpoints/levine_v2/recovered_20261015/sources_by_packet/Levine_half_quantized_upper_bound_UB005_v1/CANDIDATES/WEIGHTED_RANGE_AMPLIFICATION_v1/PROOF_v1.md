# Weighted range amplification — proof v1

Date: 2026-10-07 UTC. Frozen standalone auxiliary production. No independent verification, search credit, promotion, or game consequence is claimed.

## Theorem

Let d be any integer with d >= 2, let V = F_2^d with its usual dot product, and let A be any subset of V \ {0}, including the empty set. For every a in A choose an arbitrary real coefficient c_a, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V, and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For any real function G on V, write range(G) = max_{x in V} G(x) - min_{x in V} G(x). Empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

All ranges are taken over V, including those of the restricted frequency sums. There are no graph or probability hypotheses.

## Proof

Write chi_a(x) = (-1)^{a dot x}, and for a function G on V define its arithmetic mean by

avg(G) = 2^{-d} sum_{x in V} G(x).

We first establish the elementary facts used in the argument.

### Character averages and orthogonality

For b != 0, choose a coordinate j with b_j = 1 and let e_j be the corresponding coordinate vector. The translation x -> x + e_j is a permutation of V, and chi_b(x + e_j) = -chi_b(x). Consequently the sum of chi_b over V is its own negative and is zero. For b = 0 the character is identically one, so its average is one. Since chi_a(x) chi_b(x) = chi_{a+b}(x), it follows that

avg(chi_a chi_b) = 1 if a = b, and 0 otherwise.

In particular, for every subset B of V \ {0} and every choice of real coefficients b_a, the function G = sum_{a in B} b_a chi_a satisfies

avg(G) = 0,
avg(G^2) = sum_{a in B} b_a^2.

These identities also hold for B empty and for zero coefficients, by the empty-sum convention and ordinary finite expansion of G^2.

### Counting the frequency hyperplanes

For every s != 0, the map a -> a dot s is a nonzero linear functional. Its zero set H_s has 2^{d-1} elements: choosing a coordinate j with s_j = 1, every assignment of the other d-1 coordinates determines exactly one value of a_j with a dot s = 0. Thus H_s is a linear hyperplane.

Conversely, every linear hyperplane H is the kernel of a unique nonzero linear functional on V. To see this, choose a basis of H and a vector outside H to complete a basis of V. The functional taking value zero on the former basis and one on the latter vector has kernel H. Any nonzero functional with kernel H must have precisely these values, since the only nonzero scalar in F_2 is one. Every linear functional L has the form L(a) = a dot s, with s_j = L(e_j). Therefore the hyperplanes are indexed without repetition by s in V \ {0}.

For any fixed a != 0, the same coordinate count shows that exactly 2^{d-1} vectors s satisfy a dot s = 0. Removing s = 0 leaves exactly

k = 2^{d-1} - 1

hyperplanes containing a. Interchanging finite sums now gives, for every x in V,

sum_H F_H(x) = k F(x).

### Elementary variance bound

Let G be any real function on a nonempty finite set, averaged uniformly. Put l = min G, h = max G, and mu = avg(G). Pointwise,

(G - l)(h - G) >= 0.

Expansion and averaging yield

avg(G^2) <= (l + h) mu - l h.

Hence the variance, defined as avg((G - mu)^2) = avg(G^2) - mu^2, obeys

avg((G - mu)^2) <= (mu - l)(h - mu)
    = (h - l)^2/4 - (mu - (l + h)/2)^2
    <= (h - l)^2/4.

This includes constant G and makes no probabilistic assumption. Applying it to a frequency sum with zero mean, together with the character identities above, gives

range(sum_{a in B} b_a chi_a) >= 2 sqrt(sum_{a in B} b_a^2)

for every B subset V \ {0}, including B empty.

### Completing the range inequality

If F is identically zero, the character identities give

0 = avg(F^2) = sum_{a in A} c_a^2.

Since the coefficients are real, each c_a is zero. Every F_H is then zero, and both sides of the asserted inequality are zero. This covers A empty as well.

Suppose now that F is not identically zero. Its mean is zero, so it cannot be a nonzero constant. Since V is finite, choose u,v in V with

F(u) = M = max F,  F(v) = m = min F.

Then M > m, so u != v and t = u + v is nonzero. For each hyperplane H put

Delta_H = range(F_H) - (F_H(u) - F_H(v)).

The defining maximum and minimum of F_H imply Delta_H >= 0. Using the finite-sum identity already proved,

sum_H Delta_H
    = sum_H range(F_H) - sum_H F_H(u) + sum_H F_H(v)
    = sum_H range(F_H) - k(M - m)
    = sum_H range(F_H) - k range(F).

Consider the particular hyperplane H_t = {a in V : a dot t = 0}. If a is in H_t, then a dot(u + v) = 0, whence chi_a(u) = chi_a(v). Thus F_{H_t}(u) = F_{H_t}(v) and

Delta_{H_t} = range(F_{H_t}).

Because every Delta_H is nonnegative, the preceding identity and the proved elementary variance bound give

sum_H range(F_H) - k range(F)
    = sum_H Delta_H
    >= Delta_{H_t}
    = range(F_{H_t})
    >= 2 sqrt(sum_{a in A, a dot t = 0} c_a^2)
    >= 2 sqrt(min_{s in V \ {0}} sum_{a in A, a dot s = 0} c_a^2).

The minimum exists because V \ {0} is finite and nonempty, and its entries are nonnegative. Substituting k = 2^{d-1} - 1 proves the theorem in every stated case. QED.
