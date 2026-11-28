"""Check which seven-position interiors can occur among the fourteen raw classes."""

from collections import Counter
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
PREVIOUS = (HERE.parents[3] / 'exterior_refinements_20261128' / 'sources_by_packet'
            / 'Levine_exterior_bound_v1' / 'experiments')
sys.path.insert(0, str(PREVIOUS))

from verify_shapes import POSITIONS, decode


def interior(edges, normal):
    return [(i, j) for v, (i, j) in zip(POSITIONS, edges)
            if (v & normal).bit_count() % 2 == 0]


def profile(edges):
    multiplicity = Counter(tuple(sorted(edge)) for edge in edges)
    degrees = Counter(i for edge in multiplicity for i in edge)
    return tuple(sorted(multiplicity.values())), tuple(sorted(degrees.values()))


def main():
    reps = json.loads((PREVIOUS / 'oriented_shapes.json').read_text())
    reps = reps['representatives']
    for rep in reps[:11]:
        _, edges = decode(rep['record'])
        for normal in set(POSITIONS) - {7, 8, 15}:
            assert profile(interior(edges, normal))[0] == (1, 2, 2, 2)
    _, book = decode(reps[13]['record'])
    centers = set(book[5])
    leaves = set(i for edge in book for i in edge) - centers
    assert len(centers) == 2 and len(leaves) == 7
    assert {tuple(sorted(edge)) for edge in book} == {
        tuple(sorted((i, j))) for i in centers for j in leaves} | {tuple(sorted(centers))}
    normals = {a for a in POSITIONS if not (a & 6).bit_count() % 2}
    assert list(map(int, (a in normals for a in POSITIONS))) == reps[13]['normals']
    types = Counter()
    for a in POSITIONS:
        edges = interior(book, a)
        multiplicities, degrees = profile(edges)
        assert multiplicities == (1,) * 7
        if a in normals:
            assert degrees == (2, 2, 2, 4, 4)
            assert {i for i, d in Counter(v for edge in edges for v in edge).items()
                    if d == 4} == centers
            assert all(len(centers.intersection(book[v - 1])) == 1 for v in POSITIONS
                       if (v & a).bit_count() % 2)
        types[degrees] += 1
    assert types == {(2, 2, 2, 4, 4): 7, (1,) * 7 + (7,): 1, (1,) * 7 + (3, 4): 7}
    for rep in reps[11:13]:
        _, edges = decode(rep['record'])
        for a in POSITIONS:
            multiplicities, degrees = profile(interior(edges, a))
            assert multiplicities != (1, 2, 2, 2)
            assert not (multiplicities == (1,) * 7 and degrees in types)
    print('The eleven triangle interiors, the two cycle classes and the book interiors are disjoint.')
    print('Seven of the fifteen book interiors retain both centers and exactly three leaves.')


if __name__ == '__main__':
    main()
