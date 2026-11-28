"""Verify the three physical extensions and the final comparison using rational arithmetic."""

from fractions import Fraction as F


def tail(mass):
    n = int(mass)
    return F(1, 2**n) * (1 - (mass - n) / 2)


def main():
    L, M, C = F(323, 100), F(13, 4), F(727, 224)
    d, delta = M - L, C - L
    upper = F(13, 32)

    full, fourth = 3*d/4, 13*d/32
    assert 8*(F(1, 2) - 2*full) > M and F(1, 8) > 2*full
    assert F(1, 4) - full > 23*fourth
    assert 7*fourth <= F(1, 16) and F(3, 8) + upper/16 < L/8
    assert tail(7) == F(1, 128)
    triangle = (L + d/128)/8

    full, distinct, merged = 5*d/4, 5*d/18, 2*d/3
    assert 2*full < min(F(3, 32), F(2, 32))
    assert F(3, 16) - full > 12*merged >= 12*distinct
    assert 2*tail(12) < F(1, 64)
    d0 = F(1, 8) - upper/16
    z = d0 - 2*d
    assert 8*(upper - (d0-z)/16) == L
    assert full + 5*distinct < z and full + F(5, 2)*merged < z
    assert d0 - d - (full+3*merged) > d*tail(F(7, 2))
    assert full + 4*merged == F(47, 600)
    assert d0 - d - (full+4*merged) == F(49, 38400) > d*tail(4)
    assert tail(6) == tail(5)/2 == F(1, 64)
    cycle = (L + d/64)/8

    assert 0 < delta <= F(1, 64)
    book = (L + delta/32)/8
    correlation = max(L/8, triangle, cycle, book)
    win = (1+correlation)/4
    assert triangle < cycle < book
    assert correlation == F(578903, 1433600)
    assert win == F(2012503, 5734400) < F(351, 1000)
    assert win - F(7, 20) == F(5463, 5734400)
    assert F(2519, 7168) - win == F(2697, 5734400)
    print(f"Correlation ceilings: triangle {triangle}, five-cycle {cycle}, book {book}.")
    print(f"Unrestricted interval: 7/20 <= V_2 <= {win}. Gap: {win-F(7,20)}.")


if __name__ == "__main__":
    main()
