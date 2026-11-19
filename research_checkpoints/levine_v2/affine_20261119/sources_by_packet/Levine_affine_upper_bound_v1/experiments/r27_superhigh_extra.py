"""Declared superhigh counts on the exceptional three-high local support."""
from functools import lru_cache
from fractions import Fraction as F
import json
from math import lcm
from pathlib import Path

import numpy as np

from r24_signed_rank4 import graphs
from r26_dense_conditional import constraints, parity_rows
from r26_dense_declare_low import EXTRA

STORE=Path(__file__).with_suffix('.json')
BASIS=(3,9,17,2016)
PAIRS=[(v,v+1) for v in range(2,16,2)]
SELECTED=(4,5,6)
MAX_MASS=F(15,128)


@lru_cache(None)
def lines():
    """For each count pattern replay affine bounds on (K+T-price*L)/2."""
    assert EXTRA=='3,9,17,2016/1/8/4,5,6'
    registers=json.loads(STORE.read_text())
    units=np.eye(15,dtype=np.int64)
    regular,rhs=constraints(1,PAIRS,SELECTED)
    rows=parity_rows(BASIS)
    kernel=np.asarray([F(1,6) if 2<=j<=7 else F(0) for j in range(1,16)],dtype=object)
    output={}
    for price in (F(1,4),F(1,2)):
        base=np.asarray([F(1,8)+price/2 if j in (8,9) else F(1,8) if j>=8 else F(0)
                         for j in range(1,16)],dtype=object)
        for mask in range(8):
            signs=[-1 if mask>>j&1 else 1 for j in range(3)]
            marks=[s*(2*(units[PAIRS[j][0]-1]+units[PAIRS[j][1]-1])-units[0])
                   for s,j in zip(signs,SELECTED)]
            normals=np.vstack((regular,marks,-kernel))
            intercepts=np.asarray([*rhs,*[2*s for s in signs],0],dtype=object)
            bounded=set()
            for encoded in registers[f'{price}/{mask}']:
                dual=np.asarray([F(encoded.get(str(i),0)) for i in range(28)],dtype=object)
                assert min(dual)>=0 and all(0<=int(i)<28 for i in encoded)
                v=base-dual@normals
                den=lcm(*(x.denominator for x in v))
                vec=np.array([int(x*den) for x in v],dtype=np.int64)
                assert sum(abs(int(x)) for x in vec)*len(rows)<2**62
                residual=F(int((rows@vec).max(1).sum()),len(rows)*den)
                intercept=(residual+dual@intercepts-price)/2
                slope=(dual[16]-dual[15]+price/2)/2
                kernel_slope=(1-dual[-1])/2
                bounded.add((intercept,slope,kernel_slope))
            assert bounded
            output[price,mask]=tuple(sorted(bounded))
    assert len(registers)==len(output)==16
    return output


@lru_cache(65536)
def caps(m,n,lo,hi,tilt,price):
    best=[]
    for mask in range(8):
        upper=[]
        for b,s,h in lines()[price,mask]:
            b=(1-2*tilt)*b+tilt/2
            s=(1-2*tilt)*s+tilt/4
            h=(1-2*tilt)*h+tilt
            upper.append(b+max(s*m,s*n)+max(h*lo,h*hi))
        best.append(min(upper))
    return tuple(max(v for mask,v in enumerate(best) if mask.bit_count()==j) for j in range(4))


@lru_cache(None)
def verify():
    lines()
    total=0
    for edges in graphs(BASIS):
        thirds=[set(edges[j-1])&set(edges[j]) for j in (10,12,14)]
        assert all(len(pair)==1 for pair in thirds) and len(set.union(*thirds))==3
        total+=1
    assert total==32792
    assert 4*F(3,8)**3*F(5,6)*F(4,6)==MAX_MASS
    assert max(4*F(2,7)**3,4*F(1,3)**3*F(6,7)*F(5,7),F(1,9))<=MAX_MASS
    return total


if __name__=='__main__':
    print('Replayed all superhigh cut supports and',verify(),'physical triangle colorings.')
