"""Check the simultaneous maximal-line and Fano comparisons in the sparse case."""

import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import numpy as np

import r24_anchor_verify as anchor
import r25_flat_trade_verify as trade
import r26_flat_combined_verify as previous
from r25_flat_sparse_verify import PIECES

ROOT = Path(__file__).resolve().parent
ZERO_RANGE = (F(71, 100), F(37, 50), F(313, 500))
ZERO = ROOT / 'r26_inverse_sparse_zero.json.gz'
MOMENTS = ROOT / 'r26_inverse_sparse_moments.json.gz'
D, W = previous.D, previous.W
TARGET = F(631, 1000)


def verify_zero():
    low, high, cap = ZERO_RANGE
    assert (F(47, 5) - low) / 14 <= cap and F(9, 16) <= cap
    with gzip.open(ZERO, 'rt') as file:
        duals = json.load(file)
    catalogue = json.loads((ROOT / 'r25_signed_entry_certificates.json').read_text())
    unit = np.eye(15, dtype=np.int64)
    group = anchor.linear_group()
    used = set()
    for label, tag in catalogue.items():
        if tag in ('no-cover', 'signed'):
            continue
        basis = tuple(map(int, label.split(',')))
        if duals.get(label) == 'no-cover':
            assert not anchor.physical(basis)
            used.add(label)
            continue
        words = np.bitwise_xor.outer([anchor.lift(x) for x in anchor.span(basis)], anchor.SIMPLEX)
        raw = 1 - 2 * ((words[:, :, None] >> np.arange(15)) & 1)
        raw_sum = F(int(raw.sum(axis=2).max(axis=1).sum()), len(raw))
        if raw_sum - low <= 14 * cap:
            continue
        stabilizer = anchor.stabilizer(group, basis)
        seen = set()
        for a in range(1, 16):
            if a in seen:
                continue
            seen.update(stabilizer[:, a])
            label_a = f'{label}/{a}'
            used.add(label_a)
            fixed = unit[a-1]
            pairs = [(x, x ^ a) for x in range(1, 16) if x < (x ^ a)]
            matrix = np.asarray([*list(unit-fixed), -fixed, fixed,
                                 *[unit[x-1]+unit[y-1]+fixed for x, y in pairs]])
            rhs = [F(0)]*15 + [-low, high] + [F(2)]*7
            z = [F(duals[label_a].get(str(i), 0)) for i in range(24)]
            objective = [int(i != a-1) for i in range(15)]
            assert min(z) >= 0 and anchor.check_dual(raw, matrix, rhs, objective, 14*cap, z)
    assert used == set(duals)
    return len(used)


def comparisons(m, n, a, b, w, v, fano, outside, *, circuit=True):
    rows, rhs = previous.constraints(m, n, a, w, v, fano, outside, ZERO_RANGE, circuit=circuit)
    ml, mr, al = F(m, D), F(n, D), F(a, D)
    lo, hi = F(w, W), F(v, W)
    pieces = {1: ((F(71, 100), F(9, 10), (F(127, 200), 0)),), **PIECES}
    for k, intervals in pieces.items():
        if ml < intervals[0][0] or mr > intervals[-1][1]:
            continue
        deficit = min(k*x + (7-k)*(1-x/2) - 7*(intercept+x*slope)
                      for left, right, (intercept, slope) in intervals
                      if max(ml, left) <= min(mr, right)
                      for x in (max(ml, left), min(mr, right)))
        row = [0]*14
        row[k], row[4+k], row[9+k] = deficit, -1, -1
        rows.append(row)
        rhs.append(0)
    rows = [list(row) + [0]*9 for row in rows]

    def append(row, value=0):
        rows.append(row)
        rhs.append(value)

    def equal(row, value=0):
        append(row, value)
        append([-x for x in row], -value)

    # The final nine columns are masses, high deficits and low deficits
    # on the outside of the selected maximal two-high line, at counts 0,1,2.
    row = [0]*23
    row[14:17] = [1]*3
    equal(row, 1)
    row = [0]*23
    row[14:17] = [0, 1, 2]
    append(row, 4*hi)
    append([-x for x in row], -4*lo)
    for source, destination, length in ((5, 17, 4), (9, 20, 5)):
        row = [0]*23
        row[source:source+length] = [-F(4, 7)]*length
        row[destination:destination+3] = [1]*3
        equal(row)
    row = [0]*23
    row[17] = 1
    append(row)
    if outside is not None:
        for (j, t), bound in outside.items():
            row = [0]*23
            row[14+j], row[17+j], row[20+j] = bound, -t, -1
            append(row)
    for j in (1, 2):
        row = [0]*23
        row[14+j], row[17+j], row[20+j] = j*al, -2, -j
        append(row)
    row = [0]*23
    row[16], row[19], row[22] = 2*al, -2, -1
    append(row)
    if lo > F(1, 4):
        row = [0]*23
        row[15], row[18], row[21] = 2*al, -2, -1
        row[19] = -(2-4*lo)/(4*lo-1)
        append(row)
    return rows, rhs


