"""Exact four-high local caps covering 4/5 <= M <= 22/25."""

import argparse
from fractions import Fraction as F
import json
from pathlib import Path

import numpy as np

from r24_anchor_verify import check_dual, discover
from r24_flat_verify import lift, physical, SIMPLEX, span
from r25_signed_dense import verify_regimes
from r25_signed_dense_four_catalogue import four_high_orbits


ROOT = Path(__file__).resolve().parent
ORDINARY = ROOT / 'r25_signed_dense_upper_ordinary.json'
SIGNED = ROOT / 'r25_signed_dense_upper_orientations.json'
BOUND = F(3199,5000)
REGIMES = tuple((F(a,1000), F(b,1000), F(t,128)) for a,b,t in
                [(800,810,37), (810,817,39), (817,829,41), (829,840,43),
                 (840,863,47), (863,880,50)])
RECTANGLES = tuple((F(a,1000),F(b,1000),F(t,64),F(u,64)) for a,b,t,u in
                   [(798,817,17,20), (812,840,19,22), (835,863,21,24), (858,880,23,26)])


def inequalities(lo,hi,tilt):
    units = np.eye(15,dtype=np.int64)
    anchor = units[0]
    normals = [*list(units-anchor), -anchor, anchor]
    rhs = [F(0)]*15 + [-lo,hi]
    for b in range(2,16,2):
        sign = 1 if b < 8 else -1
        normals.append(sign*(anchor+units[b-1]+units[b]))
        rhs.append(F(2*sign))
    obj = [12*tilt] + [F(4)]*6 + [3-6*tilt]*8
    return normals,rhs,obj


def check_ordinary(generate):
    cert = {} if generate else json.loads(ORDINARY.read_text())
    checked = 0
    for basis,kind in four_high_orbits():
        if kind == 'new-signed':
            continue
        key = ','.join(map(str,basis))
        members = span(basis)
        words = np.bitwise_xor.outer([lift(s) for s in members],SIMPLEX)
        rows = 1 - 2*((words[:,:,None] >> np.arange(15)) & 1)
        leader = F(int(rows.sum(axis=2).max(axis=1).sum()),len(members))
        for idx,(lo,hi,t) in enumerate(REGIMES):
            # The older signed cases allow any omitted anchor. Combining their
            # off-anchor sum with the low kernel inequalities gives this leader.
            raw = F(14*9,16) + hi if kind == 'old-signed' else leader
            if ((3-6*t)*raw + 6+60*t-6*lo)/48 <= BOUND:
                continue
            assert kind == 'ordinary'
            normals,rhs,obj = inequalities(lo,hi,t)
            target = 48*BOUND - 24*t
            ident = str(idx)+'/'+key
            if generate:
                dual = discover(rows,normals,rhs,obj)
                if not check_dual(rows,normals,rhs,obj,target,dual):
                    assert not physical(basis),(ident,lo,hi,t)
                    cert[ident] = 'no-cover'
                else:
                    cert[ident] = {str(j):str(x) for j,x in enumerate(dual) if x}
            record = cert[ident]
            if record == 'no-cover':
                assert not physical(basis)
            else:
                dual = [F(record.get(str(j),0)) for j in range(len(rhs))]
                assert check_dual(rows,normals,rhs,obj,target,dual), ident
            checked += 1
    assert checked == len(cert)
    if generate:
        ORDINARY.write_text(json.dumps(cert,separators=(',',':'))+'\n')
    print(f'Checked {checked} ordinary four-high certificates up to M=22/25.')


def check_signed():
    for left,right,t in REGIMES:
        assert any(a <= left <= right <= b and u <= t <= v for a,b,u,v in RECTANGLES)
    endpoints = [(t,a,b,BOUND) for a,b,u,v in RECTANGLES for t in (u,v)]
    cert = json.loads(SIGNED.read_text())
    verify_regimes(endpoints,cert)
    print('Checked all signed rectangle endpoints by physical graph and orientation.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate',action='store_true')
    args = parser.parse_args()
    check_ordinary(args.generate)
    check_signed()
