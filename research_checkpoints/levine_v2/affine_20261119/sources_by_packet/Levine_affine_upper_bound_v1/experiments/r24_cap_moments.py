"""Cubic moment certificate for a sum-free subset of the seven-point plane."""

from fractions import Fraction as F
from math import comb


TARGET = F(21, 32)
# Coefficients in increasing order. These are the probabilities at t = Pr(k=4) = 0.
BASE = ((1, -7, 21, -28), (0, 7, -42, 84), (0, 0, 21, -84),
        (0, 0, 0, 28), (0, 0, 0, 0))
DIRECTION = (1, -4, 6, -4, 1)


def bernstein_upper(poly, left, right):
    """Maximum of four Bernstein coefficients on the closed interval."""
    # Substitute w = left + (right-left) u.
    shifted = [sum(poly[j] * comb(j, i) * left**(j-i)
                   for j in range(i, 4)) * (right-left)**i for i in range(4)]
    return max(sum(shifted[i] * F(comb(k, i), comb(3, i))
                   for i in range(k+1)) for k in range(4))


def certify(maximum, three_bound, width):
    scores = (1-maximum/2, (6-2*maximum)/7, F(9, 14),
              three_bound, maximum/2+F(2, 7))
    slope = sum(q*z for q, z in zip(scores, DIRECTION))
    constant = [sum(q*poly[i] for q, poly in zip(scores, BASE)) for i in range(4)]
    # P(k) = BASE_k(w) + DIRECTION_k * t >= 0 gives a one-sided bound on t.
    bounds = []
    for poly, z in zip(BASE, DIRECTION):
        if slope*z <= 0:
            bounds.append([a - slope*b/z for a, b in zip(constant, poly)])
    size = 32
    upper = max(min(bernstein_upper(poly, width*n/size, width*(n+1)/size)
                    for poly in bounds) for n in range(size))
    assert upper <= TARGET, (maximum, upper)
    return upper


def main():
    regimes = ((F(93, 128), F(3, 4), F(37, 56), F(1, 2)),
               (F(3, 4), F(4, 5), F(133, 200), F(5, 16)),
               (F(4, 5), F(7, 8), F(84, 125), F(5, 16)))
    for lo, hi, b3, w in regimes:
        for maximum in (lo, hi):
            upper = certify(maximum, b3, w)
            print(f"M={maximum}, B3={b3}, w<={w}: upper {upper}, margin {TARGET-upper}")


if __name__ == "__main__":
    main()
