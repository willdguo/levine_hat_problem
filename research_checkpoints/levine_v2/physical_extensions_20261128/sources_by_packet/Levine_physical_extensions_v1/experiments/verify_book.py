"""Verify the book branch at the raw catalogue thresholds 647/200 and 323/100."""

from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations
from pathlib import Path
import json
import sys

PREVIOUS = (Path(__file__).resolve().parents[4] / "exterior_refinements_20261128"
            / "sources_by_packet" / "Levine_exterior_bound_v1" / "experiments")
sys.path.insert(0, str(PREVIOUS))
from verify_shapes import decode


EDGES = (
    (1, 2), (0, 3), (0, 4), (1, 3), (1, 4), (0, 1), (0, 2), (1, 5),
    (1, 6), (0, 7), (0, 8), (1, 7), (1, 8), (0, 5), (0, 6),
)
LEAF_INDICES = (1, 4, 5, 8, 9, 12, 13)
C = Fraction(727, 224)
MAX_DEFICIT = Fraction(1, 64)


def char(r, v):
    return 1 - 2 * ((r & v).bit_count() % 2)


def profiles():
    projected_losses = []
    support_sum = 0
    even = [r for r in range(16) if char(r, 6) == 1]
    sampled = Counter()
    for word in range(512):
        x = [2 * ((word >> i) & 1) - 1 for i in range(9)]
        scores = [sum(((x[i] - x[j]) // 2) * char(r, v)
                      for v, (i, j) in enumerate(EDGES, 1) if v != 6)
                  for r in range(16)]
        best = max(scores)
        support_sum += best
        projected_losses.append([best - max(scores[r:r+2]) for r in range(0, 16, 2)])
        if x[1] == 1 and x[2:].count(1) == 2:
            target = 0 if x[0] == 1 else 2
            assert scores[target] - max(scores[:target] + scores[target+1:]) >= 4
        for r in even:
            errors = [i for i, t in enumerate(LEAF_INDICES, 2) if x[i] != -char(r, t)]
            even_hubs = ((x[0], x[1]) == (1, -1) or
                         (r != 0 and (x[0], x[1]) == (-1, -1)) or
                         (r == 0 and (x[0], x[1]) == (1, 1)))
            if len(errors) <= 1 and even_hubs:
                assert scores[r] - max(scores[:r] + scores[r+1:]) >= 4
                for free in range(2, 9):
                    if not errors or errors == [free]:
                        sampled['even', r, free] += 1
            if len(errors) > 1 or x[1] != -1:
                continue
            if x[0] == 1 or r != 0:
                assert scores[r] - max(scores[:r] + scores[r+1:]) >= 4
            if x[0] == 1:
                if not errors:
                    assert scores[r] - max(scores[:r] + scores[r+1:]) >= 6
                    assert scores[r] - scores[r ^ 1] == 8
                sampled['radius', r] += 1
                for free in range(2, 9):
                    if not errors or errors == [free]:
                        sampled['omitted', r, free] += 1
            if r != 0:
                sampled['star', r] += 1
    assert Fraction(support_sum, 512) == Fraction(727, 128)
    for r in even:
        assert sampled['radius', r] == 8
        assert all(sampled['even', r, free] == 4 for free in range(2, 9))
        assert r == 0 or sampled['star', r] == 16
        assert all(sampled['omitted', r, leaf] == 2 for leaf in range(2, 9))
    return projected_losses


def check_matchings(loss):
    outside = (2, 4, 6, 8)
    table = Counter()
    least = [None] * 5
    for overlap in range(5):
        for slots in combinations(outside, overlap):
            for old in permutations(outside, overlap):
                mapping = dict(zip(slots, old))
                next_hat = 9
                for i in outside:
                    if i not in mapping:
                        mapping[i] = next_hat
                        next_hat += 1
                aligned = any(sum(mapping[i] == outside[k ^ shift] for k, i in enumerate(outside)) >= 3
                              for shift in range(4))
                cost = 0
                for word in range(1 << next_hat):
                    second = word & 511
                    for i in outside:
                        second &= ~(1 << i)
                        second |= ((word >> mapping[i]) & 1) << i
                    cost += min(x+y for x, y in zip(loss[word & 511], loss[second]))
                mean = Fraction(cost, 1 << next_hat)
                if aligned:
                    assert mean == 0
                else:
                    assert mean >= Fraction(7, 2) * MAX_DEFICIT
                    least[overlap] = mean if least[overlap] is None else min(least[overlap], mean)
                table[overlap, aligned] += 1
    assert [table[k, False] for k in range(5)] == [1, 16, 72, 80, 20]
    assert [table[k, True] for k in range(5)] == [0, 0, 0, 16, 4]
    assert least == [Fraction(99, 1024), Fraction(45, 512), Fraction(7, 128),
                     Fraction(1, 16), Fraction(1, 8)]


if __name__ == '__main__':
    representatives = json.loads((PREVIOUS / 'oriented_shapes.json').read_text())['representatives']
    assert tuple(decode(representatives[13]['record'])[1]) == EDGES
    check_matchings(profiles())
    assert Fraction(16, 3) * MAX_DEFICIT < Fraction(1, 6)
    assert MAX_DEFICIT < Fraction(1, 56)
    bounds = ((Fraction(647, 200), Fraction(579771, 1433600)),
              (Fraction(323, 100), Fraction(578903, 1433600)))
    for level, expected in bounds:
        assert (level + (C-level)/32)/8 == expected
        print(f'Exterior threshold {level}. Book branch upper bound {expected}.')
