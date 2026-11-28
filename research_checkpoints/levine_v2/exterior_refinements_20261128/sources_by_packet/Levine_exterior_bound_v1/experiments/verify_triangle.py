"""Check a common integer stability certificate for the eleven triangle charts."""

from collections import Counter
from itertools import product
from pathlib import Path
import json
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from cycle_loss import CHARTS, main as verify_cycles
from verify_shapes import EXTERIORS, POSITIONS, WALSH, decode


NORMALS = set(POSITIONS) - {7, 8, 15}
HIGH = set(POSITIONS) - {3, 5, 6}


def correct_frequency(sig):
    x, y, z = sig
    if x > z:
        return 0
    if y > x:
        return 7
    if z > y:
        return 8
    return None


def verify(rep):
    stars, edges = decode(rep['record'])
    multiplicities = Counter(tuple(sorted(edge)) for edge in edges)
    triangle_edges = [edge for edge, count in multiplicities.items() if count == 4]
    head = sorted({i for edge in triangle_edges for i in edge})
    assert len(triangle_edges) == len(head) == 3
    assert {v for v, edge in zip(POSITIONS, edges)
            if tuple(sorted(edge)) in triangle_edges} == HIGH
    zero_space = {0, 3, 5, 6}
    for edge in triangle_edges:
        group = {v for v, oriented in zip(POSITIONS, edges) if tuple(sorted(oriented)) == edge}
        representative = min(group)
        assert {v ^ representative for v in group} == zero_space
    weights = [sum((a & v).bit_count() % 2 for a in NORMALS) for v in POSITIONS]

    support = 0
    gaps = []
    ideal = [0] * 15
    for x in product((-1, 1), repeat=len(stars)):
        contrasts = [(x[i] - x[j]) // 2 for i, j in edges]
        scores = [sum(w * c * s for w, c, s in zip(weights, contrasts, signs))
                  for signs in WALSH]
        support += max(scores)
        chosen = correct_frequency(x[i] for i in head)
        if chosen is None:
            assert all(contrasts[v - 1] == 0 for v in HIGH)
            continue
        gaps.append(scores[chosen] - max(scores[:chosen] + scores[chosen + 1:]))
        for v in HIGH:
            ideal[v - 1] += contrasts[v - 1] * WALSH[chosen][v - 1]
    word_count = 1 << len(stars)
    assert support == 39 * word_count
    assert min(gaps) >= 16
    assert all(ideal[v - 1] == word_count // 2 for v in HIGH)
    return min(gaps)


def main():
    data = json.loads(Path(__file__).with_name('oriented_shapes.json').read_text())
    minima = [verify(rep) for rep in data['representatives'][:11]]
    assert min(sum(index + 1 in HIGH for index in H) for H in EXTERIORS) == 6
    print(f'Twelve common normals give support 39. The eleven mixed-word gaps are {minima}.')

    for chart, rep in zip(CHARTS, data['representatives'][11:13]):
        assert tuple(decode(rep['record'])[1]) == chart[-1]
    verify_cycles()
    print('Both five-cycle losses use exactly the oriented edges in the catalogue.')


if __name__ == '__main__':
    main()
