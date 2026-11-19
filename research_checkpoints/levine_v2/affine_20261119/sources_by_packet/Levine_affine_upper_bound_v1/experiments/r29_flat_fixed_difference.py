"""Mark the two kernel positions in the complement of a fixed two-high line."""
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import numpy as np

import r27_sparse_marked_line as marked

STORE = Path(__file__).with_suffix('.json.gz')
D, W = marked.D, marked.W
PRICES = ((F(3, 2), F(1)), (F(2), F(1)), (F(3, 2), F(1, 2)))


def admissible_normals(chart):
    _, anchor, pairs, high, inside = chart
    for normal in range(1, 16):
        parity = lambda x: (normal & x).bit_count() % 2
        if parity(anchor) or any(not parity(pairs[k][0]) for k in high):
            continue
        inner = tuple(k for k in range(7) if k not in inside and not parity(pairs[k][0]))
        assert len(inner) == 2 and all(k not in high for k in inner)
        yield normal, inner


class Profiles:
    def __init__(self, source=None, path=STORE, charts_and_index=None):
        self.source = marked.Profiles() if source is None else source
        if charts_and_index is None:
            _, index, charts = marked.types_and_charts()
        else:
            charts, index = charts_and_index
        with gzip.open(path, 'rt') as file:
            records = json.load(file)
        self.parts = {}
        used = set()
        for j in range(3):
            flags = [(int(i), normal, inner) for i in index[j][17]
                     for normal, inner in admissible_normals(charts[j][i])]
            slots = np.array([i for i, _, _ in flags], dtype=int)
            assert len(slots) > 0
            for gamma, price in PRICES:
                rows, indices = [], []
                for slot, (i, normal, inner) in enumerate(flags):
                    key = f'{j}:{gamma}:{price}:{i}:{normal}'
                    if key not in records:
                        continue
                    used.add(key)
                    planes = marked.local_planes(charts[j][i], 2*price, records[key],
                                                 kernel_pairs=inner, kernel_price=gamma)
                    indices.extend([slot]*len(planes))
                    rows.extend(planes)
                self.parts[j, gamma, price] = (slots, np.asarray(indices, dtype=int),
                                               np.asarray(rows, dtype=np.int64).reshape(-1, 4))
        assert used == set(records)

    @lru_cache(1024)
    def bounds(self, m, n, a, b, ul, ur):
        assert 0 <= m <= n <= D and 0 <= a <= b <= D and 0 <= ul <= ur <= b
        source = self.source
        regular = {}
        for key, old in source.before_split(m, n, a, b).items():
            indices, rows = source.extra[key]
            assert 8*(D+n+b+ur)*int(np.abs(rows).max()) < 2**62
            values = (D*rows[:, 0] + np.minimum(m*rows[:, 1], n*rows[:, 1])
                      + np.minimum(a*rows[:, 2], b*rows[:, 2])
                      + np.minimum(ul*rows[:, 3], ur*rows[:, 3]))
            scores = old.copy()
            np.maximum.at(scores, indices, 8*values)
            if b < m-D//2:
                scores[source.pack[key][1]] = 2**62
            regular[key] = scores
        result = {}
        for (j, gamma, price), (slots, indices, rows) in self.parts.items():
            # The old price remains valid after increasing the cost of two low deficits.
            base = regular[j, price]
            scores = base[slots]
            if len(indices):
                assert 8*(D+n+b+ur)*int(np.abs(rows).max()) < 2**62
                values = (D*rows[:, 0] + np.minimum(m*rows[:, 1], n*rows[:, 1])
                          + np.minimum(a*rows[:, 2], b*rows[:, 2])
                          + np.minimum(ul*rows[:, 3], ur*rows[:, 3]))
                np.maximum.at(scores, indices, 8*values)
            result[j, gamma, price] = F(min(int(base[-1]), int(scores.min())), 8*D*marked.UNIT)
        return result


def append_rows(rows, rhs, bounds, m, n, w, v, target):
    """Add the common kernel-deficit rows to the 23-variable affine-line program."""
    assert 2*m*m >= D*D and W//4 <= w <= v <= W//2 and target >= F(5, 8)
    lo = F(w, W)
    ml, mr = F(m, D), F(n, D)
    for gamma, price in PRICES:
        row = [0]*23
        for j in range(3):
            row[14+j], row[17+j], row[20+j] = bounds[j, gamma, price], -price, -1
        # R <= 2(d+u-2S), where u=(M+d)/2 and E sum(H+L)=7(d+w(M-d)-S).
        # Keep S in the first copy, and use the premise S>target in the second.
        strengthened = row.copy()
        for i in range(5, 14):
            strengthened[i] -= 4*(gamma-1)/7
        rows.append(strengthened)
        rhs.append(2*(gamma-1)*(3*ml/2-1)*(F(1, 2)-2*lo))
        rows.append(row)
        rhs.append(2*(gamma-1)*(F(3, 2)-ml/4-2*target))
