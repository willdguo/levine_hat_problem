"""Check the common mixed-cell partition and the thirty cycle error certificates."""

from fractions import Fraction
from itertools import combinations, permutations, product
from pathlib import Path
import json
import sys

HERE = Path(__file__).resolve().parent
PREVIOUS = (HERE.parents[3] / 'exterior_refinements_20261128' / 'sources_by_packet'
            / 'Levine_exterior_bound_v1' / 'experiments')
sys.path.insert(0, str(PREVIOUS))

from cycle_loss import CHARTS, tie_table
from verify_shapes import POSITIONS, WALSH, decode


WORDS = tuple(product((-1, 1), repeat=5))


def selected_arc(word, table):
    falls = [i for i in range(5) if word[i] > word[(i + 1) % 5]]
    if not falls:
        return None
    return falls[0] if len(falls) == 1 else table[word]


def verify_chart(chart, anchor, scale, normals):
    order, labels, choices, _, edges = chart
    table = tie_table(choices)
    prescribed = {}
    support = 0
    assert len(normals) == 15 and min(normals) >= 0 and scale > 0
    weights = [sum(n for a, n in zip(POSITIONS, normals) if (a & v).bit_count() % 2)
               for v in POSITIONS]
    for x in WORDS:
        arc = selected_arc(tuple(x[i] for i in order), table)
        target = None if arc is None else labels[arc]
        prescribed[x] = target
        contrasts = [(x[i] - x[j]) // 2 for i, j in edges]
        scores = [sum(b * z * d for b, z, d in zip(weights, sign, contrasts)) for sign in WALSH]
        if target is not None:
            scores[target ^ anchor] += scale
        support += max(scores)
    slope = Fraction(sum(normals), scale)
    assert 4 * support <= len(WORDS) * 13 * sum(normals)
    assert 0 < slope <= Fraction(2, 3)

    differences = {i ^ j for i, j in combinations(labels, 2)}
    assert len(differences) == 10
    if anchor not in differences:
        assert slope <= Fraction(5, 18)

    fixed_hats = {i for v, edge in zip(POSITIONS, edges) if not (v & anchor).bit_count() % 2
                  for i in edge}
    assert len(fixed_hats) in (4, 5)
    if len(fixed_hats) == 5:
        return
    missing, = set(range(5)) - fixed_hats
    sensitive = 0
    for w in product((-1, 1), repeat=4):
        if min(w) == max(w):
            continue
        x = [0] * 5
        for i, z in zip(sorted(fixed_hats), w):
            x[i] = z
        x[missing] = -1
        first = prescribed[tuple(x)]
        x[missing] = 1
        second = prescribed[tuple(x)]
        if first ^ second not in (0, anchor):
            sensitive += 1
    assert sensitive in (3, 4)


def verify_unmerging():
    refinements = {}
    for order, _, choices, _, _ in CHARTS:
        table = tie_table(choices)
        for relabel in permutations(range(5)):
            for sign in (-1, 1):
                cells = [0] * 5
                for v, x in enumerate(WORDS):
                    word = tuple(sign * x[relabel[i]] for i in order)
                    arc = selected_arc(word, table)
                    if arc is not None:
                        cells[arc] |= 1 << v
                assert all(mask.bit_count() == 6 for mask in cells)
                full = tuple(sorted(cells))
                for i, j in combinations(range(5), 2):
                    merged = tuple(sorted([cells[i] | cells[j]]
                                          + [c for k, c in enumerate(cells) if k not in (i, j)]))
                    assert refinements.setdefault(merged, full) == full
    assert len(refinements) == 720


def main():
    reps = json.loads((PREVIOUS / 'oriented_shapes.json').read_text())['representatives']
    assert all(tuple(decode(rep['record'])[1]) == chart[-1]
               for rep, chart in zip(reps[11:13], CHARTS))
    rows = json.loads((HERE / 'cycle_prices.json').read_text())
    assert len(rows) == 30 and {(j, a) for j, a, *_ in rows} == {
        (j, a) for j in range(2) for a in POSITIONS}
    for j, a, scale, *normals in rows:
        verify_chart(CHARTS[j], a, scale, normals)
    verify_unmerging()
    print('30 cycle prices pass at slopes at most 2/3, or 5/18 for distinct projections.')
    print('All 720 merged arc partitions have a unique five-cell refinement.')


if __name__ == '__main__':
    main()
