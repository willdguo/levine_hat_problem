"""Reuse kernel-selected multipliers with RHS valid for the ordinary two-high maximum."""
from fractions import Fraction as F
from pathlib import Path
import gzip
import json
import numpy as np


def weakened(chart,caps):
    import r31_kernel_minimum as kernel
    raw,sg,rhs,cut=kernel.system(chart,caps)
    rhs=rhs.copy();inside=chart[4];fixed_low=inside[2]
    for i,(weight,b) in enumerate(zip(sg,rhs)):
        if any(raw[i]):continue
        if tuple(b)==(1,F(-1,2),0,-1) and sum(abs(x) for x in weight)==1:
            assert max(weight)==1
            if weight[fixed_low]!=1:rhs[i,3]=0
        elif tuple(b)==(4,-2,0,-2):
            assert list(weight)==[int(k not in inside) for k in range(7)]
            rhs[i,3]=0
    return raw,sg,rhs,cut


def build(charts,ind,marks):
    import r26_dense_signed_marks as sd
    import r31_kernel_minimum as kernel
    data=json.loads(gzip.decompress(Path(kernel.__file__).with_name('r31_kernel_minimum_low.json.gz').read_bytes()))
    records=data['0']
    ids=list(map(int,ind[0][17]))
    assert set(ids)==set(map(int,records))
    rows={}
    for i in ids:
        ch=charts[0][i]
        memberships=[kind for kind in (0,1) if i in marks[0,kind]]
        for regime,table in ((0,(1,1)),(1,(sd.SIGNED_CAP,sd.LOW_CAP)),(2,(sd.SIGNED_CAP,sd.CENTER_CAP))):
            if regime and not memberships:continue
            sys0=weakened(ch,[table[k] for k in memberships])
            assert list(records[str(i)])==['1']
            planes=[kernel.plane(sys0,ch,F(1),dual) for dual in records[str(i)]['1']]
            # Native coordinates are 1,M,U,lambda, and lambda=A-U.
            rows[regime,i]=[(h,m,l,u-l) for h,m,u,l in planes]
    width=max(map(len,rows.values()));results=[]
    for s in range(3):
        ar=np.zeros((len(ids),width,4),np.int64)
        for k,i in enumerate(ids):
            pp=rows.get((s,i),rows[0,i]);ar[k,:len(pp)]=pp
        results.append(ar)
    return ids,results,kernel.UNIT
