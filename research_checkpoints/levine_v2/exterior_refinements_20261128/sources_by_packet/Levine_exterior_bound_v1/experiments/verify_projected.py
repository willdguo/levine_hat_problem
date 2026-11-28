"""Check mixed-word error prices for every triangle class and anchor normal."""

from fractions import Fraction
from itertools import product
from pathlib import Path
import json
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))

from verify_shapes import POSITIONS, WALSH, decode
from verify_triangle import HIGH, NORMALS, correct_frequency


HERE = Path(__file__).resolve().parent


def verify(rep, anchor, scale, normals):
    stars, edges = decode(rep['record'])
    head = sorted({i for v in HIGH for i in edges[v - 1]})
    assert len(head) == 3 and scale > 0 and scale % 4 == 0
    assert len(normals) == 15 and min(normals) >= 0
    assert 0 < 32 * sum(normals) <= 13 * scale
    weights = [sum(n for a, n in zip(POSITIONS, normals) if (v & a).bit_count() % 2)
               for v in POSITIONS]
    support = 0
    for x in product((-1, 1), repeat=len(stars)):
        directed = [(x[i] - x[j]) // 2 for i, j in edges]
        prescribed = correct_frequency(x[i] for i in head)
        scores = [sum(b * d * z for b, d, z in zip(weights, directed, row))
                  for row in WALSH]
        if prescribed is not None:
            for r in range(16):
                if r == (prescribed ^ anchor):
                    scores[r] += scale
                elif r != prescribed:
                    scores[r] += scale // 4
        support += max(scores)
    assert 4 * support <= 13 * sum(normals) * (1 << len(stars))
    return Fraction(sum(normals), scale)


def main():
    reps = json.loads((HERE / 'oriented_shapes.json').read_text())['representatives']
    rows = json.loads((HERE / 'projected_prices.json').read_text())
    pairs = [(j, a) for j, a, *_ in rows]
    assert len(pairs) == len(set(pairs)) == 132
    assert set(pairs) == {(j, a) for j in range(11) for a in NORMALS}
    slopes = {verify(reps[j], a, scale, normals) for j, a, scale, *normals in rows}
    assert slopes == {Fraction(23, 96), Fraction(13, 32)}
    print('132 projected-error certificates pass. The two slopes are 23/96 and 13/32.')


if __name__ == '__main__':
    main()
