"""Rational averaging of the signed four-high comparisons in the unrounded dense case."""
import argparse
from fractions import Fraction as F
from pathlib import Path
import json

import numpy as np
import r25_dense_deficit_verify as previous
import r25_flat_trade_verify as trade
from r25_dense_four_ordinary import REGIMES

TARGET=F(321,500)
STORE=Path(__file__).with_name('r25_dense_signed_moments.json')
SCALE=10000

def local_caps(data,left,right,regimes=REGIMES):
    den,coeff,sizes=data
    m,n=F(left,SCALE),F(right,SCALE)
    assert max(abs(int(coeff.max())),abs(int(coeff.min())))*4*SCALE<2**61
    vals=np.maximum(SCALE*coeff[...,0]+left*coeff[...,1],
                    SCALE*coeff[...,0]+right*coeff[...,1]).min(axis=2)
    result={}
    for t in previous.TILTS:
        j=min(1,int(8*t))
        f=8*t-j
        assert int(np.abs(vals).max())*f.denominator<2**61
        blend=(f.denominator-f.numerator)*vals[:,j]+f.numerator*vals[:,j+1]
        omitted=((3-6*t)*F(48,5)+6+60*t-6*m)/48
        assert n+14*F(9,16)<=F(48,5)
        for k in (2,3,4):
            result[t,k]=max(omitted,F(int(blend[sizes==k].max()),SCALE*int(den)*f.denominator))
    if m>=previous.LEFT and n<=previous.RIGHT:
        result[previous.TILT,4]=previous.CAP
    for a,b,t,cap in regimes:
        if a<=m and n<=b:
            result[t,4]=min(result.get((t,4),F(1)),cap)
    return result

def run(generate, *, target=TARGET, store=STORE, regimes=REGIMES,
        last=8650, minimum_tilt=F(1,4)):
    data=previous.base.build()
    profiles,_,_=trade.local_profiles()
    assert trade.DEN%SCALE==0
    scale_factor=trade.DEN//SCALE
    saved={} if generate else json.loads(store.read_text())
    count=0; worst=F(0)
    def cover(left,right):
        nonlocal worst,count
        m,n=F(left,SCALE),F(right,SCALE)
        local=local_caps(data,left,right,regimes)
        tilts=tuple(sorted({F(0)}|{t for t,k in local if t>=minimum_tilt and k==4}))
        trade_bounds=trade.interval_bounds(profiles,left*scale_factor,right*scale_factor)
        def split(a,b,level):
            nonlocal worst,count
            key='/'.join(map(str,(left,right,a,b)))
            z=saved.get(key)
            if generate or z is not None:
                rows,rhs=previous.lp(m,n,a,b,local,direct_tilts=tilts)
                # All seven quotient positions are a sum-free marked Fano sample,
                # with its ordinary low deficit split between H and C.
                for (k,i),bound in trade_bounds.items():
                    row=[0]*previous.N
                    row[k]=bound
                    row[5+k]=row[10+k]=-1
                    row[15+k]=-trade.TILTS[i]
                    rows.append(row)
                    rhs.append(0)
                if generate:z=previous.discover(rows,rhs)
                score=previous.certify(rows,rhs,z)
                if score<=target:
                    if generate:saved[key]=z
                    worst=max(worst,score); count+=1
                    return True
                assert generate,(key,score)
            if level==12:return False
            mid=(a+b)/2
            return split(a,mid,level+1) and split(mid,b,level+1)
        if split(F(1,2),F(1),0):
            return
        assert right-left>1,(left,right)
        if generate:
            prefix='/'.join(map(str,(left,right)))+'/'
            for key in [key for key in saved if key.startswith(prefix)]:
                del saved[key];count-=1
        mid=(left+right)//2
        cover(left,mid);cover(mid,right)
    for left in range(7360,last,10):
        cover(left,left+10)
        if generate and left%100==0:print(left,count,float(worst),flush=True)
    assert count==len(saved)
    if generate:store.write_text(json.dumps(saved,separators=(',',':'))+'\n')
    print('Certified dense bound',target,'on',count,'rectangles; worst upper',worst,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--generate',action='store_true')
    run(parser.parse_args().generate)
