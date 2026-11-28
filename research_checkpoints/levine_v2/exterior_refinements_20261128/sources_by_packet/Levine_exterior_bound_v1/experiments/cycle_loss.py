"""Exact decoder losses for two fifteen-edge charts attaining 13/4."""

from itertools import product


CHARTS = (
    ((0, 4, 2, 3, 1), (0, 12, 5, 15, 1), (2, 4), (2, 6, 7, 8, 11),
     ((0, 2), (1, 3), (0, 1), (1, 4), (2, 4), (3, 4), (2, 3), (1, 3),
      (0, 4), (2, 4), (0, 4), (3, 2), (0, 3), (1, 2), (0, 1))),
    ((0, 4, 1, 3, 2), (0, 12, 6, 8, 1), (4, 4), (1, 9, 10, 12, 14),
     ((0, 2), (3, 1), (0, 1), (3, 4), (3, 4), (1, 4), (1, 2), (2, 4),
      (0, 3), (2, 4), (0, 4), (2, 1), (0, 1), (2, 3), (0, 3))),
)


def tie_table(choices):
    table = {}
    for word, index in zip(((-1, -1, 1, -1, 1), (-1, 1, -1, 1, 1)), choices):
        for k in range(5):
            table[word[k:] + word[:k]] = (index - k) % 5
    return table


def main():
    for order, labels, choices, normals, edges in CHARTS:
        table = tie_table(choices)
        weights = [sum((a & v).bit_count() % 2 for a in normals) for v in range(1, 16)]
        total = 0
        least_gap = 1000
        for x in product((-1, 1), repeat=5):
            scores = [sum(w * ((x[i] - x[j]) // 2) * (-1)**((r & v).bit_count())
                          for v, ((i, j), w) in enumerate(zip(edges, weights), 1))
                      for r in range(16)]
            total += max(scores)
            if len(set(x)) == 1:
                assert set(scores) == {0}
                continue
            word = tuple(x[i] for i in order)
            falls = [i for i in range(5) if word[i] > word[(i + 1) % 5]]
            selected = falls[0] if len(falls) == 1 else table[word]
            r = labels[selected]
            assert scores[r] == max(scores)
            least_gap = min(least_gap, scores[r] - max(scores[:r] + scores[r + 1:]))
        assert total == 520 and least_gap == 4
        print('Five exterior normals give support 65/4 and a minimum mixed-word gap of four.')


if __name__ == '__main__':
    main()
