# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.
