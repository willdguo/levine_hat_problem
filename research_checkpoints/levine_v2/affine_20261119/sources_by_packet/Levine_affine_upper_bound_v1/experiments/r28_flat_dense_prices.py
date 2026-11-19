"""Replay dense maximum-line rectangles with quarter and three-eighths prices."""
import gzip
import json
from fractions import Fraction as F
from pathlib import Path

import r27_sparse_marked_line as marked
import r28_flat_small_prices as prices
import r28_flat_typed_line as line

STORE = Path(__file__).with_suffix('.json.gz')


def verify(profiles, tables):
    with gzip.open(STORE, 'rt') as file:
        regions = json.load(file)
    completed = []
    for region, witnesses in regions:
        assert region[-1] == 1
        count = line.verify_region(profiles, region, witnesses, small_prices=tables)
        print('Verified dense price rectangle', region, 'in', count, 'leaves.', flush=True)
        completed.append(tuple(region))
    assert set(completed) == {
        (7490, 7500, '63/100', 63, 64, 1),
        (7350, 7500, '1257/2000', 32, 52, 1),
        (7350, 7500, '1257/2000', 52, 54, 1),
        (7500, 7800, '63/100', 44, 47, 1),
    } and len(completed) == 4
    return completed


if __name__ == '__main__':
    verify(marked.Profiles(), prices.source_tables())
