"""Exact weighted rank-four comparisons when every high pair is in one affine hyperplane.

The default replay checks rational certificates. Use --generate to rediscover
them with SciPy. The fifteen positions are ordered as in r24_flat_rank4.cpp.
"""
import argparse
from fractions import Fraction as F
import json
from pathlib import Path

import numpy as np

from r24_anchor_verify import check_dual, discover, flags, linear_group
from r24_flat_verify import ROOT, SIMPLEX, lift, physical, span


# (M lower, M upper, tilt, local upper scores for k=2,3,4)
REGIMES = (
    (F(57,80), F(147,200), F(0), (F(319,500), F(651,1000), F(16,25))),
    (F(147,200), F(3,4), F(0), (F(641,1000), F(657,1000), F(323,500))),
    (F(3,4), F(31,40), F(1,8), (F(165,256), F(21,32), F(827,1280))),
    (F(31,40), F(4,5), F(1,4), (F(647,1000), F(327,500), F(161,250))),
)
CERTIFICATE = Path(__file__).with_name('r25_dense_certificates.json')


def check_basis(basis, group, certificates, generate):
    lifts = [lift(s) for s in span(basis)]
    words = np.bitwise_xor.outer(lifts, SIMPLEX)
    rows = 1 - 2*((words[:, :, None] >> np.arange(15)) & 1)
    leader = F(int(rows.sum(axis=2).max(axis=1).sum()), len(lifts))
    units = np.eye(15, dtype=int)
    counted = duals = 0
    for a, pairs, high in flags(basis, group):
        anchor = units[a-1]
        lhs = [tuple(int(x) for x in u-anchor) for u in units]
        lhs.extend((tuple(map(int, -anchor)), tuple(map(int, anchor))))
        pair_rhs = []
        for j,(b,c) in enumerate(pairs):
            u = anchor + units[b-1] + units[c-1]
            lhs.append(tuple(map(int, -u if j in high else u)))
            pair_rhs.append(F(-2 if j in high else 2))
        for h in range(1, 16):
            if (h & a).bit_count() % 2:
                continue
            if any((h & pairs[j][0]).bit_count() % 2 == 0 for j in high):
                continue
            # The six off-anchor positions in the kernel carry weight 1/12.
            # The eight outside the kernel carry weight (1/2-tilt)/8.
            for regime, (lo,hi,tilt,caps) in enumerate(REGIMES):
                cap = caps[len(high)-2]
                counted += 1
                # Bound the six kernel scores by 6*(1-M/2) and the
                # whole off-anchor sum by leader-M.
                if (3-6*tilt)*leader + 6 + 60*tilt - 6*lo <= 48*cap:
                    continue
                objective = [F(3-6*tilt if (h & i).bit_count() % 2 else 4)
                             for i in range(1, 16)]
                objective[a-1] = 12*tilt
                target = 48*cap-24*tilt
                rhs = [F(0)]*15 + [-lo, hi] + pair_rhs
                key = '/'.join((','.join(map(str,basis)), str(a), str(h),
                                ','.join(map(str,high)), str(regime)))
                if generate:
                    z = discover(rows, lhs, rhs, objective)
                    certificates[key] = {j:str(x) for j,x in enumerate(z) if x}
                else:
                    z = [F(0)]*len(lhs)
                    for j,x in certificates[key].items():
                        z[int(j)] = F(x)
                if not check_dual(rows, lhs, rhs, objective, target, z):
                    raise AssertionError((key, cap, tilt))
                duals += 1
    return counted, duals


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate', action='store_true')
    generate = parser.parse_args().generate
    catalogue = json.loads((ROOT/'r24_flat_certificates.json').read_text())
    certificates = {} if generate else json.loads(CERTIFICATE.read_text())
    assert len(catalogue) == 212
    group = linear_group()
    counted = duals = 0
    for key, kind in catalogue.items():
        if kind in ('no-cover', 'signed'):
            continue
        basis = tuple(map(int, key.split(',')))
        if not physical(basis):
            continue
        n, m = check_basis(basis, group, certificates, generate)
        counted += n
        duals += m
    assert len(certificates) == duals
    if generate:
        CERTIFICATE.write_text('{\n'+',\n'.join(
            json.dumps(key)+':'+json.dumps(v, separators=(',',':'))
            for key,v in certificates.items())+'\n}\n')
    print(f'Checked {counted} weighted cases, including {duals} rational duals.')


if __name__ == '__main__':
    main()
