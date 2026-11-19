"""Exact crossed-plane certificate for sum-freeness above raw mean 5/8."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import lcm
from pathlib import Path
import gzip
import json

import numpy as np

from r24_flat_verify import SIMPLEX, lift, physical, span
import r25_signed_triple as flag


ROOT = Path(__file__).resolve().parent
SPECIAL = (32, 128, 524, 1024)
CAP = F(5, 8)
UNIT = np.eye(15, dtype=np.int64)
ANCHOR = UNIT[0]
PAIRS = [UNIT[b - 1] + UNIT[c - 1] for b, c in flag.PAIRS]
OUTSIDE = UNIT[7:].sum(axis=0)
ZERO = np.zeros(15, dtype=np.int64)
STANDARD = tuple(range(1, 16))
SECOND = (8, 3, 11, 5, 13, 6, 14)


def key(basis):
    return ','.join(map(str, basis))


@lru_cache(maxsize=None)
def words(basis):
    return np.array(sorted(lift(s) ^ w for s in span(basis) for w in SIMPLEX), dtype=np.int64)


@lru_cache(maxsize=512)
def states(basis):
    # Keep the sixteen equally weighted Walsh translates grouped by syndrome.
    word = np.bitwise_xor.outer([lift(s) for s in span(basis)], SIMPLEX)
    return 1 - 2 * ((word[:, :, None] >> np.arange(15)) & 1)


@lru_cache(maxsize=None)
def restriction(basis, columns):
    bits = (words(basis)[:, None] >> (np.array(columns) - 1)) & 1
    return tuple(sorted(set(map(int, bits @ (1 << np.arange(len(columns)))))))


def compatible(a, positions_a, b, positions_b):
    overlap = sorted(set(positions_a) & set(positions_b))
    in_a = tuple(positions_a.index(v) + 1 for v in overlap)
    in_b = tuple(positions_b.index(v) + 1 for v in overlap)
    return restriction(a, in_a) == restriction(b, in_b)


def exact_bound(bases, normals, rhs, certificate, objective=None):
    z = [F(0) for _ in rhs]
    used = set()
    for i, num, den in certificate:
        assert 0 <= i < len(z) and i not in used and num > 0 and den > 0
        used.add(i)
        z[i] = F(num, den)
    if objective is None:
        # Last rows bound a common variable by each of the exterior sums.
        assert sum(z[-len(bases):]) == 1
        objective = np.zeros(15 * len(bases), dtype=np.int64)
    weights = objective - np.asarray(z, dtype=object) @ np.asarray(normals)
    scale = lcm(*(F(v).denominator for v in weights))
    integers = [int(scale * v) for v in weights]
    value = sum(v * b for v, b in zip(z, rhs))
    for i, basis in enumerate(bases):
        local = integers[15 * i:15 * (i + 1)]
        rows = states(basis)
        assert sum(map(abs, local)) * len(rows) < 2**62
        maximum_sum = int((rows @ np.asarray(local, dtype=np.int64)).max(axis=1).sum())
        value += F(maximum_sum, scale * len(rows))
    return value / 8


def comparison_rows(high_count):
    high = {0, 1, 2, 3} if high_count == 1 else {0, 1, 2, 4, 5, 6}
    assert high_count in (1, 3)
    rows, rhs = [], []
    for j, pair in enumerate(PAIRS):
        sign = -1 if j in high else 1
        rows.append(sign * (ANCHOR + pair))
        rhs.append(2 * sign)
    return rows, rhs


def primary_rows(lower, upper):
    pair_rows, pair_rhs = comparison_rows(1)
    return ([*(UNIT - ANCHOR), ANCHOR, -ANCHOR, *pair_rows],
            [0] * 15 + [upper, -lower, *pair_rhs])


def all_bases(anchor, inside):
    members = set(inside) - {anchor}
    return [(anchor, b, b ^ anchor, c, c ^ anchor, b ^ c, b ^ c ^ anchor)
            for b, c in product(sorted(members), repeat=2) if b != c and b ^ c != anchor]


def extend(core, last):
    return (*core, last, *(last ^ v for v in core))


def joined_rows(core, count):
    raw, rhs = primary_rows(F(5, 6), F(7, 8))
    rows = [np.r_[v, ZERO] for v in raw]
    rows.extend(np.r_[-ANCHOR, v] for v in UNIT)
    rhs.extend([0] * 15)
    local, bounds = comparison_rows(count)
    rows.extend(np.r_[ZERO, v] for v in local)
    rhs.extend(bounds)
    for i, v in enumerate(core):
        same = np.r_[-UNIT[v - 1], UNIT[i]]
        rows.extend((same, -same))
        rhs.extend((0, 0))
    rows.extend((np.r_[-OUTSIDE, ZERO], np.r_[ZERO, -OUTSIDE]))
    return rows, [*rhs, 0, 0]


def crossed_rows(first, second):
    units = np.eye(45, dtype=np.int64)
    rows, rhs = [], []
    for group in range(2):
        local, bounds = primary_rows(F(5, 6), F(7, 8))
        for v in local:
            row = np.zeros(45, dtype=np.int64)
            row[15 * group:15 * (group + 1)] = v
            rows.append(row)
        rhs.extend(bounds)
    rows.extend(units[i] - units[0] for i in range(30, 45))
    rhs.extend([0] * 15)
    local, bounds = comparison_rows(1)
    rows.extend(np.r_[ZERO, ZERO, v] for v in local)
    rhs.extend(bounds)
    previous = {}
    for i, positions in enumerate((STANDARD, first, second)):
        for j, position in enumerate(positions):
            index = i * 15 + j
            if position in previous:
                same = units[index] - units[previous[position]]
                rows.extend((same, -same))
                rhs.extend((0, 0))
            else:
                previous[position] = index
    for i in range(3):
        rows.append(-units[15 * i + 7:15 * i + 15].sum(axis=0))
        rhs.append(0)
    return rows, rhs


def three_high_orbits():
    masks = [sum(1 << (v - 1) for v in (1, *flag.PAIRS[j])) for j in (0, 1, 2, 4, 5, 6)]
    ordered = [0]
    for s in range(2048):
        if s not in ordered and all((lift(s) & m).bit_count() % 2 == 0 for m in masks):
            ordered.extend([x ^ s for x in ordered])
    assert len(ordered) == 32
    actions = flag.stabilizer_actions(ordered)
    seen = set()
    total = orbits = 0
    for rank in range(6):
        for pivots in combinations(range(5), rank):
            free = [(j, k) for j, p in enumerate(pivots) for k in range(p) if k not in pivots]
            for coefficients in range(1 << len(free)):
                generators = [1 << p for p in pivots]
                for bit, (j, k) in enumerate(free):
                    if coefficients >> bit & 1:
                        generators[j] |= 1 << k
                members = span(generators)
                total += 1
                if sum(1 << s for s in members) in seen:
                    continue
                for image in actions[:, members]:
                    seen.add(sum(1 << int(s) for s in image))
                orbits += 1
                yield tuple(ordered[v] for v in generators)
    assert len(seen) == total == 374 and orbits == 92


def verify():
    data = json.loads(gzip.decompress((ROOT / 'r28_crossed_planes.json.gz').read_bytes()))
    original = json.loads((ROOT / 'r25_signed_triple_certificates.json').read_text())
    inside = tuple(range(1, 8))
    second_bases = all_bases(8, SECOND)
    first_bases = all_bases(1, inside)
    assert len(first_bases) == len(second_bases) == 24
    assert len(restriction(SPECIAL, SECOND)) == 16
    root, rhs = primary_rows(F(3, 4), F(1))
    tests = [(-ANCHOR, -F(7, 8))]
    tests.extend((UNIT[7] + UNIT[j - 1] + UNIT[(8 ^ j) - 1], 2) for j in (3, 5, 6))
    assert len(tests) == len(data['primary'])
    for (v, b), record in zip(tests, data['primary']):
        assert exact_bound((SPECIAL,), [*root, v], [*rhs, b], record, OUTSIDE) <= CAP

    generic_rows, generic_rhs = comparison_rows(1)
    single_rows = [*UNIT, ANCHOR, -ANCHOR, *generic_rows, -sum(PAIRS[:3]) - 3 * ANCHOR]
    single_rhs = [F(7, 8)] * 16 + [-F(3, 4), *generic_rhs, -6]
    seen, checked = set(), set()
    second_cases = []
    ordered = flag.admissible_syndromes()
    for basis in flag.fixed_flag_orbits(ordered, flag.stabilizer_actions(ordered)):
        state = states(basis)
        leader = F(int(state.sum(axis=2).max(axis=1).sum()), len(state))
        if leader <= 9:
            continue
        label = key(basis)
        seen.add(label)
        record = original[label]
        if record == 'no-cover':
            assert not physical(basis)
            continue
        if basis == SPECIAL:
            flag.verify_bound(state, record['narrow'], F(5, 6), CAP)
        else:
            flag.verify_bound(state, record, F(1), CAP)
        if len(restriction(basis, inside)) != 16:
            continue
        checked.add(label)
        if exact_bound((basis,), single_rows, single_rhs, data['single'][label], OUTSIDE) > CAP:
            second_cases.append(basis)
    assert seen == set(original) and checked == set(data['single'])

    counts = Counter()
    three_cases = []
    for basis in three_high_orbits():
        state = states(basis)
        leader = F(int(state.sum(axis=2).max(axis=1).sum()), len(state))
        if leader <= 9:
            counts['leader'] += 1
        elif len(restriction(basis, inside)) != 16:
            counts['inner'] += 1
        elif not physical(basis):
            counts['physical'] += 1
        else:
            three_cases.append(basis)
    assert counts == {'leader': 37, 'inner': 20, 'physical': 24}

    pending = []
    for count, cases, records in [(1, second_cases, data['pair1']), (3, three_cases, data['pair3'])]:
        used = set()
        for basis in cases:
            for i, core in enumerate(second_bases):
                label = f'{key(basis)}@{i}'
                used.add(label)
                joint, rhs = joined_rows(core, count)
                if exact_bound((SPECIAL, basis), joint, rhs, records[label]) > CAP:
                    assert count == 1
                    pending.append((label, basis, core))
        assert used == set(records)
    used = set()
    peak = F(0)
    for prefix, basis, core in pending:
        assert compatible(SPECIAL, STANDARD, basis, extend(core, 16))
        for i, inner in enumerate(first_bases):
            first = extend(inner, 16)
            if not compatible(SPECIAL, STANDARD, SPECIAL, first):
                continue
            for shift in range(16):
                second = extend(core, 16 ^ shift)
                if not compatible(SPECIAL, first, basis, second):
                    continue
                label = f'{prefix}@{i}@{shift}'
                used.add(label)
                joint, rhs = crossed_rows(first, second)
                value = exact_bound((SPECIAL, SPECIAL, basis), joint, rhs, data['triple'][label])
                assert value <= CAP
                peak = max(peak, value)
    assert used == set(data['triple'])
    assert (len(second_cases), len(three_cases), len(pending), len(used), peak) == (6, 11, 24, 144, F(559, 896))
    return len(used), peak


if __name__ == '__main__':
    total, worst = verify()
    print(f'Verified the 5/8 high-triple bound, including all {total} compatible crossed charts. '
          f'Their largest simultaneous exterior mean bound is {worst}.')
