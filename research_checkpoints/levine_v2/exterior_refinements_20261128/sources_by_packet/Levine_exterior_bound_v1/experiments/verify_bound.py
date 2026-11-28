"""Check all thresholds, packing cases, and the final unrestricted bound."""

from fractions import Fraction as F


def main():
    upper = F(727, 1792)
    top = F(13, 4)
    cutoff = F(649, 200)
    deficit = top - cutoff
    e = 3 * deficit / 4
    kappa = 13 * deficit / 32
    assert 8 * upper == F(727, 224) and cutoff < 8 * upper < top
    assert upper > max(F(2, 5), F(513, 1280))
    assert deficit == F(1, 200) and (e, kappa) == (F(3, 800), F(13, 6400))
    assert 8 * (F(1, 2) - 2 * e) > top and 2 * e < F(1, 8)
    assert F(1, 4) - e > 14 * kappa and 11 * kappa < F(1, 16)

    errors = (8 * kappa, 5 * kappa, (2 * e + 4 * kappa) / 3)
    assert errors == (F(13, 800), F(13, 1280), F(1, 192))
    caps = [F(13, 32) - (F(3, 128) - zeta) / (1 << (2 + h))
            for h, zeta in enumerate(errors, 1)]
    assert caps == [F(10377, 25600), F(8303, 20480), F(4985, 12288)]
    assert upper > max(caps)
    average = (top + 15 * cutoff) / (16 * 8)
    assert average == F(2077, 5120) and upper - average == F(1, 35840)
    win = (1 + upper) / 4
    assert win == F(2519, 7168) == F(45, 128) - F(1, 7168)
    assert win - F(7, 20) == F(51, 35840)
    print(f"Correlation at most {upper}. Win probability at most {win}.")


if __name__ == "__main__":
    main()
