"""Exact signed four-hat certificates for the remaining weight-two prescriptions."""
from fractions import Fraction as F
from itertools import combinations, product
import json
from pathlib import Path

from r32_star_four_heads import C, EDGES, bit, cut

ARCHIVE = Path(__file__).with_suffix(".json")
VALUE = F(163, 400)


def sign(x, i):
    return 1 if i == 0 else 1 - 2 * ((x >> (i - 1)) & 1)


def contrast(x, r):
    i, j = EDGES[r % 6]
    return (1 if r < 6 else -1) * (sign(x, i) - sign(x, j)) // 2


def physical_cut(x, r):
    return cut(x, r % 6) if r < 12 else F(1, 2)


def system(forms, lower_error, upper_error, orientation):
    rows = []
    def add(terms, bound):
        row = {}
        for key, value in terms:
            if value:
                row[key] = row.get(key, 0) + value
        rows.append((row, bound))
    def probability(keys):
        add([(k, 1) for k in keys], 1)
        add([(k, -1) for k in keys], -1)
    def f(y, r):
        return 13 * y + r
    def g(x, r):
        return 104 + 7 * x + r
    def w(x, y):
        return 160 + 8 * x + y
    for i in range(8):
        probability([f(i, r) for r in range(13)])
        probability([g(i, r) for r in range(7)])
    for x, y in product(range(8), repeat=2):
        add([(w(x, y), 1)] + [(f(y, r), -physical_cut(x, r)) for r in range(13)], 0)
        add([(w(x, y), 1)] + [(g(x, r), -cut(y, r)) for r in range(7)], 0)
    trial = {x: EDGES.index((bit(x >> 1, forms[0]), 2 + bit(x >> 1, forms[1])))
             for x in C}
    add([(g(x, trial[x]), -1) for x in C], -4 * (1 - upper_error))
    wrong = []
    for y in range(8):
        matches = [r for r in range(6) if all(cut(x, r) == cut(y, trial[x]) for x in C)]
        assert len(matches) <= 1
        if matches:
            wrong += [(f(y, r), F(1, 8)) for r in range(13)
                      if r == 12 or r % 6 != matches[0]]
    add(wrong, F(1, 8))
    # mu_C <= B_trial + (4 F - 1/2) eta; use F <= 1/8 and eta >= lower_error.
    raw = [(key, -4 * lower_error * value) for key, value in wrong]
    for x, y in product(C, range(8)):
        raw.append((w(x, y), F(1, 8)))
        c = 1 - 2 * cut(y, trial[x])
        for r in range(13):
            a = physical_cut(x, r)
            raw.append((f(y, r), -(2 * a + (1 - 2 * a) * c) / F(32)))
    add(raw, -lower_error / 2)
    # Any of these joint input restrictions merely identifies hats on each stack.
    groups = {tuple(range(8)), (0,)}
    groups.update((0, i) for i in range(1, 8))
    for i, j in EDGES:
        groups.add(tuple(x for x in range(8) if sign(x, i) == sign(x, j)))
    for xx, yy in product(sorted(groups), repeat=2):
        if len(xx) != 8 or len(yy) != 8:
            add([(w(x, y), 1) for x, y in product(xx, yy)], len(xx) * len(yy) * VALUE)
    signed = []
    for x, o in zip(C, orientation):
        for y in range(8):
            b = contrast(y, trial[x])
            signed.append((w(x, y), 1))
            for r in range(12):
                signed.append((f(y, r), -o * b * contrast(x, r)))
            signed.append((f(y, 12), -abs(b) * F(1, 2)))
    add(signed, 16 * upper_error)
    return rows


def upper_bound(rows, price):
    remaining = [F(0)] * 160 + [F(1, 64)] * 64
    value = F(0)
    for i, q in price:
        i, q = int(i), F(q)
        assert 0 <= i < len(rows) and q >= 0
        coefficients, rhs = rows[i]
        value += q * rhs
        for k, a in coefficients.items():
            remaining[k] -= q * a
    return value + sum(max(0, v) for v in remaining[:160]) + sum(map(abs, remaining[160:]))


def discover(rows):
    import numpy as np
    from scipy.optimize import linprog
    from scipy.sparse import coo_matrix
    triples = [(i, k, float(a)) for i, (row, _) in enumerate(rows) for k, a in row.items()]
    ri, cj, aa = zip(*triples)
    matrix = coo_matrix((aa, (ri, cj)), shape=(len(rows), 224)).tocsr()
    result = linprog(np.r_[np.zeros(160), -np.ones(64) / 64],
                     A_ub=matrix, b_ub=[float(rhs) for row, rhs in rows],
                     bounds=[(0, 1)] * 160 + [(-1, 1)] * 64)
    assert result.success
    return [[i, str(F(float(-q)).limit_denominator(2**24))]
            for i, q in enumerate(result.ineqlin.marginals) if q < -1e-10]


def verify(generate=False):
    archive = {} if generate else json.loads(ARCHIVE.read_text())
    seen, maxima = set(), {}
    for forms, lo, hi in [((1, 3), F(0), F(1, 8)), ((1, 3), F(1, 8), F(1, 4)),
                           ((1, 1), F(0), F(1, 4))]:
        bounds = []
        for orientation in product((1, -1), repeat=4):
            key = str((forms, str(lo), str(hi), orientation))
            rows = system(forms, lo, hi, orientation)
            if generate:
                archive[key] = discover(rows)
            bounds.append(upper_bound(rows, archive[key]))
            seen.add(key)
        maxima[forms, lo, hi] = max(bounds)
        assert max(bounds) < F(2, 5)
    assert set(archive) == seen
    if generate:
        ARCHIVE.write_text(json.dumps(archive, separators=(",", ":")) + "\n")
    return maxima


if __name__ == "__main__":
    import sys
    for key, value in verify("--generate" in sys.argv).items():
        print(key, value)