def verify_moments(fan, anchored, certificates, target=TARGET, make_comparisons=comparisons):
    @lru_cache(None)
    def fano(m, n):
        return previous.fano_bounds(fan, m, n)

    @lru_cache(maxsize=2048)
    def outside(m, n, a, b):
        return previous.line.rectangle_deficits(anchored, m, n, a, b)

    used = set()
    easy = 0
    objective = [0]*5 + [1]*9 + [0]*9
    limits = [1]*5 + [70]*9 + [1]*3 + [40]*6

    def visit(m, n, a, b, w, v):
        nonlocal easy
        ds = outside(m, n, a, b) if a < D else None
        if previous.simple(m, n, a, w, v, ds, target, ZERO_RANGE):
            easy += 1
            return
        key = '/'.join(map(str, (m, n, a, b, w, v)))
        if key in certificates:
            used.add(key)
            rows, rhs = make_comparisons(m, n, a, b, w, v, fano(m, n), ds)
            dual = {int(i): F(z) for i, z in certificates[key].items()}
            assert all(0 <= i < len(rows) and z >= 0 for i, z in dual.items())
            lb = sum(-z*rhs[i] for i, z in dual.items())
            for j, c in enumerate(objective):
                residual = c + sum(z*rows[i][j] for i, z in dual.items())
                lb += min(0, residual)*limits[j]
            base = 1-F(m, 2*D) + F(v, W)*(F(3*m, 2*D)-1)
            assert base-lb/7 <= target, key
            return
        widths = [(F(2*(n-m), D), 0) if n-m >= 2 else (0, 0),
                  (F(b-a, D), 1) if b-a >= 2 and a < D else (0, 1),
                  (F(2*(v-w), W), 2) if v-w >= 2 else (0, 2)]
        length, axis = max(widths)
        assert length > 0, key
        box = [m, n, a, b, w, v]
        j = 2*axis
        mid = (box[j]+box[j+1])//2
        lower, upper = box.copy(), box.copy()
        lower[j+1] = upper[j] = mid
        visit(*lower)
        visit(*upper)

    start = F(12, 5)*(target-F(1, 3))
    assert ZERO_RANGE[0] <= start and (start*D).denominator == 1
    ms = [int(start*D), int(ZERO_RANGE[1]*D), D]
    ws = [0, W//4, 9*W//32, 19*W//64, 5*W//16]
    for m, n in zip(ms, ms[1:]):
        for a, b in ((0, D), (D, 30*D)):
            for w, v in zip(ws, ws[1:]):
                visit(m, n, a, b, w, v)
    assert used == set(certificates)
    return easy, len(used)


if __name__ == '__main__':
    print('Zero-high records', verify_zero(), flush=True)
    fano, _, _ = trade.local_profiles()
    anchored = previous.line.local_profiles(previous.LOCAL, F(47, 5), 29650, True)
    with gzip.open(MOMENTS, 'rt') as file:
        print('Sparse comparison', TARGET, verify_moments(fano, anchored, json.load(file)))
