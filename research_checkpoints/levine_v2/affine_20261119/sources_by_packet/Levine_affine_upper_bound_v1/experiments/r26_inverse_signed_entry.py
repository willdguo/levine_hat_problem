"""Replay the maximal-plane entry with a cap on signed physical scores."""

import json
from fractions import Fraction as F
from math import lcm
from pathlib import Path

import numpy as np

import r25_signed_entry as entry

DATA = Path(__file__).with_suffix('.json')


def verify(breakpoint=entry.BREAKPOINT):
    cert = json.loads(DATA.read_text())
    extra = cert['duals']
    excluded = set(cert['impossible'])
    catalogue = json.loads((entry.ROOT / 'r25_signed_entry_certificates.json').read_text())
    group = entry.linear_group()
    used, rejected = set(), set()
    ordinary = skipped = 0
    for key, flags in catalogue.items():
        if not isinstance(flags, dict):
            assert flags in ('signed', 'no-cover')
            continue
        basis = tuple(map(int, key.split(',')))
        indices = list(entry.marked_planes(entry.stabilizer(group, basis)))
        assert set(flags) == {str(i+1) for i in indices}
        if key in excluded:
            assert not entry.physical(basis)
            rejected.add(key)
            skipped += len(indices)
            continue
        words = np.bitwise_xor.outer([entry.lift(x) for x in entry.span(basis)], entry.SIMPLEX)
        parity = 1 - 2*((words[:, :, None] >> np.arange(15)) & 1)
        for i in indices:
            label = f'{key}/{i+1}'
            if label in extra:
                used.add(label)
            sparse = extra.get(label, flags[str(i+1)])
            dual = [F(0)]*30
            for j, num, den in sparse:
                assert 0 <= j < 30 and num >= 0 and den > 0
                dual[j] = F(num, den)
            weights = 1-entry.MASKS[i]-np.asarray(dual[15:], dtype=object) @ (entry.MASKS-entry.MASKS[i])
            assert min(weights) >= 0
            cap = np.minimum(weights, dual[:15])
            assert min(cap) >= 0
            residual = weights-cap
            scale = lcm(*(v.denominator for v in residual))
            values = np.array([int(v*scale) for v in residual], dtype=np.int64)
            assert sum(map(int, values))*len(parity) < 2**62
            support = F(int((parity @ values).max(axis=1).sum()), scale*len(parity))
            for m in (breakpoint, F(1)):
                assert support + m*sum(cap) <= F(8, 3)+F(10, 3)*m, label
            ordinary += 1
    assert used == set(extra) and rejected == excluded
    assert ordinary+skipped == 2915
    return ordinary, skipped, len(used)


if __name__ == '__main__':
    print('Signed-entry flags, flags in additional impossible spaces, new duals:', verify())
