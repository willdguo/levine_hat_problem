"""Verify the maximum-total-line certificate for 7/10 <= M <= 3/4."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import lcm
from pathlib import Path
import gzip
import json

import numpy as np

import r24_anchor_verify as anchor
from r25_signed_entry import PLANES

ROOT = Path(__file__).resolve().parent
LOW, HIGH = F(7, 10), F(3, 4)
TARGET = F(5, 8)


def marked_lines(catalogue):
    group = anchor.linear_group()
    for key, value in catalogue.items():
        if value in ('no-cover', 'signed'):
            continue
        basis = tuple(map(int, key.split(',')))
        stabilizer = anchor.stabilizer(group, basis)
        seen = set()
        for a in range(1, 16):
            for plane in PLANES:
                if a not in plane:
                    continue
                mask = sum(1 << v for v in plane)
                if (a, mask) in seen:
                    continue
                images = (1 << stabilizer[:, plane].astype(np.int32)).sum(axis=1)
                seen.update(zip(stabilizer[:, a], images))
                yield basis, a, plane


@lru_cache(maxsize=64)
def parity_words(basis):
    cuts = np.bitwise_xor.outer([anchor.lift(x) for x in anchor.span(basis)], anchor.SIMPLEX)
    return 1 - 2*((cuts[:, :, None] >> np.arange(15)) & 1)


@lru_cache(maxsize=400)
def comparisons(a, plane, lows):
    points = np.eye(15, dtype=np.int64)
    pairs = [(v, v ^ a) for v in range(1, 16) if v < (v ^ a)]
    pair_matrix = np.array([points[u-1] + points[v-1] for u, v in pairs])
    summands = np.array([[int(u in line) for u, _ in pairs] for line in PLANES if a in line])
    inside = np.array([int(u in plane) for u, _ in pairs])
    anchor_point = points[a-1]
    raw = [*list(points-anchor_point), anchor_point, -anchor_point,
           *list(-pair_matrix), *list(np.zeros((7, 15), dtype=np.int64))]
    signed = [*list(np.zeros((17, 7), dtype=np.int64)),
              *list(2*np.eye(7, dtype=np.int64)), *list(summands-inside)]
    rhs = [0]*15 + [HIGH, -LOW] + [0]*14
    for i in lows:
        raw.append(pair_matrix[i]+anchor_point)
        signed.append(np.zeros(7, dtype=np.int64))
        rhs.append(2)
    return np.array(raw), np.array(signed), rhs, 1-inside


def verify_dual(words, a, plane, lows, support):
    raw, signed, rhs, objective = comparisons(a, plane, lows)
    dual = [F(0)]*len(rhs)
    for i, numerator, denominator in support:
        assert 0 <= i < len(dual) and dual[i] == 0 and numerator > 0 and denominator > 0
        dual[i] = F(numerator, denominator)
    unit = lcm(*(x.denominator for x in dual))
    assert 32*(unit + sum(dual)*unit) < 2**60
    weights = np.array([int(x*unit) for x in dual], dtype=np.int64)
    physical = -(weights @ raw)
    free = unit*objective - weights@signed
    assert sum(abs(int(x)) for x in physical)*len(words) < 2**62
    assert 4*sum(abs(int(x)) for x in free) < 2**62
    maximum = F(int((words@physical).max(axis=1).sum()), len(words)*unit)
    maximum += F(int(np.maximum(free, -4*free).sum()), unit)
    maximum += sum(z*b for z, b in zip(dual, rhs))
    assert maximum <= 4*TARGET


def verify():
    catalogue = json.loads((ROOT/'r25_signed_entry_certificates.json').read_text())
    with gzip.open(ROOT/'r28_flat_maximum_line.json.gz', 'rt') as file:
        saved = json.load(file)
    no_cover = lru_cache(None)(anchor.physical)
    regular = set()
    filters = 0
    specials = []
    count = 0
    for index, (basis, a, plane) in enumerate(marked_lines(catalogue)):
        count += 1
        words = parity_words(basis)
        leader = F(int(words.sum(axis=2).max(axis=1).sum()), len(words))
        if leader-LOW <= 14*TARGET:
            continue
        key = str(index)
        if key not in saved:
            assert not no_cover(basis)
            filters += 1
            continue
        regular.add(key)
        record = saved[key]
        if record and isinstance(record[0][0], list):
            pairs = [(v, v ^ a) for v in range(1, 16) if v < (v ^ a)]
            inside = [i for i, (v, _) in enumerate(pairs) if v in plane]
            assert len(inside) == 3 and len(record) == 3
            for lows, witness in zip(combinations(inside, 2), record):
                verify_dual(words, a, plane, lows, witness)
            specials.append((basis, a, plane))
        else:
            verify_dual(words, a, plane, (), record)
    assert set(saved) == regular and (count, filters, len(specials)) == (15228, 6, 5)
    assert (F(47, 5)-LOW)/14 <= TARGET and F(9, 16) <= TARGET
    return specials


if __name__ == '__main__':
    specials = verify()
    print('Verified 15,228 maximum-line flags on [7/10, 3/4], including', len(specials),
          'flags with two required high positions.')
