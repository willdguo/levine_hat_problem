"""Keep the kernel score in the quarter-price low-deficit return."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import gzip
import json

from r26_dense_conditional import constraints,parity_rows
from r26_dense_outer_clip import tilted_line,discover
import r26_dense_signed_marks as signed
import r26_signed_anchor_four as four
import r27_highwing_marked_two as two
import r27_highwing_price as base

TARGET=F(1261,2000)
START,END=F(114,125),F(139,150)
PRICE,CAP=F(1,4),F(5,8)
MARKS={'1,2,92/1/8','1,2,92/1/4','1,2,92/2/8','1,2,92/2/9','3,5,88/2/8'}
STORE=Path(__file__).with_suffix('.json.gz')


def check(catalogue,m,n,extra,previous,generate=False):
    used=set();counts={2:0,3:0}
    for basis,a,h,pairs,selected,label,_ in catalogue:
        k=len(selected);counts[k]+=1
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        elementary=max(1-x/2+F(k,8)*(3*x/2-1) for x in (m,n))
        if min((leader+2-2*m)/16,elementary)<=CAP:continue
        if label.rsplit('/',1)[0] in MARKS or label==two.LABEL:continue
        nr,rb=constraints(a,pairs,selected)
        inner=[F(1,3) if i!=a and (i&h).bit_count()%2==0 else F(0) for i in range(1,16)]
        exterior=[F(0)]*15
        for j,(x,y) in enumerate(pairs):
            if (x&h).bit_count()%2:
                exterior[x-1]=exterior[y-1]=F(1,8)+(PRICE/2 if j not in selected else 0)

        def valid(rec):
            t=F(rec[0]);z=[F(rec[1].get(str(i),0)) for i in range(24)]
            assert all(0<=int(i)<24 for i in rec[1])
            b,s=tilted_line(rows,nr,rb,a,inner,exterior,4-k,PRICE,z,t)
            return max(b+s*x-(1-x/2)/2 for x in (m,n))<=CAP

        if label in previous and valid(previous[label]):continue
        used.add(label)
        if generate and label not in extra:
            for x in (m,n):
                z,t=discover(rows,nr,rb,a,inner,exterior,k,PRICE,x)
                rec=[str(t),{str(i):str(v) for i,v in enumerate(z) if v}]
                if valid(rec):
                    extra[label]=rec
                    break
        assert label in extra and valid(extra[label]),(label,m,n)
    assert counts=={2:2230,3:497} and used==set(extra)
    assert (F(19,2)+2-2*m)/16<=CAP
    assert max(1-x/2+F(1,8)*(3*x/2-1) for x in (m,n))<=CAP
    return len(used)


@lru_cache(None)
def verify():
    extra=json.loads(gzip.decompress(STORE.read_bytes()))
    old=json.loads(gzip.decompress(base.STORE.read_bytes()))
    count=check(base.flags(),START,END,extra,old)
    assert four.START<=START<=END<=four.END
    four.verify()
    signed.verify(m=START,n=END,cap=CAP,only=MARKS)
    assert two.PRICE<=PRICE and two.verify(START,END,CAP)<=CAP
    return count


def grid_covered(l,r,p,q):
    m,n=F(l,10000),F(r,10000)
    if not(0<=p<=q<=1 and START<=m<n<=END):return False
    assert verify()>0 and CAP+(1-m)/16<=TARGET
    return True


if __name__=='__main__':print('Verified retained-kernel quarter-price bound',START,END,verify())
