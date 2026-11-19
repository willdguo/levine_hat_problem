"""Additional outside prices for the unique marked line when two exterior points are high."""
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import numpy as np

import r27_sparse_marked_line as marked

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT/'r28_flat_small_prices.json.gz'
PRICES = F(3, 8), F(1, 4)


def build(charts, marked_ids, source=SOURCE):
    with gzip.open(source, 'rt') as f:
        stored = json.load(f)
    tables = {}
    used = set()
    ids = list(map(int, marked_ids))
    assert len(ids) == 453
    for price in PRICES:
        flags = []
        for i in ids:
            key = f'2/{price.numerator}/{price.denominator}/{i}'
            used.add(key)
            planes = marked.local_planes(charts[i], 2*price, stored[key])
            assert planes
            flags.append(planes)
        data = np.zeros((len(flags), max(map(len, flags)), 4), dtype=np.int64)
        for k, row in enumerate(flags):
            data[k, :len(row)] = row
        tables[price] = data
    assert set(stored) == used
    return tables


@lru_cache(maxsize=1)
def source_tables():
    _, index, charts = marked.types_and_charts()
    return build(charts[2], index[2][17])


def bounds(tables, m, n, a, b, ul, ur):
    assert 0 <= m <= n <= marked.D and 0 <= a <= b <= marked.D and 0 <= ul <= ur <= b
    result = {}
    for price, rows in tables.items():
        assert int(np.abs(rows).max())*(marked.D+n+b+ur) < 2**62
        value = marked.D*rows[:, :, 0] + np.minimum(m*rows[:, :, 1], n*rows[:, :, 1])
        value += np.minimum(a*rows[:, :, 2], b*rows[:, :, 2])
        value += np.minimum(ul*rows[:, :, 3], ur*rows[:, :, 3])
        ordinary = max(0, F(int(value.max(axis=1).min()), marked.D*marked.UNIT))
        omitted = max(0, price*(F(3*m-b, marked.D)-F(17, 10)))
        result[2, price] = min(ordinary, omitted)
    return result
