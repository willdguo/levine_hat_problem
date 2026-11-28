"""Exact finite checks for equality at the fair-hat Walsh hinge.

Run with Python 3.10+ and NumPy. No input files, network, randomness, or
floating-point approximations are used. Totals use integer array arithmetic
or fractions.Fraction as explicitly indicated.
"""

from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, permutations, product

import numpy as np


LABELS = range(1, 8)
FULL = (1 << 7) - 1
WALSH = np.array([
    [(-1) ** ((v & r).bit_count()) for r in range(8)] for v in range(8)
], dtype=np.int16)


def linear_spaces():
    for dimension in range(8):
        for pivots in combinations(range(7), dimension):
            rows = []
            for pivot in pivots:
                available = [i for i in range(pivot + 1, 7) if i not in pivots]
                rows.append([
                    (1 << pivot) + sum(b << i for i, b in zip(available, bits))
                    for bits in product((0, 1), repeat=len(available))
                ])
            for basis in product(*rows):
                space = (0,)
                for vector in basis:
                    space += tuple(word ^ vector for word in space)
                yield tuple(sorted(space))


def linear_permutations():
    for a, b, c in permutations(LABELS, 3):
        if a ^ b == c:
            continue
        linear = [0, a, b, a ^ b, c, a ^ c, b ^ c, a ^ b ^ c]
        yield [
            sum(1 << (linear[v] - 1) for v in LABELS if word >> (v - 1) & 1)
            for word in range(128)
        ]


def incidence_covers(space):
    incidence = [[w for w in space if w >> i & 1] for i in range(7)]

    def extend(need_two, unfilled, lower, chosen):
        if not unfilled:
            span = {0}
            for word in chosen:
                span |= {w ^ word for w in span}
            if span == set(space):
                yield tuple(chosen)
            return
        bit = unfilled & -unfilled
        for word in incidence[bit.bit_length() - 1]:
            if word < lower or word & ~unfilled:
                continue
            remaining = unfilled & ~(word & ~need_two)
            yield from extend(
                need_two & ~word, remaining, word if remaining & bit else 0,
                chosen + [word],
            )

    yield from extend(FULL, FULL, 0, [])


def intersection(rows):
    matrix = [[Q(x) for x in (*a, t)] for a, t in rows]
    for j in range(4):
        i = next((i for i in range(j, 4) if matrix[i][j]), None)
        if i is None:
            return None
        matrix[j], matrix[i] = matrix[i], matrix[j]
        pivot = matrix[j][j]
        matrix[j] = [v / pivot for v in matrix[j]]
        for i in range(4):
            if i != j and matrix[i][j]:
                coefficient = matrix[i][j]
                matrix[i] = [u - coefficient*v for u, v in zip(matrix[i], matrix[j])]
    return tuple(row[-1] for row in matrix)


def vertices(lo, hi):
    constraints = [
        ((-1, 0, 0, 0), -lo), ((1, 0, 0, 0), hi),
        ((-1, 1, 0, 0), 0), ((-1, -1, 0, 0), 0),
        ((0, 0, -1, 0), 0), ((0, 0, 0, -1), 0),
        ((-1, 0, 1, 0), 0), ((-1, 0, 0, 1), 0),
        ((0, 0, 1, 1), 1),
        ((0, 1, 1, 0), 1), ((0, -1, 1, 0), 1),
        ((0, 1, 0, 1), 1), ((0, -1, 0, 1), 1),
    ]
    result = set()
    for active in combinations(constraints, 4):
        point = intersection(active)
        if point is not None and all(
            sum(a*x for a, x in zip(normal, point)) <= cap
            for normal, cap in constraints
        ):
            result.add(point)
    return result


def total(point):
    # All coordinate shifts are expressed in units of one quarter.
    b, z, m, n = point
    profiles = (
        (2-b, b-2, -z), (2-b, b, -2-z),
        (-b, b-2, 2-z), (-b, b, -z),
    )
    value = 0
    for profile in profiles:
        high, low = max(profile), min(profile)
        diameter = max(high-low, high+n+1, m+1-low, m+n+1)
        value += max(0, diameter-1)
    return value


