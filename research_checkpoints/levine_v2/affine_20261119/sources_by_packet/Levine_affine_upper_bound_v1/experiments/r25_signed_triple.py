"""Verify the outside score when three inner pairs and one outer pair are high."""

from fractions import Fraction as F
from itertools import combinations
import json
from pathlib import Path

import numpy as np

from r24_anchor_verify import check_dual, linear_group
from r24_flat_verify import SIMPLEX, lift, physical, span


ROOT = Path(__file__).resolve().parent
PAIRS = tuple((v, v + 1) for v in range(2, 16, 2))
MATCHES = tuple(sum(1 << (v - 1) for v in (1, b, c)) for b, c in PAIRS[:4])


def admissible_syndromes():
    # The four high pairs are matched, forcing even parity on four lines.
    syndromes = [s for s in range(2048)
                 if all((lift(s) & mask).bit_count() % 2 == 0 for mask in MATCHES)]
    ordered = [0]
    for s in syndromes:
        if s not in ordered:
            ordered.extend([v ^ s for v in ordered])
    assert len(ordered) == len(syndromes) == 128
    return ordered


def stabilizer_actions(ordered):
    # The anchor is 1, the inner plane is 1,...,7, and the matched outer pair is 8,9.
    maps = [g for g in linear_group() if g[1] == 1
            and set(g[2:8]) == set(range(2, 8)) and set(g[8:10]) == {8, 9}]
    assert len(maps) == 48
    identify = {lift(s) ^ d: i for i, s in enumerate(ordered) for d in SIMPLEX}
    actions = []
    for g in maps:
        action = []
        for s in ordered:
            word = lift(s)
            image = sum(1 << (int(g[v]) - 1) for v in range(1, 16)
                        if word & (1 << (v - 1)))
            action.append(identify[image])
        actions.append(action)
    return np.array(actions)


def fixed_flag_orbits(ordered, actions):
    # Enumerate every reduced echelon basis on the seven allowed syndrome bits.
    seen = set()
    total = 0
    orbits = 0
    for rank in range(8):
        for pivots in combinations(range(7), rank):
            free = [(j, i) for j, pivot in enumerate(pivots)
                    for i in range(pivot) if i not in pivots]
            for coefficients in range(1 << len(free)):
                basis = [1 << i for i in pivots]
                for k, (row, column) in enumerate(free):
                    if coefficients & (1 << k):
                        basis[row] |= 1 << column
                total += 1
                members = span(basis)
                key = sum(1 << v for v in members)
                if key in seen:
                    continue
                for images in actions[:, members]:
                    seen.add(sum(1 << int(v) for v in images))
                orbits += 1
                yield tuple(ordered[v] for v in basis)
    assert len(seen) == total == 29212 and orbits == 1376


def verify_bound(rows, sparse_dual, maximum, cap):
    units = np.eye(15, dtype=np.int64)
    anchor = units[0]
    pair_units = [units[b - 1] + units[c - 1] for b, c in PAIRS]
    normals = [*list(units - anchor), anchor, -anchor]
    rhs = [F(0)] * 15 + [maximum, -F(3, 4)]
    for j, pair in enumerate(pair_units):
        sign = -1 if j < 4 else 1
        normals.append(sign * (anchor + pair))
        rhs.append(F(2 * sign))
    objective = sum(pair_units[3:])
    dual = [F(0)] * len(rhs)
    for i, numerator, denominator in sparse_dual:
        dual[i] = F(numerator, denominator)
    assert check_dual(rows, normals, rhs, objective, 8 * cap, dual)


def main():
    cert = json.loads((ROOT / 'r25_signed_triple_certificates.json').read_text())
    ordered = admissible_syndromes()
    actions = stabilizer_actions(ordered)
    weights = {s: min((lift(s) ^ d).bit_count() for d in SIMPLEX) for s in ordered}
    checked = set()
    counts = {'ordinary': 0, 'no-cover': 0, 'two-bounds': 0}
    for basis in fixed_flag_orbits(ordered, actions):
        members = span(basis)
        leader = 15 - 2 * F(sum(weights[s] for s in members), len(members))
        # The anchor and the six inner positions contribute at least 6-2M.
        if leader - 4 <= 5:
            continue
        key = ','.join(map(str, basis))
        record = cert[key]
        checked.add(key)
        if record == 'no-cover':
            assert not physical(basis), basis
            counts['no-cover'] += 1
            continue
        words = np.bitwise_xor.outer([lift(s) for s in members], SIMPLEX)
        rows = 1 - 2 * ((words[:, :, None] >> np.arange(15)) & 1)
        if isinstance(record, dict):
            verify_bound(rows, record['full'], F(1), F(141, 224))
            verify_bound(rows, record['narrow'], F(5, 6), F(5, 8))
            counts['two-bounds'] += 1
        else:
            verify_bound(rows, record, F(1), F(5, 8))
            counts['ordinary'] += 1
    assert checked == set(cert)
    assert counts == {'ordinary': 476, 'no-cover': 11, 'two-bounds': 1}
    print('Verified all 1,376 fixed-flag orbits: outside mean <= 141/224, '
          'and <= 5/8 when M <= 5/6.')


if __name__ == '__main__':
    main()
