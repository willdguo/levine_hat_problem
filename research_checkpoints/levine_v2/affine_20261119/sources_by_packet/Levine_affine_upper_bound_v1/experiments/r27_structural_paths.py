"""Unconditional structural-square probability from induced three-vertex paths."""
from fractions import Fraction as F
from math import comb


def probability(p):
    p = F(p)
    assert F(1, 2) <= p <= 1
    if p <= F(3, 4):
        return 3*p*(F(1, 16)+(p-F(1, 2))**2)
    return 3*p**3*(2*p-1)/(7*p-3)


def bernstein_values(fn, degree):
    """Recover the Bernstein coefficients of a polynomial on [0,1] exactly."""
    differences = [fn(F(i)) for i in range(degree+1)]
    powers = [F(0)]*(degree+1)
    # Newton expansion in the polynomials binomial(x,j).
    basis = [F(1)]
    for j in range(degree+1):
        for k, value in enumerate(basis):
            powers[k] += differences[0]*value
        differences = [right-left for left, right in zip(differences, differences[1:])]
        basis = [(left-j*right)/(j+1) for left, right in zip([0, *basis], [*basis, 0])]
    return [sum(powers[k]*F(comb(i, k), comb(degree, k)) for k in range(i+1))
            for i in range(degree+1)]


def verify():
    from itertools import combinations
    from r26_inverse_overlap import local_spaces

    vertices = (8, 10, 12, 14)
    spaces = local_spaces()
    assert len(spaces) == 96
    for space in spaces:
        def adjacent(b, c):
            matched = 0
            direction = b ^ c
            for lift in (0, 1):
                positions = (b, c ^ lift, direction ^ lift)
                mask = sum(1 << (i-1) for i in positions)
                matched += all((mask & row).bit_count() % 2 == 0 for row in space)
            return matched == 1
        assert all(adjacent(b, c) == adjacent(c, b) for b, c in combinations(vertices, 2))
        for triple in combinations(vertices, 3):
            assert sum(adjacent(b, c) for b, c in combinations(triple, 2)) == 2

    half = F(1, 2)

    def gap(piece, t, s):
        p = (3+t)/4
        if piece == 0:
            a = s*(p-half)
            previous = a*a
        elif piece == 1:
            a = p-half+s*(1-p)
            previous = a*a-(half-p+a)*(2*a-half)
        else:
            a = half+s*(p-half)
            previous = a*(p-a)
        return (2*p-1)*a*(4*p-3*a)-(8*p-3)*previous

    # The substitutions above cover every a in [0,p] for every p in [3/4,1].
    # Each cleared difference has degree at most three in t and two in s.
    for piece in range(3):
        def controls(t):
            return bernstein_values(lambda s: gap(piece, t, s), 2)
        table = [value for j in range(3)
                 for value in bernstein_values(lambda t: controls(t)[j], 3)]
        assert min(table) >= 0, (piece, table)

    # After clearing denominators the cancellation is a polynomial identity
    # of degree at most four in p and two in the normalized degree d.
    for p in range(5):
        for d in range(3):
            rooted = 3*p*(2*p-1)*(p*d)*(4*p-3*p*d)
            graph = (6*p-3)*p**3*(3*d*d-4*d+2)
            assert rooted+graph == 2*(6*p-3)*p**3
    assert min(bernstein_values(lambda t: 42*((3+t)/4)**2-38*((3+t)/4)+9, 2)) > 0
    assert probability(F(3, 4)) == F(9, 32) and probability(F(1)) == F(3, 4)


if __name__ == '__main__':
    verify()
    print('Verified the induced-path structural cap on all three polynomial regions.')
