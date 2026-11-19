"""Check the six four-hat cut tables, including the two iid restrictions."""
import itertools
from fractions import Fraction as F

H = (0, 2, 4, 6)
C = (1, 3, 5, 7)
EDGES = list(itertools.combinations(range(4), 2))
FORMS = [(1, 0), (1, 2), (1, 3), (3, 1), (0, 1), (1, 1)]


def bit(x, mask):
    return (x & mask).bit_count() & 1


def cut(x, row):
    if row == 6:
        return F(1, 2)
    i, j = EDGES[row]
    return (((x << 1) >> i) ^ ((x << 1) >> j)) & 1


def check(forms):
    trial = {x: EDGES.index((bit(x >> 1, forms[0]), 2 + bit(x >> 1, forms[1])))
             for x in C}
    correct = {}
    for y in range(8):
        matches = [r for r in range(6) if all(cut(x, r) == cut(y, trial[x]) for x in C)]
        assert len(matches) <= 1
        if matches:
            correct[y] = matches[0]
    assert len(correct) == 6 and 0 not in correct
    outside = [y for y in range(8) if y not in correct]
    # At inactive types the trial cut has no positive correlation with any row.
    for y in outside:
        for r in range(7):
            assert sum((1 - 2 * cut(x, r)) * (1 - 2 * cut(y, trial[x])) for x in C) <= 0
    # On each of the eight inactive (X-type,Y-type) cells use either
    # AB <= A^2 (zero) or AB <= B^2 (one). These choices certify K-F <= 1/2.
    choices = {(1, 0): "00110011", (1, 2): "00101000",
               (1, 3): "00011011", (3, 1): "00011011",
               (0, 1): "00110011", (1, 1): "00000000"}
    gates = list(map(int, choices[forms]))
    column_sum = 0
    for i, x in enumerate(H):
        scores = []
        for edge in range(7):
            active = sum(cut(x, r) * (4 * cut(y, edge) - 2) for y, r in correct.items())
            inactive = sum(4 * gates[2 * i + j] * cut(y, edge) for j, y in enumerate(outside))
            scores.append(active + inactive)
        column_sum += max(scores)
    row_sum = 0
    for j in range(len(outside)):
        row_sum += max(sum((2 - 4 * gates[2 * i + j]) * cut(x, row)
                           for i, x in enumerate(H)) for row in range(7))
    assert column_sum + row_sum <= 16
    if forms in ((1, 0), (1, 2)):
        paired, remaining = ((4, "1111") if forms == (1, 0) else (6, "1010"))
        bits = iter(map(int, remaining))
        use = {(x, y): 2 if x in (0, paired) else next(bits) for x in H for y in outside}
        column_value = sum(max(sum(cut(x, r) * (4 * cut(y, g) - 2) for y, r in correct.items())
                               + sum(4 * (use[x, y] == 1) * cut(y, g) for y in outside)
                               for g in range(7)) for x in H)
        row_value = sum(max(sum((2 - 4 * (use[x, y] != 0)) * cut(x, r) for x in H)
                            + sum((1 - 2 * cut(x, r)) * (1 - 2 * cut(y, trial[x])) for x in C)
                            for r in range(7)) for y in outside)
        assert column_value + row_value == 8
    return outside, column_sum, row_sum


if __name__ == "__main__":
    for pair in FORMS:
        inactive, column, row = check(pair)
        print(pair, "inactive Y types", inactive, "kernel numerator", column, "+", row)
