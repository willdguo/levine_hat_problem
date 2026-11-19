"""Replay the maximal-Fano-plane bound in terms of the physical maximum M."""

from fractions import Fraction as F
import json
from math import lcm
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

import numpy as np

from r24_anchor_verify import linear_group, stabilizer
from r24_flat_verify import SIMPLEX, lift, physical, span


ROOT = Path(__file__).resolve().parent
BREAKPOINT = F(88, 125)
FLOOR = F(47, 75)
PLANES = [tuple(v for v in range(1, 16) if (v & n).bit_count() % 2 == 0)
          for n in range(1, 16)]
MASKS = np.array([[int(v in plane) for v in range(1, 16)] for plane in PLANES],
                 dtype=np.int64)


def marked_planes(group):
    seen = set()
    for i, plane in enumerate(PLANES):
        if plane in seen:
            continue
        seen.update(tuple(sorted(points)) for points in group[:, plane])
        yield i


def verify_dual(rows, index, sparse, breakpoint=BREAKPOINT):
    dual = [F(0)] * 30
    for j, numerator, denominator in sparse:
        assert 0 <= j < 30 and numerator >= 0 and denominator > 0
        dual[j] = F(numerator, denominator)
    cap, plane = dual[:15], dual[15:]
    outside = 1 - MASKS[index]
    # Subtract a nonnegative combination of the other-plane dominance constraints.
    weights = outside - np.array(plane, dtype=object) @ (MASKS - MASKS[index])
    assert min(weights) >= 0  # this permits replacing signed scores by parity scores
    residual = weights - cap
    common = lcm(*(x.denominator for x in residual))
    ints = np.array([int(x * common) for x in residual], dtype=np.int64)
    assert sum(int(abs(x)) for x in ints) * len(rows) < 2**62
    support = F(int((rows @ ints).max(axis=1).sum()), common * len(rows))
    for m in (breakpoint, F(1)):
        assert support + m * sum(cap) <= F(8, 3) + F(10, 3) * m


def main():
    cert = json.loads((ROOT / 'r25_signed_entry_certificates.json').read_text())
    with TemporaryDirectory() as temp:
        binary = Path(temp) / 'rank4'
        subprocess.run(['c++', '-O3', '-std=c++17', str(ROOT / 'r24_flat_rank4.cpp'),
                        '-o', str(binary)], check=True)
        result = subprocess.run([binary, '--fourteen-fifths'], check=True,
                                text=True, capture_output=True)
    assert F(1, 3) + F(5, 12) * BREAKPOINT == FLOOR
    symmetries = linear_group()
    checked = set()
    counts = {'no-cover': 0, 'signed': 0, 'ordinary': 0, 'flags': 0}
    for line in result.stdout.splitlines():
        rank, cost, *basis = map(int, line.split())
        members = span(basis)
        assert len(basis) == rank and len(members) == 2**rank
        assert cost == sum(min((lift(s) ^ d).bit_count() for d in SIMPLEX) for s in members)
        assert F(cost, len(members)) <= F(14, 5)
        key = ','.join(map(str, basis))
        assert key not in checked
        checked.add(key)
        record = cert[key]
        if record == 'no-cover':
            assert not physical(basis)
            counts['no-cover'] += 1
            continue
        if record == 'signed':
            # Both signed full-chart bounds are verified in r24_signed_rank4.py.
            assert tuple(basis) in ((93,), (1, 92)) and F(37, 60) < FLOOR
            counts['signed'] += 1
            continue
        words = np.bitwise_xor.outer([lift(s) for s in members], SIMPLEX)
        rows = 1 - 2 * ((words[:, :, None] >> np.arange(15)) & 1)
        indices = list(marked_planes(stabilizer(symmetries, basis)))
        assert set(record) == {str(i + 1) for i in indices}
        for i in indices:
            verify_dual(rows, i, record[str(i + 1)])
        counts['ordinary'] += 1
        counts['flags'] += len(indices)
    assert checked == set(cert) and len(checked) == 377
    assert counts == {'no-cover': 4, 'signed': 2, 'ordinary': 371, 'flags': 2915}
    print('Verified 2,915 marked-plane bounds on 371 ordinary syndrome spaces, '
          'with four impossible spaces and two signed exceptions.')


if __name__ == '__main__':
    main()
