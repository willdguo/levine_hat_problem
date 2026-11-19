"""Rational lower bound for failed four-high exterior parity tests."""

from fractions import Fraction as F


def odd_four_floor(m, n, p, q, target):
    """Uniform odd four-high mass for M in [m,n], density in [p,q], S>target.

    The returned mass uses the original sampler, including squares with lows
    in the denominator. The high set is contained in the exterior hyperplane.
    See research-note/r26-flat-erasure.tex.
    """
    m, n, p, q, target = map(F, (m, n, p, q, target))
    assert F(1, 2) < m <= n <= 1 and 0 <= p <= q <= 1
    if p <= F(3, 4) or target < F(5, 8):
        return F(0)
    s = 2*p - 1
    delta_max = (1-m)/2
    delta_min = (1-n)/2
    chord = (2*target - F(5, 4) - delta_max*(1-p))/(n - F(1, 2))
    excess = 2*target - F(5, 4)
    denominator = delta_max*(1-2*delta_max) + 2*excess
    positive_definite = F(0) if not denominator else (
        (4*p-3)*delta_min**2 + (2*p-1)*excess)/denominator
    eta = max(F(0), min(p - F(3, 4), max(chord, positive_definite)))
    # If the uniform derivative minority can exceed theta, one fixed
    # direction supplies s*theta*(s-theta) failures. Otherwise all modes
    # are linear and the high offset classes give the second lower bound.
    offset_pairs = 2*eta*(p-eta)
    theta = min(p - F(2, 3), 2*offset_pairs/s)
    derivative_floor = (s-theta)*min(s*theta, 2*offset_pairs)

    # Either an output bit fails its affine decoding threshold or all
    # bitwise affine decodings give a common vector-valued affine map.
    r = (q+1)/3
    fourth = max(q/4, r**4 + (1-r)**2*(q-r*r))
    bit_failure = (p**4-fourth)/2
    good = (4*p+1)/6
    single_error = 4*good*(2*good-1)*eta
    return max(derivative_floor, min(bit_failure, single_error))


if __name__ == '__main__':
    target = F(79, 125)
    assert odd_four_floor(F(4, 5), F(4, 5), F(19, 20), F(19, 20), target) == F(91421, 320000)
    for d in range(85, 101):
        p = F(d, 100)
        floor = odd_four_floor(F(4, 5), F(4, 5), p, p, target)
        assert 0 <= floor <= p
        if d % 5 == 0:
            print(f'M=4/5, density={p}, S>{target}: odd four-high mass >= {floor}', flush=True)
