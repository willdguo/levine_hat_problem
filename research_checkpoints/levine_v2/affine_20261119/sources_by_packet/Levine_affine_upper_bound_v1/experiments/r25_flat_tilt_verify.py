"""Weighted high and low signed deficits on an anchored rank-four chart."""
import argparse
from fractions import Fraction as F
import json
from pathlib import Path

import numpy as np

import r24_anchor_verify as anchor
from r25_flat_sparse_verify import singleton_flags


LOW,HIGH=F(7,10),F(23,25)
SAVE=Path(__file__).with_name('r25_flat_tilt_certificates.json')
# Each tuple is M left, M right, intercept and slope of a lower bound on H/2+L.
# At k=0 the calculation verifies the upper cap 159/250 for the score.
PIECES={
    0: [(LOW,F(91,125), 7*(1-F(159,250)),F(-7,2))],
    1: [(LOW,F(18,25),F(3,5),F(-3,4)),(F(18,25),F(39,50),F(7,9),F(-1))],
    2: [(LOW,F(153,200),F(9,100),F(0)),(F(153,200),HIGH,F(1,4),F(-1,4))],
    3: [(LOW,F(9,10),F(9,80),F(0)),(F(9,10),HIGH,F(9,8),F(-9,8))],
    4: [(LOW,F(217,300),F(-9,10),F(3,2)),(F(217,300),F(163,200),F(37,200),F(0)),
        (F(163,200),HIGH,F(1),F(-1))],
}


def raw_ok(leader,k,l,r,A,B):
    # Since H,L>=0, H/2+L >= min(1/2,1)(H+L) for k>0.
    factor=F(1,2) if k else F(1)
    return all(factor*(k*m+(7-k)*(1-m/2)-(leader-m)/2)>=A+B*m for m in (l,r))


def all_flags(basis,group):
    stabilizer=anchor.stabilizer(group,basis)
    seen=set()
    for a in range(1,16):
        if a not in seen:
            seen.update(stabilizer[:,a])
            yield a,[(i,i^a) for i in range(1,16) if i<(i^a)],[]
    for a,pairs,j in singleton_flags(basis,group):
        yield a,pairs,[j]
    yield from anchor.flags(basis,group)


def run(generate):
    du=json.loads(SAVE.read_text()) if SAVE.exists() else {}
    used={}
    G=anchor.linear_group()
    catalogue=json.loads((anchor.ROOT/'r24_flat_certificates.json').read_text())
    for k,pieces in PIECES.items():
        for l,r,A,B in pieces:
            assert raw_ok(F(48,5),k,l,r,A,B)
    assert 14*F(9,16)+HIGH<F(48,5)
    U=np.eye(15,dtype=np.int64)
    cases=verified=0
    failed=[]
    for name,kind in catalogue.items():
        basis=tuple(map(int,name.split(',')))
        if kind in ('signed','no-cover') or not anchor.physical(basis):
            continue
        words=np.bitwise_xor.outer([anchor.lift(s) for s in anchor.span(basis)],anchor.SIMPLEX)
        rows=1-2*((words[:,:,None]>>np.arange(15))&1)
        leader=F(int(rows.sum(axis=2).max(axis=1).sum()),len(rows))
        for a,pairs,high in all_flags(basis,G):
            k=len(high)
            anc=U[a-1]
            cs=list(U-anc)+[-anc,anc]
            pair_rhs=[]
            for j,(b,c) in enumerate(pairs):
                sign=-1 if j in high else 1
                cs.append(sign*(anc+U[b-1]+U[c-1]))
                pair_rhs.append(2*sign)
            high_pts={p for j in high for p in pairs[j]}
            for z,(l,r,A,B) in enumerate(PIECES[k]):
                cases+=1
                if raw_ok(leader,k,l,r,A,B):
                    continue
                obj=[F(1,2) if p in high_pts else F(1) for p in range(1,16)]
                obj[a-1]=2*B+7-2*k
                upper=2*(7-k-A)
                rhs=[F(0)]*15+[-l,r]+pair_rhs
                key='/'.join([name,str(a),','.join(map(str,high)),str(z)])
                ww=[F(0)]*len(rhs)
                for i,w in du.get(key,{}).items():
                    ww[int(i)]=F(w)
                if generate and (key not in du or not anchor.check_dual(rows,cs,rhs,obj,upper,ww)):
                    ww=anchor.discover(rows,cs,rhs,obj)
                    du[key]={str(i):str(x) for i,x in enumerate(ww) if x}
                used[key]=du[key]
                if not anchor.check_dual(rows,cs,rhs,obj,upper,ww):
                    failed.append((key,l,r,A,B))
                verified+=1
    assert len(used)==verified
    if not generate:
        assert used==du
    if generate:
        SAVE.write_text(json.dumps(used,separators=(',',':'),sort_keys=True)+'\n')
    assert not failed,failed
    print('Checked',cases,'weighted local pieces and',verified,'exact duals.')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--generate',action='store_true')
    run(parser.parse_args().generate)
