"""Check the 14 chart shapes, their minimax values, and optional full catalogue output."""

from array import array
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import product
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
POSITIONS = range(1, 16)
WALSH = [[1 - 2 * ((v & r).bit_count() % 2) for v in POSITIONS] for r in range(16)]
EXTERIORS = [[v for v in range(15) if row[v] < 0] for row in WALSH[1:]]


def span(basis):
    words = [0]
    for row in basis:
        words += [word ^ row for word in words]
    return words


def linear_changes():
    changes = []
    for a, b, c, d in product(POSITIONS, repeat=4):
        words = span((a, b, c, d))
        if len(set(words)) == 16:
            changes.append(tuple(1 << (v - 1) for v in words[1:]))
    assert len(changes) == 20160
    return changes


def orientation_classes():
    simplex = [sum((value < 0) << i for i, value in enumerate(row)) for row in WALSH]
    masks = simplex + [32767 ^ word for word in simplex]
    return [min(word ^ mask for mask in masks) for word in range(32768)]


CHANGES = linear_changes()
GAUGE = orientation_classes()


@lru_cache(None)
def moved(row):
    if row == 0:
        return array('H', [0]) * len(CHANGES)
    bit = row & -row
    column = bit.bit_length() - 1
    return array('H', (v | change[column] for v, change in zip(moved(row ^ bit), CHANGES)))


@lru_cache(None)
def unsigned_minimum(stars):
    rows = [moved(star) for star in stars]
    best = None
    winners = []
    for index, permuted in enumerate(zip(*rows)):
        key = tuple(sorted(permuted))
        if best is None or key < best:
            best = key
            winners = []
        if key == best:
            winners.append((index, permuted))
    return best, winners


def decode(record):
    orientation, raw, half, *stars = map(int, record.split())
    # Nonpivots for high-pivot elimination of the Walsh rows and the full mask.
    free = [11, 9, 8, 7, 5, 4, 3, 2, 1, 0]
    mask = sum(((orientation >> j) & 1) << position for j, position in enumerate(free))
    edges = []
    for v in range(15):
        i, k = [i for i, star in enumerate(stars) if (star >> v) & 1]
        edges.append((k, i) if (mask >> v) & 1 else (i, k))
    assert 2 * half == 1 << len(stars)
    return tuple(stars), edges


def canonical(record):
    stars, edges = decode(record)
    best, images = unsigned_minimum(stars)
    # Identical vertex stars are the interchangeable ends of a whole component.
    swaps = span([b for a, b in zip(best, best[1:]) if a == b])
    smallest = 32768
    for index, rows in images:
        positions = CHANGES[index]
        signs = sum(positions[j] for j, (i, k) in enumerate(edges) if (rows[i], i) > (rows[k], k))
        smallest = min(smallest, *(GAUGE[signs ^ swap] for swap in swaps))
    return best, smallest


def check_value(representative):
    stars, edges = decode(representative['record'])
    value = Fraction(*representative['value'])
    normals = representative['normals']
    assert min(normals) >= 0 and sum(normals) > 0
    weights = [sum(n for n, H in zip(normals, EXTERIORS) if j in H) for j in range(15)]
    X = list(product((-1, 1), repeat=len(stars)))
    rows = [[(x[a] - x[b]) // 2 for a, b in edges] for x in X]
    upper = sum(max(sum(w * s * a for w, s, a in zip(weights, char, row))
                    for char in WALSH) for row in rows)
    assert Fraction(upper, len(X) * sum(normals)) == value
    column_sums = [0] * 15
    total = 0
    for mass, frequencies in representative['kernels']:
        assert mass > 0 and len(frequencies) == len(X)
        total += mass
        for word, row in zip(frequencies, rows):
            decoder = WALSH[int(word, 16)]
            for j in range(15):
                column_sums[j] += mass * row[j] * decoder[j]
    lower = min(sum(column_sums[j] for j in H) for H in EXTERIORS)
    assert Fraction(lower, len(X) * total) == value


def main():
    data = json.loads((HERE / 'oriented_shapes.json').read_text())
    reps = data['representatives']
    classes = [canonical(rep['record']) for rep in reps]
    assert len(set(classes)) == len(classes) == 14
    for record, index in data['records']:
        assert canonical(record) == classes[index]
    for rep in reps:
        check_value(rep)
    assert [r['value'] for r in reps] == [[13, 4]] * 13 + [[727, 224]]
    if len(sys.argv) > 1:
        observed = []
        for path in map(Path, sys.argv[1:]):
            observed.extend(line.strip() for line in path.read_text().splitlines() if line.strip())
        assert Counter(observed) == Counter(record for record, _ in data['records'])
    print('107 records in 14 oriented classes. Thirteen have value 13/4, one has value 727/224.')


if __name__ == '__main__':
    main()
