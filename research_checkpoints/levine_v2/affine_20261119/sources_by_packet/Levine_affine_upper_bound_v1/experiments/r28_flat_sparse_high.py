"""Replay the sparse upper-coefficient wing at signed score 1257/2000."""
from fractions import Fraction as F
from pathlib import Path
import gzip
import json

import r26_inverse_convolution as convolution
import r26_inverse_sparse_verify as sparse
import r27_dense_sparse_transfer as transfer

D, W = transfer.D, transfer.W
TARGET = F(1257, 2000)
STORE = Path(__file__).with_suffix('.json.gz')


def verify(profiles):
    with gzip.open(STORE, 'rt') as file:
        witnesses = json.load(file)
    used = set()

    def visit(m, n, a, b, w, v):
        ml, mr, al, ar = [F(x, D) for x in (m, n, a, b)]
        if 1-ml/2 < TARGET and al >= 3*mr-2:
            return 1
        bounds = profiles.exterior(m, n, a, b)
        if sparse.previous.simple(m, n, a, w, v, bounds, TARGET, sparse.ZERO_RANGE):
            return 1
        key = '/'.join(map(str, (m, n, a, b, w, v)))
        if key in witnesses:
            rows, rhs = convolution.comparisons(m, n, a, b, w, v, profiles.fano(m, n), bounds)
            if ar <= 3*ml/2-1:
                high_deficit = max(0, al-1-mr/2+2*TARGET)
                if high_deficit:
                    rows.append([0]*5 + [-1]*4 + [0]*14)
                    rhs.append(-7*F(w, W)*high_deficit)
            assert transfer.proves(rows, rhs, witnesses[key], m, n, v, target=TARGET)
            used.add(key)
            return 1
        widths = [F(2*(n-m), D) if n-m > 1 else 0,
                  F(b-a, D) if b-a > 1 else 0,
                  F(2*(v-w), W) if v-w > 1 else 0]
        width, axis = max((x, i) for i, x in enumerate(widths))
        assert width > 0
        lower = [m, n, a, b, w, v]
        upper = lower.copy()
        i = 2*axis
        lower[i+1] = upper[i] = (lower[i]+lower[i+1])//2
        return visit(*lower) + visit(*upper)

    total = sum(visit(114*D//125, D, 0, D, i*W//128, (i+1)*W//128)
                for i in range(40))
    assert used == set(witnesses) and len(used) == 6
    return total


if __name__ == '__main__':
    print('Verified sparse S <= 1257/2000 for M >= 114/125 in',
          verify(transfer._profiles()), 'rational rectangles.')
