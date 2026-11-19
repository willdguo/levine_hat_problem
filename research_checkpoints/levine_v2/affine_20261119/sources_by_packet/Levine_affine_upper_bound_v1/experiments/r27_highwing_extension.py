"""Reprice the ordinary high-wing charts below M=19/20."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import gzip
import json

import r26_dense_signed_wide as signed
import r26_dense_four_wide as four
from r26_dense_conditional import constraints,parity_rows
from r26_dense_four_central import CRITICAL_TILTS
from r26_dense_outer_clip import tilted_line,discover
import r27_highwing_price as base
import r27_highwing_marked_two as marked_two

TARGET=F(1261,2000)
MARKS={k:F(5,8) for k in ('1,2,92/2/8','3,5,88/2/8','1,2,92/1/4')}
STORE=Path(__file__).with_suffix('.json.gz')
REGIMES=((F(139,150),F(187,200),F(1,6)),(F(187,200),F(19,20),F(1,8)))


def check(flags, m, n, lam, extra, previous, generate=False):
    counts={2:0,3:0};used=set()
    target=TARGET-4*lam*(F(3,4)-m/8-TARGET)
    for basis,a,h,pairs,selected,label,_ in flags:
        k=len(selected);counts[k]+=1
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        local=min((leader+2-2*m)/16,max(1-x/2+F(k,8)*(3*x/2-1) for x in (m,n)))
        mark=label.rsplit('/',1)[0]
        if mark in MARKS:local=min(local,MARKS[mark])
        if label==marked_two.LABEL and marked_two.START<=m<=n<=marked_two.END and lam==marked_two.PRICE:
            local=min(local,marked_two.CAP)
        if local<=target:continue
        nr,rb=constraints(a,pairs,selected)
        hk=[F(1,6) if i!=a and (i&h).bit_count()%2==0 else F(0) for i in range(1,16)]
        cw=[F(0)]*15
        for j,(x,y) in enumerate(pairs):
            if (x&h).bit_count()%2:
                cw[x-1]=cw[y-1]=F(1,8)+(lam/2 if j not in selected else 0)

        def valid(record):
            t=F(record[0])
            z=[F(record[1].get(str(i),0)) for i in range(24)]
            assert all(0<=int(i)<24 for i in record[1])
            b,s=tilted_line(rows,nr,rb,a,hk,cw,4-k,lam,z,t)
            return max(b+s*m,b+s*n)<=target

        if label in previous and valid(previous[label]):continue
        used.add(label)
        if generate and label not in extra:
            for x in (m,n):
                z,t=discover(rows,nr,rb,a,hk,cw,k,lam,x)
                rec=[str(t),{str(i):str(v) for i,v in enumerate(z) if v}]
                if valid(rec):
                    extra[label]=rec
                    break
        assert label in extra and valid(extra[label]),(m,label,target)
    assert counts=={2:2230,3:497} and used==set(extra)
    assert (F(19,2)+2-2*m)/16<=target
    assert max(1-x/2+F(1,8)*(3*x/2-1) for x in (m,n))<=target
    assert max(F(5,8),min(b+max(s*m,s*n) for _,b,s in CRITICAL_TILTS))<=target
    return len(used)


@lru_cache(None)
def verify():
    with gzip.open(base.STORE,'rt') as f: previous=json.load(f)
    with gzip.open(STORE,'rt') as f: added=json.load(f)
    assert len(added)==len(REGIMES)
    catalogue=list(base.flags())
    marked_two.verify()
    for reg,extra in zip(REGIMES,added):
        m,n,lam=reg
        check(catalogue,*reg,extra,previous)
        cap=TARGET-4*lam*(F(3,4)-m/8-TARGET)
        four.verify(m,n,cap=cap,signed_cap=F(5,8))
    left=min(m for m,n,l in REGIMES);right=max(n for m,n,l in REGIMES)
    signed.verify(left,right,marked_caps=MARKS,four_cap=F(5,8))
    return tuple((m,n) for m,n,_ in REGIMES)


def grid_covered(l,r,p,q):
    import r27_highwing_refund as refund
    m,n=F(l,10000),F(r,10000)
    if not(0<=p<=q<=1 and refund.START<=m<n<=base.END):return False
    if m<REGIMES[0][0]:
        assert refund.END==REGIMES[0][0] and refund.verify()>0
        assert refund.CAP+(1-m)/16<=TARGET
        m=min(n,refund.END)
        if m==n:return True
    cut=REGIMES[-1][1]
    if m<cut:
        intervals=verify()
        assert all(left[1]==right[0] for left,right in zip(intervals,intervals[1:]))
        assert m>=intervals[0][0] and min(n,cut)<=intervals[-1][1]
    if n>cut:
        import r27_dense_highwing as wing
        assert wing.START==cut and wing.END==base.END and wing.signed_upper()<=TARGET
    return True


if __name__=='__main__':
    print('Verified lower wing intervals at',TARGET,verify())
