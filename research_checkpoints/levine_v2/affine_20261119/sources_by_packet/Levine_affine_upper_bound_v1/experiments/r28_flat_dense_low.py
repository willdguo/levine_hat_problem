"""Verify the dense low-coefficient bridge using the maximum signed line."""
from fractions import Fraction as F
from functools import lru_cache
from math import ceil

import r26_inverse_sparse_verify as sparse
import r27_dense_sparse_transfer as transfer

D, W = transfer.D, transfer.W
TARGET = F(63, 100)


def verify(profiles, target=TARGET, start=F(89, 125), end=F(147, 200)):
    assert start == F(12, 5)*(target-F(1, 3))
    assert F(7, 10) <= start < end <= F(3, 4)
    assert 2*start**2 >= 1 and target >= F(5, 8)
    assert (D*start).denominator == (D*end).denominator == 1
    left, right = int(D*start), int(D*end)
    maximum_deficit = ceil(D*(1+3*end/2-3*target))

    @lru_cache(maxsize=2048)
    def outside(m, n, a, b):
        return profiles.exterior(m, n, a, b)

    def visit(m, n, a, b, w, v):
        if F(a, D) > 1+F(3*n, 2*D)-3*target:
            return 1
        bounds = outside(m, n, a, b)
        if sparse.previous.simple(m, n, a, w, v, bounds, target, sparse.ZERO_RANGE,
                                  circuit=False, affine_high=True):
            return 1
        widths = [F(2*(n-m), D) if n-m > 1 else 0,
                  F(b-a, D) if b-a > 1 else 0,
                  F(2*(v-w), W) if v-w > 1 else 0]
        width, axis = max((x, i) for i, x in enumerate(widths))
        assert width > 0, (m, n, a, b, w, v)
        lower = [m, n, a, b, w, v]
        upper = lower.copy()
        i = 2*axis
        lower[i+1] = upper[i] = (lower[i]+lower[i+1])//2
        return visit(*lower) + visit(*upper)

    # w=p/2, so these 32 closed intervals cover the entire dense regime.
    return sum(visit(left, right, 0, maximum_deficit, i*W//128, (i+1)*W//128)
               for i in range(32, 64))


if __name__ == '__main__':
    sparse.verify_zero()
    outside = sparse.previous.line.local_profiles(sparse.previous.LOCAL, F(47, 5), 29650, True)
    profiles = transfer.Profiles({}, outside)
    cells = verify(profiles)
    print('Verified dense S <= 63/100 on [89/125, 147/200] for every exterior density in',
          cells, 'rational rectangles.')
