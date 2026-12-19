"""Four-dimensional graphic filter for Levine.LocalDoubleFull.

The address order agrees with star_walsh.frequencies(4, [1, 2, 4, 8]).
The first normal uses the low four address bits. Lean checks the chart
columns and the entire filter before accepting a coverage claim.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from pathlib import Path
import re

import numpy as np

from bundle_walsh import route


def columns(words):
    """The four quotient coefficients of each incidence functional."""
    assert len(words) == 256
    return [sum(((int(words[16 << j]) >> e) & 1) << j for j in range(4))
            for e in range(15)]


def table(words):
    """A LocalDoubleCut.Full.Table 4 16 in coordinate basis order."""
    routes = [route(4, [j for j in range(4) if (s >> j) & 1]) for s in range(1, 16)]
    return "⟨!" + str(columns(words)) + ", ![\n  " + ",\n  ".join(routes) + "]⟩"


@lru_cache(None)
def roster():
    """Maximal support masks, including the zero column for the roster proof."""
    entries = set()
    for a, b, c, d in combinations(range(1, 16), 4):
        mask = sum(1 << x for x in {0, a, b, c, d, a^b, a^c, a^d, b^c, b^d, c^d})
        if mask.bit_count() in (8, 11):
            entries.add(mask)
    return sorted(entries)


@lru_cache(None)
def possible():
    # Every column must lie among the pairwise differences of five
    # labels including zero. An unused label can be chosen arbitrarily.
    masks = np.arange(65536, dtype=np.int32)
    accepted = np.zeros(65536, dtype=bool)
    for entry in roster():
        accepted |= (masks & (entry - 1)) == masks
    return accepted


def permitted(words, freqs):
    """Boolean mask for all assignments of four independent normals."""
    assert len(freqs) == 16
    occupancy = np.zeros(freqs.shape[1], dtype=np.int32)
    for s, col in enumerate(columns(words), 1):
        assert np.all((freqs[s] & 15) == s)
        occupancy |= 1 << (col ^ (freqs[s] >> 4))
    return possible()[occupancy]

def verify_roster():
    """Reconstruct the packed roster and the two hint arrays used in Lean."""
    masks = roster()
    columns = {sum(1 << x for x in {0, a, b, c, d, a^b, a^c, a^d, b^c, b^d, c^d})
               for a, b, c, d in combinations_with_replacement(range(16), 4)}
    assert len(masks) == 183 and len(columns) == 339
    groups = {j: [m for m in columns if m % 67 == j] for j in range(67)}
    shifts, hints = {}, {}
    for j, group in sorted(groups.items(), key=lambda item: -len(item[1])):
        for offset in range(419):
            keys = {(m + offset) % 419: m for m in group}
            if len(keys) == len(group) and not keys.keys() & hints.keys():
                shifts[j] = offset
                for key, m in keys.items():
                    hints[key] = next(i for i, q in enumerate(masks) if m & q == m)
                break
        else:
            raise ValueError(f"no disjoint placement for bucket {j}")
    values = [sum(m << (16*i) for i, m in enumerate(masks)),
              sum(x << (10*i) for i, x in shifts.items()),
              sum(x << (8*i) for i, x in hints.items())]
    source = Path(__file__).resolve().parent.parent / "Levine/LocalDoubleFullRoster.lean"
    assert [int(v, 16) for v in re.findall(r"0x[0-9a-f]+", source.read_text())] == values


if __name__ == "__main__":
    verify_roster()
    print("Verified all 339 column masks against the packed 183-entry roster.")
