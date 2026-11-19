"""Rational rank-two erasure bound, supplementing r26_flat_erasure.py."""

from fractions import Fraction as F
from itertools import product


def rank_two_odd_four_floor(m, n, p, q, target):
    """Odd all-high square mass for M in [m,n], density in [p,q], S>target.

    Requires the exterior hyperplane to contain all high pairs. The explicit
    estimate is proved in research-note/r26-flat-erasure-two.tex. Each trial
    retained by the bisection is itself an exact lower bound.
    """
    m, n, p, q, target = map(F, (m, n, p, q, target))
    assert F(1, 2) < m <= n <= 1 and 0 <= p <= q <= 1
    if m < F(2, 3) or p <= F(1, 2) or target < F(5, 8):
        return F(0)
    dl, dh = (1-n)/2, (1-m)/2
    excess = 2*target-F(5, 4)
    surplus = 3*n/2-1
    chord = (excess-dh*(1-p))/(n-F(1, 2))
    denominator = dh*(1-2*dh)+2*excess
    delta_squared = dl**2 if p >= F(3, 4) else dh**2
    positive_definite = F(0) if not denominator else (
        (4*p-3)*delta_squared+(2*p-1)*excess)/denominator
    rank_one = max(F(0), chord, positive_definite)
    bmax = min(q, F(3, 4))
    u = dh*bmax+max(1+2*d+P*(F(1, 2)-3*d)-2*target
                    for d, P in product((dl, dh), (p, q)))
    kappa = min(dl, dl/2+4*dl**2)

    def excludes_rank_two(z):
        bmin = p-z
        if bmin > F(3, 4) or u < 0:
            return True
        lower = 2*bmin-1
        if lower < dh or surplus*z >= excess:
            return False
        kernel_cap = dh/2-excess+surplus*z
        if kernel_cap < 0:
            return True
        def gap(B):
            return B*kappa-2*dh*u-max(B-2*dl, dh)*kernel_cap
        return min(gap(lower), gap(2*bmax-1)) > 0

    low = F(0)
    high = min(p-F(1, 2), rank_one)
    for _ in range(12):
        trial = (low+high)/2
        if excludes_rank_two(trial):
            low = trial
        else:
            high = trial

    r = (q+1)/3
    fourth = max(q/4, r**4+(1-r)**2*(q-r*r))
    bit_failure = (p**4-fourth)/2
    good = (4*p+1)/6
    return max(F(0), min(bit_failure, 4*good*(2*good-1)*low))


if __name__ == '__main__':
    target = F(79, 125)
    for m, p, lower in ((F(3, 4), F(37, 50), F(29, 1000)),
                        (F(3, 4), F(4, 5), F(81, 1000)),
                        (F(77, 100), F(3, 4), F(24, 1000)),
                        (F(77, 100), F(4, 5), F(61, 1000))):
        result = rank_two_odd_four_floor(m, m, p, p, target)
        assert result >= lower
        print(f'M={m}, density={p}, S>{target}: odd-four mass >= {result}', flush=True)
