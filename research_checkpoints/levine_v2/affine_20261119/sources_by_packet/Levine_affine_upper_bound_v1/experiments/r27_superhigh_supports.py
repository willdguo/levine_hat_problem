"""Exact marked exterior supports for the six structural charts and the extra three-high chart.

The two stored threshold signs are replayed symbolically, so each support is
valid for every anchor score, kernel average, and superhigh threshold.
"""
from functools import lru_cache
from fractions import Fraction as F
from itertools import product
from math import lcm
from pathlib import Path
import gzip
import json

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import lift, SIMPLEX
from r26_dense_conditional import constraints, parity_rows
from r26_dense_four_central import CRITICAL
from r26_inverse_overlap import canonical_space, permute_word

BASES = tuple(CRITICAL) + ((3, 9, 17, 2016),)
PAIRS = [(v, v + 1) for v in range(2, 16, 2)]
STORE = Path(__file__).with_suffix(".json.gz")
PRICES = (F(1, 4), F(1, 2))


@lru_cache(None)
def marked_orbits(basis):
    group = linear_group()
    group = group[(group[:, 1] == 1) & (group[:, 8:] >= 8).all(1)]
    assert len(group) == 192
    words = [lift(x) for x in basis] + [SIMPLEX[x] for x in (1, 2, 4, 8)]
    original = canonical_space(words)
    actions = set()
    for g in group:
        if canonical_space(permute_word(x, g) for x in words) == original:
            actions.add(tuple((int(g[8 + 2*i]) - 8) // 2 for i in range(4)))
    extra = basis == BASES[-1]
    if extra:
        actions = {g for g in actions if g[0] == 0}

    patterns = {}
    for pattern in product(range(3), repeat=4):
        marks = tuple(i for i, value in enumerate(pattern) if value)
        if len(marks) < 2 or (extra and marks != (1, 2, 3)):
            continue
        if min(tuple(pattern[j] for j in g) for g in actions) == pattern:
            patterns[pattern] = len(marks), pattern.count(2)
    return patterns


def chart_constraints(pattern, price):
    units = np.eye(15, dtype=np.int64)
    selected = [j + 3 for j, value in enumerate(pattern) if value]
    declarations, rhs = constraints(1, PAIRS, selected)
    signs = [1 if pattern[j - 3] == 1 else -1 for j in selected]
    added = [sign * (units[PAIRS[j][0]-1] + units[PAIRS[j][1]-1])
             for j, sign in zip(selected, signs)]
    kernel = np.r_[0, np.ones(6, dtype=int), np.zeros(8, dtype=int)]
    normals = np.vstack((declarations, added, -kernel))
    anchor = np.zeros(len(normals), dtype=int)
    anchor[15:17] = -1, 1
    threshold = np.zeros_like(anchor)
    threshold[24:24+len(added)] = [2*s for s in signs]
    lower_kernel = np.zeros_like(anchor)
    lower_kernel[-1] = -6
    constants = np.array([*map(int, rhs), *([0] * (len(added)+1))])
    objective = [F(0)] * 7
    for mark in pattern:
        objective.extend([F(1,8) + (price/2 if mark == 0 else 0)] * 2)
    return normals, constants, anchor, threshold, lower_kernel, np.array(objective, dtype=object)


@lru_cache(None)
def supports():
    bank = json.loads(gzip.decompress(STORE.read_bytes()))
    out = {}
    used = set()
    for i, basis in enumerate(BASES):
        words = parity_rows(basis)
        patterns = marked_orbits(basis)
        for pattern, (k, j) in patterns.items():
            for price in PRICES:
                normals, const, anch, threshold, kernel, obj = chart_constraints(pattern, price)
                key = str((basis, pattern, str(price)))
                used.add(key)
                lines = set()
                for sparse in bank[key]:
                    assert all(0 <= int(h) < len(const) for h in sparse)
                    dual = np.array([F(sparse.get(str(h), 0)) for h in range(len(const))], object)
                    assert all(x >= 0 for x in dual)
                    residual = obj - dual @ normals
                    den = lcm(*(x.denominator for x in residual))
                    costs = np.array([int(x*den) for x in residual], np.int64)
                    assert sum(abs(int(x)) for x in costs) * len(words) < 2**62
                    response = F(int((words @ costs).max(1).sum()), len(words)*den)
                    lines.add(((response + dual@const - price*(4-k))/2,
                               (dual@anch + price*(4-k)/2)/2,
                               (dual@kernel + 1)/2, (dual@threshold)/2))
                assert lines
                out.setdefault((i, k, j, price), []).append(tuple(sorted(lines)))
    assert used == set(bank) and len(used) == 248
    assert [len(marked_orbits(b)) for b in BASES] == [18, 24, 18, 18, 24, 18, 4]
    return out


@lru_cache(16384)
def prepared(m, n, threshold, tilt, price, chart, k, j):
    scale = 1 << 28
    result = []
    for lines in supports()[chart, k, j, price]:
        records = []
        for intercept, anchor, kernel, cut in lines:
            anchor = (1-2*tilt)*anchor + tilt/4
            kernel = (1-2*tilt)*kernel + tilt
            value = (1-2*tilt)*(intercept+cut*threshold)+tilt/2+max(anchor*m, anchor*n)
            # Kernel bins may go down to -7. Account for rounding the slope up.
            offset = -((-value*scale)//1)+7
            slope = -((-kernel*scale)//1)
            records.append((offset, max(0, slope), min(0, slope)))
        assert max(abs(int(v)) for row in records for v in row)*3*7*(1 << 16) < 2**62
        result.append(np.array(records, np.int64))
    return result


@lru_cache(131072)
def caps(m, n, threshold, lo, hi, tilt, price, k, types):
    scale = 1 << 16
    lower = (lo*scale)//1
    upper = -((-hi*scale)//1)
    assert -7*scale <= lower <= upper <= scale
    selected = [i for i, b in enumerate(BASES[:-1]) if CRITICAL[b] in types]

    def bound(chart, j):
        records = prepared(m, n, threshold, tilt, price, chart, k, j)
        value = max(int((r[:,0]*scale + r[:,1]*upper + r[:,2]*lower).min()) for r in records)
        return F(value, scale*(1 << 28))

    structural = [max((bound(i, j) for i in selected), default=F(-2)) for j in range(k+1)]
    extra = [bound(6, j) for j in range(k+1)] if k == 3 and 3855 in types else None
    return structural, extra


if __name__ == "__main__":
    print("Verified structural and exceptional marked supports:", len(supports()))
