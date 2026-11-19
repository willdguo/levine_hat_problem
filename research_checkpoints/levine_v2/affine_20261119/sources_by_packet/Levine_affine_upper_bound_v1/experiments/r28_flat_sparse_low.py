"""Prove S <= 5/8 for sparse coefficients up to 357/500 using maximum lines."""
from fractions import Fraction as F

import numpy as np

import r26_flat_line_verify as line
from r26_flat_combined_verify import LOCAL

GRID = 1400000
SCALE = line.COEFFICIENT_SCALE


def verify(outside):
    tables = []
    for j in range(3):
        # Four times the outside mean equals the raw baseline less its deficit.
        # Transform each affine plane before rounding jointly in M and A.
        upper = -outside[j, F(1)]
        upper[:, :, 0] += (4-j)*SCALE
        upper[:, :, 1] += (3*j-4)*(SCALE//2)
        tables.append(upper)

    def cover(m, n, a, b):
        if 2*a > 3*n - 7*GRID//4:
            return 1
        maxima = []
        for rows in tables:
            assert (GRID+n+b)*int(np.abs(rows).max()) < 2**62
            values = (GRID*rows[:, :, 0]
                      + np.maximum(m*rows[:, :, 1], n*rows[:, :, 1])
                      + np.maximum(a*rows[:, :, 2], b*rows[:, :, 2]))
            maxima.append(F(int(values.min(axis=1).max()), 4*GRID*SCALE))
        u0, u1, u2 = maxima
        # The masses of j=0,1,2 have mean at most 5/4. The four
        # vertices of this cut simplex give precisely these inequalities.
        if max(u0, u1, (3*u0+5*u2)/8, (3*u1+u2)/4) <= F(5, 8):
            return 1
        assert max(n-m, b-a) > 1
        if b-a > 1 and (n-m <= 1 or b-a > 3*(n-m)):
            center = (a+b)//2
            return cover(m, n, a, center) + cover(m, n, center, b)
        center = (m+n)//2
        return cover(m, center, a, b) + cover(center, n, a, b)

    low = 7*GRID//10
    high = 357*GRID//500
    # A <= 1 + 3M/2 - 15/8. The extra grid unit rounds outwards.
    return cover(low, high, 0, (3*high-7*GRID//4)//2+1)


if __name__ == '__main__':
    profiles = line.local_profiles(LOCAL, F(47, 5), 29650, True)
    print('Verified sparse score <= 5/8 throughout M <= 357/500 in',
          verify(profiles), 'rational rectangles.')
