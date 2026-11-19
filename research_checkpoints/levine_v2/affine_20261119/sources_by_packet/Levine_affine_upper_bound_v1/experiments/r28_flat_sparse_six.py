"""Replay the maximal two-high line bound S <= 313/500 in the sparse alternative."""
import gzip
import json
from pathlib import Path

import r27_sparse_marked_line as marked
import r28_flat_small_prices as smaller
import r28_flat_typed_line as line


STORE = Path(__file__).with_suffix('.json.gz')
CUTS = (7140, 7500, 8000, 9120, 10000)


def verify(profiles, prices=None):
    with gzip.open(STORE, 'rt') as file:
        intervals = json.load(file)
    expected = {(left, right, '313/500', 0, 40, 0)
                for left, right in zip(CUTS, CUTS[1:])}
    split = (8000, 9120, '313/500', 35, 40, 0)
    supplied = {tuple(region) for region, _ in intervals}
    if split in supplied:
        expected.remove((8000, 9120, '313/500', 0, 40, 0))
        expected.update({(8000, 9120, '313/500', 0, 35, 0), split})
        if prices is None:
            prices = smaller.source_tables()
    assert len(intervals) == len(expected) and supplied == expected
    total = 0
    for region, witnesses in intervals:
        count = line.verify_region(profiles, region, witnesses,
                                   small_prices=prices if tuple(region) == split else None)
        print('Verified sparse interval', region[:2], 'in', count, 'rational leaves.', flush=True)
        total += count
    return total


if __name__ == '__main__':
    print('Verified sparse score <= 313/500 above 357/500 in',
          verify(marked.Profiles()), 'rational leaves.')
