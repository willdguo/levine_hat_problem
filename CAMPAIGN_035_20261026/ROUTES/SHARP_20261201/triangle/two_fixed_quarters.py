"""Exact four-pattern ceiling when two directed mixed quarters have fixed outputs."""
from fractions import Fraction as Q
from itertools import permutations, product


def average_numerator(t, v, positive, negative):
    total = 0
    for x, y in product((-1, 1), repeat=2):
        heads = (x - t, y - x + v, t - y)
        total += max(
            max(heads) - min(heads),
            max(heads) + negative + 1,
            positive - min(heads) + 1,
            positive + negative + 1,
        )
    return total


def check():
    vertices = {(0, 0, 0, 0)}
    vertices.update(permutations((1, 0, 0, 0)))
    for count in (2, 3, 4):
        vertices.update(permutations((Q(1, 2),) * count + (0,) * (4 - count)))
    for a, d, positive, negative in vertices:
        for sign_t, sign_v in product((-1, 1), repeat=2):
            actual = average_numerator(sign_t * a, sign_v * d, positive, negative)
            assert actual <= 11 + 2 * max(a, positive, negative)
    k = Q(13, 160)
    # exp(51/20) > 160/13 from its first eight terms.
    term = total = Q(1)
    for n in range(1, 8):
        term *= Q(51, 20 * n)
        total += term
    assert total > 1 / k
    assert k * (1 + 2 * Q(51, 20)) < Q(1, 2)
    assert 3 < (32 * Q(2, 5) - 11) ** 2
    return len(vertices)


if __name__ == "__main__":
    print(f"Passed all {check()} ordered-cone vertices and four sign choices per vertex.")
