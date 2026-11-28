"""Check the finite numerical inequalities in the output-concentration proof."""

from fractions import Fraction
from math import factorial


def exp_lower(x, degree):
    return sum(x**j / factorial(j) for j in range(degree + 1))


def main():
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled.")
    threshold = Fraction(1, 8)
    tail = Fraction(255, 2048)
    ratio = 19 * 1024
    head_count = 40 * 1024

    decay = Fraction(head_count, ratio)
    assert decay == Fraction(40, 19)
    assert exp_lower(decay, 5) > 1 / tail
    assert ratio / tail < 20**4
    assert exp_lower(Fraction(3), 9) > 20
    slack = tail**2 / 25 - Fraction(12, ratio)
    assert slack == Fraction(267, 79691776) and slack > 0
    print(f"Adaptive cutoff: {head_count} labels, tail threshold {tail}.")
    print(f"Two Taylor lower bounds passed; squared-coefficient slack {slack}.")

    assert 1 - tail == Fraction(1793, 2048)
    assert threshold - tail == Fraction(1, 2**11)
    monochrome_probability = Fraction(1, 2 ** (head_count - 1))
    win_correction = monochrome_probability * (threshold - tail) / 4
    assert (1 + threshold + Fraction(9, 32)) / 4 == Fraction(45, 128)
    assert win_correction == Fraction(1, 2**40972)
    print("Unrestricted winning probability is strictly below 45/128 - 2^(-40972).")


if __name__ == "__main__":
    main()