def check_four_heads():
    edges = [(0, 1), (0, 2), (1, 2), (0, 3), (1, 3), (2, 3)]
    tests = [tuple((-1)**((v&r).bit_count()) for v in range(1, 7)) for r in range(8)]
    best = 0
    for orientation in product((-1, 1), repeat=6):
        score = 0
        for x in product((-1, 1), repeat=4):
            contrast = [s*(x[i]-x[j])//2 for s, (i, j) in zip(orientation, edges)]
            score += max(sum(a*b for a,b in zip(contrast, test)) for test in tests)
        best = max(best, score)
    assert Q(best, 16) == Q(11, 4)


def check_triangle():
    check_four_heads()
    boundary = set()
    counts = []
    for lo, hi in ((0, Q(1, 2)), (Q(1, 2), 1)):
        region = vertices(lo, hi)
        counts.append(len(region))
        for point in region:
            b = point[0]
            assert total(point) <= 9 - min(2 * b, 2 - 2 * b)
            if b == 1 and total(point) == 9:
                boundary.add(point)
    assert counts == [9, 14]
    assert boundary == {(1, 0, 1, 0), (1, 0, 0, 1)}
    assert total((1, 0, Q(1, 2), Q(1, 2))) < 9
    print("Six perfect points: four-head ceiling 11/4.")
    print("Triangle split: 9 and 14 vertices, two equality vertices, strict midpoint.")


EDGES = ((1, 0), (2, 0), (3, 1), (3, 2), (1, 0), (3, 0), (2, 1))
WORDS = np.array(list(product((-1, 1), repeat=4)), dtype=np.int16)
CONTRASTS = np.array([(WORDS[:, i] - WORDS[:, j]) // 2 for i, j in EDGES]).T
PAYOFF = CONTRASTS @ WALSH[1:]
CHOICES = [tuple(np.flatnonzero(row == max(row))) for row in PAYOFF]
SIX = ((0, 1), (2, 3), (1, 3), (1, 4), (1, 5), (3, 5), (3, 4))
FIVE = ((0, 1), (0, 2), (1, 2), (1, 3), (1, 4), (2, 4), (2, 3))
MASKED_WALSH = WALSH.copy()
MASKED_WALSH[:, 7] *= -1


def word_data(edges, orientation):
    heads = max(max(e) for e in edges) + 1
    words = np.array(list(product((-1, 1), repeat=heads)), dtype=np.int16)
    contrasts = np.array([(words[:, i] - words[:, j]) // 2 for i, j in edges]).T
    contrasts *= orientation
    scores = contrasts @ WALSH[1:]
    choices = scores == scores.max(axis=1)[:, None]
    return words, contrasts, choices


def inclusive_catalogue():
    cuts = [sum((x < 0) << i for i, x in enumerate(WALSH[1:, r])) for r in range(1, 8)]
    distances = [min((w ^ int(c)).bit_count() for c in cuts) for w in range(128)]
    spaces = list(linear_spaces())
    assert len(spaces) == 29212
    remaining = {
        s for s in spaces if 4 * sum(distances[w] for w in s) <= 5 * len(s)
    }
    assert len(remaining) == 288
    moves = list(linear_permutations())
    representatives = []
    while remaining:
        rep = min(remaining)
        representatives.append(rep)
        for move in moves:
            remaining.discard(tuple(sorted(move[w] for w in rep)))
    assert len(representatives) == 12
    catalogue = []
    orientations = tuple(product((-1, 1), repeat=7))
    for rep in representatives:
        for cover in incidence_covers(rep):
            edges = tuple(tuple(i for i, w in enumerate(cover) if w >> v & 1) for v in range(7))
            words, contrasts, _ = word_data(edges, np.ones(7, dtype=np.int16))
            equality = set()
            for orientation in orientations:
                score = ((contrasts * orientation) @ WALSH[1:]).max(axis=1).sum()
                assert 8 * score <= 25 * len(words)
                if 8 * score == 25 * len(words):
                    equality.add(orientation)
            if equality:
                catalogue.append((cover, edges, equality))
    assert len(catalogue) == 13
    return catalogue


def moved_orientations(source, target):
    """Return all orientations of target equivalent to the oriented source graph."""
    heads = max(max(e) for e in source) + 1
    if heads != 1 + max(max(e) for e in target):
        return set()
    target_incidence = [
        tuple(v for v, e in enumerate(target, 1) if i in e) for i in range(heads)
    ]
    assert len(set(target_incidence)) == heads
    moved = set()
    for a, b, c in permutations(range(1, 8), 3):
        if a ^ b == c:
            continue
        move = (0, a, b, a ^ b, c, a ^ c, b ^ c, a ^ b ^ c)
        incidence = [
            tuple(sorted(move[v] for v, e in enumerate(source, 1) if i in e))
            for i in range(heads)
        ]
        if set(incidence) != set(target_incidence):
            continue
        perm = [target_incidence.index(s) for s in incidence]
        orientation = np.zeros(7, dtype=np.int16)
        for v, (i, j) in enumerate(source, 1):
            nv = move[v]
            orientation[nv - 1] = 1 if (perm[i], perm[j]) == target[nv - 1] else -1
        for r, sign in product(range(8), (-1, 1)):
            moved.add(tuple(orientation * sign * WALSH[1:, r]))
    return moved


def check_orbits(catalogue):
    counts = Counter()
    for cover, edges, equality in catalogue:
        if len(cover) == 6 or len(cover) == 5 and len(set(edges)) == 7:
            representative = SIX if len(cover) == 6 else FIVE
            source = tuple((j, i) for i, j in representative)
            assert moved_orientations(source, edges) == equality
            counts[len(cover)] += 1
        elif len(cover) == 4 and len(set(edges)) == 6:
            assert moved_orientations(EDGES, edges) == equality
            counts["K4"] += 1
        else:
            for orientation in equality:
                words, contrasts, choices = word_data(edges, orientation)
                allowed = np.where(choices, 0, -100)
                projected = [
                    (allowed + contrasts[:, v - 1, None] * WALSH[v]).max(axis=1).sum()
                    for v in range(1, 8)
                ]
                assert 8 * min(projected) <= len(words)
            counts["threshold"] += 1
    assert counts == {6: 4, 5: 4, "K4": 1, "threshold": 4}


def candidates(edges):
    heads = max(max(e) for e in edges) + 1
    original, _, choices = word_data(edges, -np.ones(7, dtype=np.int16))
    words = np.array(list(product((-1, 1), repeat=heads + 2)), dtype=np.int16)
    # Two outside bits appear last, so each head word has four consecutive copies.
    forbidden = np.where(np.repeat(choices, 4, axis=0), 0, -100).astype(np.int16)
    available = []
    for w in MASKED_WALSH:
        position = []
        for i, j in permutations(range(heads + 2), 2):
            score = (words[:, i, None] - words[:, j, None]) * w
            total = int((score + forbidden).max(axis=1).sum())
            assert total % 4 == 0
            position.append((total // 4, i, j, score))
        available.append(position)
    return len(original), forbidden, available


def check_five():
    size, forbidden, available = candidates(FIVE)
    maxima = [max(entry[0] for entry in p) for p in available]
    assert size == 32 and maxima == [24, 24, 28, 28, 32, 24, 28, 28]
    assert sum(maxima) == 216
    outside_losses = []
    options = []
    for maximum, position in zip(maxima, available):
        outside = max(n for n, i, j, score in position if max(i, j) >= 5)
        outside_losses.append(maximum - outside)
        assert all(maximum - n > 8 for n, i, j, score in position if min(i, j) >= 5)
        options.append([(maximum - n, score) for n, i, j, score in position if maximum - n <= 8])
    assert sum(sorted(outside_losses)[:3]) > 8
    leaves = 0
    highest = 0

    def visit(v, budget, score):
        nonlocal leaves, highest
        if v == 8:
            leaves += 1
            highest = max(highest, int(score.max(axis=1).sum()))
            return
        for loss, increment in options[v]:
            if loss <= budget:
                visit(v + 1, budget - loss, score + increment)

    visit(0, 8, forbidden)
    assert leaves == 91368 and highest == 784 < 4 * 208


def check_bucket(k):
    mixed = CHOICES[1:-1]
    forced = [x for x, choices in enumerate(mixed) if choices == (k,)]
    assert len(forced) == 3
    tied_with = next(x for x, c in enumerate(mixed) if k in c and len(c) == 2)
    tied_other = next(x for x, c in enumerate(mixed) if k not in c and len(c) == 2)
    other = next(r for r in mixed[tied_with] if r != k)
    r, s = mixed[tied_other]
    baseline = np.array([8 * WALSH[:, c[0]] for c in mixed], dtype=np.int16)
    count = 0
    highest = 0
    highest_mixed = 0
    # A batch runs all values of the four last variables for fixed z1,z2.
    tail = np.array(list(product(range(9), repeat=4)), dtype=np.int16)
    for first, second in product(range(9), repeat=2):
        third, z, u, eta = tail.T
        keep = (z + u <= 8) & (2 * (first + second + third) + z - u <= 24)
        if not keep.any():
            continue
        third, z, u, eta = tail[keep].T
        size = first + second + third + z
        count += len(z)
        m = np.broadcast_to(baseline, (len(z), 14, 8)).copy()
        for x, value in zip(forced, (first, second, third[:, None])):
            m[:, x] = (8 - 2 * value) * WALSH[:, k]
        m[:, tied_with] = (u - z)[:, None] * WALSH[:, k] + (8 - z - u)[:, None] * WALSH[:, other]
        m[:, tied_other] = eta[:, None] * WALSH[:, r] + (8 - eta)[:, None] * WALSH[:, s]
        head = WORDS[1:-1].T @ m
        capacity = 8 - np.abs(m)
        head_head = head.max(axis=1) - head.min(axis=1)
        head_out = np.abs(head).max(axis=1) + 16 + capacity.sum(axis=1)
        out_out = 16 + np.minimum(8, 2 * capacity).sum(axis=1)
        diameter = np.maximum.reduce((head_head, head_out, out_out))
        upper = np.maximum(diameter - 32, 0).sum(axis=1)
        highest = max(highest, int(max(upper + 2 * size)))
        if any(size > 0):
            highest_mixed = max(highest_mixed, int(max(upper[size > 0])))
    assert count == 154035
    assert highest == 576 and highest_mixed < 576
    return count, highest


def check_four_head_table():
    expected = [
        tuple(range(8)), (0,), (5,), (0,), (2,), (0, 2), (5,), (0,),
        (3,), (3,), (3, 5), (3,), (2,), (2,), (5,), tuple(range(8)),
    ]
    assert CHOICES == expected
    raw = []
    for i in range(7):
        value = sum(
            Q(int(CONTRASTS[x, i]) * sum(int(WALSH[i + 1, r]) for r in choices), 16 * len(choices))
            for x, choices in enumerate(CHOICES)
        )
        raw.append(value)
    assert raw == [Q(3, 8), Q(1, 2), Q(1, 2)] + [Q(7, 16)] * 4


def main():
    if not __debug__:
        raise RuntimeError("Run with Python assertions enabled.")
    check_triangle()
    check_orbits(inclusive_catalogue())
    print("29,212 subspaces; 288 at the inclusive cutoff; 12 orbits; 13 equality covers.")
    print("Equality covers: four six-head, four five-head, four threshold, one doubled K4.")
    size, _, available = candidates(SIX)
    caps = [max(entry[0] for entry in p) for p in available]
    assert size == 64 and caps == [40, 40, 52, 52, 64, 40, 52, 52]
    assert sum(max(x - size // 4, 0) for x in caps) == 264
    print("Six-head flip: paid sum at most 264/128.")
    check_five()
    print("Five-head flip: 91,368 joint candidates, numerator 784 below 832.")
    check_four_head_table()
    for bucket in (0, 2, 3, 5):
        count, highest = check_bucket(bucket)
        print(f"Four-head class {bucket}: {count:,} grid values, maximum {highest}/256.")
    print("All equality-face certificates passed.")


if __name__ == "__main__":
    main()
