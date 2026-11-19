"""Check the finite cut counts used by the four-hat reciprocity lemma."""
from itertools import combinations, permutations

# Two additional independent hats suffice for any single unprescribed edge.
EDGES = tuple((1 << i) | (1 << j) for i, j in combinations(range(6), 2))
CROSS = (5, 9, 6, 10)
INPUTS = tuple(range(64))


def cut(edge, point):
    return (edge & point).bit_count() % 2


def minority(x):
    four = x & 15
    isolated = four if four.bit_count() == 1 else 15 ^ four
    return isolated.bit_length() - 1


def verify():
    exterior = [x for x in INPUTS if cut(15, x)]
    kernel = [x for x in INPUTS if not cut(15, x)]
    active = {y for y in INPUTS if cut(3, y) or cut(12, y)}
    inactive = set(INPUTS) - active
    assert len(active) == 48 and len(exterior) == len(kernel) == 32
    for trial in permutations(CROSS):
        prescribed = {}
        for y in active:
            chosen = [r for r in EDGES if
                      all(cut(r, x) == cut(trial[minority(x)], y) for x in exterior)]
            assert len(chosen) == 1
            predicted = chosen[0]
            prescribed[y] = predicted
            for r in EDGES:
                if r != predicted:
                    assert sum(cut(predicted, x)*(1-cut(r, x)) for x in exterior) >= 8
                    assert sum(cut(r, x)*(1-cut(predicted, x)) for x in kernel) <= 8
        baseline = 0
        reverse = {x: trial[minority(x)] for x in exterior}
        bad = []
        for x in kernel:
            matches = [s for s in (0, 3, 12, 15) if
                       all(cut(s, y) == (cut(prescribed[y], x) if y in active else 0)
                           for y in INPUTS)]
            assert len(matches) == 1
            s = matches[0]
            if s in (3, 12):
                reverse[x] = s
            else:
                bad.append(x)
            counts = [sum(cut(b, y) * (cut(s, y) + (y in inactive))
                          for y in INPUTS) for b in EDGES]
            baseline += max(counts)
        assert baseline * 8 == 3 * len(kernel) * len(INPUTS)
        assert len(bad) == 16 and 0 in bad
        assert all((x ^ z) in bad for x in bad for z in bad)
        assert len({tuple(int(cut(1 << j, x)) for x in bad) for j in range(4)}) == 2
        common = [(x, y) for x in reverse for y in active]
        assert all(cut(reverse[x], y) == cut(prescribed[y], x) for x, y in common)
        assert sum(cut(reverse[x], y) for x, y in common) * 64 == 20 * 64**2
        for side, region, edges in [(bad, active, prescribed), (inactive, reverse, reverse)]:
            total = sum(max(sum(cut(edges[y], x)*cut(b, y) for y in region)
                            for b in EDGES) for x in side)
            assert total * 64 == 2 * 64**2
    for trial_edge in CROSS:
        for b in EDGES:
            assert sum(cut(b, y) != cut(trial_edge, y) for y in inactive) <= 8
    return 24


if __name__ == '__main__':
    print('Verified four-hat correspondences', verify())
