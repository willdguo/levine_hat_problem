"""Exact clipped all-four-high bound on .93 <= M <= .95."""
from fractions import Fraction as F
import json

import numpy as np

from r24_anchor_verify import check_dual
from r24_flat_verify import lift,physical,SIMPLEX,span
from r25_signed_dense_four_catalogue import four_high_orbits
from r25_signed_dense_kernel import ORDINARY
from r25_signed_dense_upper import inequalities
from r26_dense_signed_wide import END, FOUR_CAP, START

CAP=F(63,100)


def verify(start=START,end=END,cap=CAP,signed_cap=FOUR_CAP):
    cert=json.loads(ORDINARY.read_text())
    totals=[0,0,0,0]
    for basis,kind in four_high_orbits():
        if kind=='new-signed':
            assert signed_cap<=cap
            totals[0]+=1;continue
        key=','.join(map(str,basis))
        records=[cert[f'{j}/{key}'] for j in range(9) if f'{j}/{key}' in cert]
        if 'no-cover' in records:
            assert not physical(basis);totals[1]+=1;continue
        words=np.bitwise_xor.outer([lift(s) for s in span(basis)],SIMPLEX)
        rows=1-2*((words[:,:,None]>>np.arange(15))&1)
        leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        raw=end+14*F(9,16) if kind=='old-signed' else leader
        if min(((3-6*t)*raw+6+60*t-6*start)/48 for t in (F(0),F(1,2)))<=cap:
            totals[2]+=1;continue
        assert kind=='ordinary'
        def proves(rec):
            t=F(rec[0]);assert 0<=t<=F(1,2)
            z=[F(rec[1].get(str(i),0)) for i in range(24)]
            n,r,w=inequalities(start,end,t)
            return check_dual(rows,n,r,w,48*cap-24*t,z)
        assert any(proves(rec) for rec in reversed(records)),key
        totals[3]+=1
    assert sum(totals)==902
    print(f'All 902 four-high orbits verified on [{start},{end}] at cap {cap}:',totals,flush=True)


if __name__=='__main__':verify()
