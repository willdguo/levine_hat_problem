"""Scalar upper bound for a mixed four-hat exterior normal at arbitrary density."""
from fractions import Fraction as F
from math import comb


def rejection_alignment(outside, delta):
    """Upper bound on the smallest absolute signed correlation on G^c."""
    remaining = delta*2**outside
    score = F(0)
    for j in range(outside+1):
        mass = min(remaining, comb(outside, j))
        score += mass*(outside-2*j)
        remaining -= mass
        if not remaining:
            break
    return score/(outside*2**outside)


def exterior_cap(m, n, p, q, target):
    """Bound the high-only exterior mean when S > target on this closed box."""
    assert F(3, 4) <= m <= n <= 1 and F(1, 2) < p <= q <= 1
    assert target > F(5, 8)
    low = 1-m/2
    ceiling = F(1, 2)+n/4
    cutoff = F(3, 8)+n/4
    missing = 1-p
    crossing = (cutoff+low*(1-missing)+(missing-1)/4)/(low+F(1, 2))
    c = min(q, max(F(1, 2), crossing))
    color = F(1, 4)+c/2+missing*low
    decoding = cutoff+low*(1-c)+missing/4
    cap = max(F(5, 8)+missing*low, min(color, decoding))
    if target < F(5, 8)+missing*(1-m)/4:
        decodable = ceiling-(2*target-F(5, 4))*(2*p-1)/(2*missing)
        cap = max(cap, decodable)
    return min(ceiling, low+(n-low)*q, cap)


def reciprocal_cap(m, n, p):
    """High-only exterior mean for S > 5/8 on the box M in [m,n], density >= p."""
    assert F(3, 4) <= m <= n <= 1 and F(1, 2) <= p <= 1
    missing = 1-p
    return F(5, 8)+missing/2


def homogeneous_cap(m, p):
    """Bound the high-only exterior mean for a homogeneous four-hat normal."""
    assert F(0) <= m <= 1 and F(1, 2) <= p <= 1
    high = min(F(9, 16), F(3, 8)+p/4)
    return high+(1-p)/2


def upper(m, p, *, third_count=None):
    """The lower endpoints suffice for every M >= m and high density >= p."""
    assert F(3, 4) <= m <= 1 and F(1, 2) < p <= 1
    d = 1-m/2
    cutoff = F(3, 8)+m/4
    if third_count is not None:
        assert third_count >= 3
        delta = (1-m)/2
        cutoff -= (delta-rejection_alignment(third_count-2, delta))/2
    outside_cap = F(7, 4)-2*cutoff
    missing = 1-p
    def by_colors(c):
        return F(1, 4)+c/2+missing*d
    def by_other_high(c):
        return cutoff+outside_cap*(p-c)+missing*(d+F(1, 4))
    crossing = ((cutoff+outside_cap*p+missing/4-F(1, 4))
                /(outside_cap+F(1, 2)))
    x = min(F(1), max(F(1, 2), crossing))
    exterior = max(F(5, 8)+missing*d, min(by_colors(x), by_other_high(x)))
    chord = F(5, 8)+missing*(1-m)/4
    return max(chord, (d+exterior)/2)


def verify():
    assert upper(F(21, 25), F(1)) == F(4513, 7200)
    target = F(1257, 2000)
    assert reciprocal_cap(F(4, 5), F(4, 5), F(1)) == F(5, 8)
    assert homogeneous_cap(F(3, 4), F(1)) == F(9, 16)
    for j in range(795, 840):
        m, n = F(j, 1000), F(j+1, 1000)
        assert (1-m/2+reciprocal_cap(m, n, F(967, 1000)))/2 < target
    assert exterior_cap(F(4, 5), F(4, 5), F(1), F(1), target) == F(59, 88)
    assert exterior_cap(F(21, 25), F(21, 25), F(1), F(1), target) == F(97, 144)
    rectangles = [(F(21, 25), F(497, 500)), (F(17, 20), F(983, 1000)),
                  (F(43, 50), F(973, 1000)), (F(173, 200), F(97, 100)),
                  (F(22, 25), F(953, 1000))]
    bounds = [(m, p, upper(m, p)) for m, p in rectangles]
    assert all(value < target for _, _, value in bounds)
    finite = [(F(4, 5), F(1), 939), (F(81, 100), F(1), 29),
              (F(41, 50), F(1), 10), (F(83, 100), F(1), 6),
              (F(21, 25), F(49, 50), 12)]
    assert all(upper(m, p, third_count=h) < target for m, p, h in finite)
    return bounds


if __name__ == '__main__':
    for record in verify():
        print(*record)
