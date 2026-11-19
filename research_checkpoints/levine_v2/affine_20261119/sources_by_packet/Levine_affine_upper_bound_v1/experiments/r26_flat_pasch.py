"""Exact shared-palette bounds for four marked kernel lines covering seven points."""

from fractions import Fraction as F
from itertools import combinations, permutations, product
from math import lcm
from pathlib import Path
import gzip
import json

import numpy as np
from r24_flat_verify import SIMPLEX, lift
from r26_flat_kernel_seven import all_checks, positions_word, syndrome_constraint

CERT = Path(__file__).with_name('r26_flat_pasch_duals.json.gz')
COLORS = (1, 2, 4, 7)
LINES = [(a, b, a^b) for a in range(1, 8) for b in range(a+1, 8) if a^b > b]
MARK = (0, 1, 2, 3)


def geometric_cases():
    index = {frozenset(line): i for i, line in enumerate(LINES)}
    orbit = set()
    stabilizer = []
    for a, b, c in permutations(range(1, 8), 3):
        if a^b == c:
            continue
        g = [((a if x&1 else 0) ^ (b if x&2 else 0) ^ (c if x&4 else 0)) for x in range(8)]
        img = tuple(sorted(index[frozenset(g[h] for h in LINES[i])] for i in MARK))
        orbit.add(img)
        if img == MARK:
            stabilizer.append(g)
    full = {t for t in combinations(range(7), 4) if len(set().union(*(LINES[i] for i in t))) == 7}
    assert orbit == full and len(full) == 28

    def normalized(colors):
        names = {0: 0}
        for c in colors:
            if c not in names:
                names[c] = COLORS[len(names)-1]
        return tuple(names[c] for c in colors)

    seen = set()
    for other in product(COLORS, repeat=4):
        colors = (0, *COLORS[:3], *other)
        if any(len({colors[h] for h in LINES[i]}) < 3 for i in MARK):
            continue
        if normalized(colors) not in seen:
            seen.update(normalized([colors[h] for h in g]) for g in stabilizer)
            yield colors


def allowed_spaces():
    mismatch = [syndrome_constraint(positions_word((1, 2*h, 2*h+1))) for h in range(1, 8)]
    triangles = [[syndrome_constraint(w) for w in L] for L in all_checks()[0]]
    candidates = range(2048)
    for colors in geometric_cases():
        equations = []
        for bits in range(1, 128):
            c = word = 0
            for j in range(7):
                if bits>>j & 1:
                    c ^= colors[j+1]
                    word ^= mismatch[j]
            if c == 0:
                equations.append(word)
        compatible = [x for x in candidates if all((x&w).bit_count()%2 == 0 for w in equations)]
        for selection in product(range(4), repeat=4):
            eq = [triangles[i][j] for i, j in zip(MARK, selection)]
            space = [x for x in compatible if all((x&w).bit_count()%2 == 0 for w in eq)]
            # Each actual syndrome space has dimension at least three from
            # the independent mismatches on the first marked plane.
            assert len(space) == 8
            yield space


def local_cap(m, n):
    """Minimum-score cap for four full-cover 3855 lines with one shared palette."""
    assert 0 <= m <= n <= 1
    return min(F(43, 72), F(23, 36)-F(m)/18)


def verify():
    data = json.loads(gzip.decompress(CERT.read_bytes()))
    assert set(data) == {'0', '-1/18'}
    assert all(len(entries) == 512 for entries in data.values())
    vs = np.eye(15, dtype=np.int64)
    normals = np.vstack((vs[1:]-vs[0], [vs[0]+vs[2*h-1]+vs[2*h] for h in range(1, 8)]))
    raw_lines = np.stack([sum((vs[2*h-1]+vs[2*h] for h in LINES[i])) for i in MARK])
    count = 0
    for i, space in enumerate(allowed_spaces()):
        words = np.bitwise_xor.outer([lift(s) for s in space], SIMPLEX)
        signs = 1-2*((words[:, :, None]>>np.arange(15))&1)
        for slope, intercept in ((F(0), F(43, 72)), (F(-1, 18), F(23, 36))):
            vals = [F(x) for x in data[str(slope)][i]]
            assert len(vals) == 25 and min(vals) >= 0 and sum(vals[21:]) == 1
            price = -np.array(vals[:21], dtype=object) @ normals
            price += (np.array(vals[21:], dtype=object) @ raw_lines)/6
            price[0] -= slope
            scale = lcm(*(q.denominator for q in price))
            w = np.array([int(scale*x) for x in price], dtype=np.int64)
            assert 8*sum(map(abs, map(int, w))) < 2**62
            support = F(int((signs@w).max(1).sum()), 8*scale)
            assert support + 2*sum(vals[14:21]) <= intercept
        count += 1
    assert count == 512
    print('Verified both full-cover kernel score bounds on all 512 shared-palette flags.')


if __name__ == '__main__':
    verify()
