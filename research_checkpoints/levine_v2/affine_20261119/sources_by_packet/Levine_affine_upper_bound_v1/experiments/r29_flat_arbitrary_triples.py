"""A high triple at any anchor m costs at most (M-m)/4 above 5/8 when M <= 5/6."""
import gzip
import json
from fractions import Fraction as F
from math import lcm
from pathlib import Path

import numpy as np

import r25_signed_triple as flags

STORE = Path(__file__).with_suffix('.json.gz')


def verify():
    with gzip.open(STORE, 'rt') as file:
        cert = json.load(file)
    original = json.loads((flags.ROOT/'r25_signed_triple_certificates.json').read_text())
    expected = {key for key, evidence in original.items() if evidence != 'no-cover'}
    assert set(cert) == expected and len(cert) == 477
    units = np.eye(15, dtype=np.int64)
    anchor = units[0]
    outside = units[7:].sum(axis=0)
    normals = [*units, -anchor]
    m_terms = [-1]*15+[0]
    rhs = [F(0)]*15+[-F(3, 4)]
    for i, (x, y) in enumerate(flags.PAIRS):
        sign = -1 if i < 4 else 1
        normals.append(sign*(anchor+units[x-1]+units[y-1]))
        m_terms.append(0)
        rhs.append(2*sign)
    for label, sparse in cert.items():
        basis = tuple(map(int, label.split(','))) if label else ()
        dual = [F(0)]*len(rhs)
        for i, num, den in sparse:
            assert 0 <= i < len(rhs) and not dual[i] and num > 0 and den > 0
            dual[i] = F(num, den)
        weights = outside+2*anchor-np.array(dual, dtype=object)@np.array(normals)
        den = lcm(*(F(x).denominator for x in weights))
        integral = np.array([int(x*den) for x in weights], dtype=np.int64)
        words = np.bitwise_xor.outer([flags.lift(s) for s in flags.span(basis)], flags.SIMPLEX)
        signs = 1-2*((words[:, :, None]>>np.arange(15))&1)
        assert sum(abs(int(v)) for v in integral)*len(words) < 2**62
        support = F(int((signs@integral).max(axis=1).sum()), den*len(words))
        support += sum(a*b for a, b in zip(dual, rhs))
        slope = -2-sum(a*b for a, b in zip(dual, m_terms))
        assert support+max(F(3, 4)*slope, F(5, 6)*slope) <= 5, label
    return len(cert)


if __name__ == '__main__':
    print('Verified the arbitrary-anchor high-triple estimate on', verify(), 'physical flags.')
