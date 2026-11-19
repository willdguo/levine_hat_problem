"""Replay the maximal-plane estimate at the signed-score floor 5/8."""
import json
from fractions import Fraction as F

import numpy as np

import r25_signed_entry as raw
import r26_inverse_signed_entry as signed


def verify():
    breakpoint = F(7, 10)
    assert F(1, 3) + 5*breakpoint/12 == F(5, 8)
    catalogue = json.loads((raw.ROOT/'r25_signed_entry_certificates.json').read_text())
    weights = [min((raw.lift(s)^d).bit_count() for d in raw.SIMPLEX) for s in range(2048)]
    # Rank-one means are half-integers. At ranks 2 through 6, the sum of
    # all leader weights is even because their parities form a linear word.
    for rank in range(1, 7):
        step = 1 if rank == 1 else 2
        assert not any(F(14, 5) < F(total, 2**rank) < F(45, 16)
                       for total in range(0, 16*2**rank, step))
    rank_six = [raw.span(tuple(map(int, key.split(',')))) for key in catalogue
                if len(key.split(',')) == 6]
    assert len(rank_six) == 1
    members = rank_six[0]
    representatives = {min(v^s for s in members) for v in range(2048)} - {0}
    costs = [sum(weights[s]+weights[s^v] for s in members) for v in representatives]
    assert len(costs) == 31 and min(costs) == 372 > 128*F(45, 16)
    count = 0
    for key, flags in catalogue.items():
        if not isinstance(flags, dict):
            assert flags in ('signed', 'no-cover')
            continue
        basis = tuple(map(int, key.split(',')))
        words = np.bitwise_xor.outer([raw.lift(s) for s in raw.span(basis)], raw.SIMPLEX)
        rows = 1-2*((words[:, :, None] >> np.arange(15)) & 1)
        for i, dual in flags.items():
            raw.verify_dual(rows, int(i)-1, dual, breakpoint)
            count += 1
    assert count == 2915
    assert signed.verify(breakpoint) == (2884, 31, 31)
    return count


if __name__ == '__main__':
    print('Verified the 5/8 floor on', verify(), 'maximal-plane flags.')
