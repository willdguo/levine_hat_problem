"""Cost of one sixteenth of the low deficit on every high-wing rank-four chart."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import gzip
import json

from r24_anchor_verify import linear_group
from r24_flat_verify import ROOT,physical
from r25_flat_tilt_verify import all_flags
from r26_dense_conditional import constraints,parity_rows
from r26_dense_outer_clip import SIGNED,tilted_line,discover

START,END=F(19,20),F(239,250)
PRICE,CAP=F(1,16),F(403,640)
STORE=Path(__file__).with_name('r27_highwing_price.json.gz')


def flags():
    group=linear_group()
    for key,tag in json.loads((ROOT/'r24_flat_certificates.json').read_text()).items():
        if tag in ('signed','no-cover'):continue
        basis=tuple(map(int,key.split(',')))
        if not physical(basis):continue
        for a,pairs,selected in all_flags(basis,group):
            if len(selected) not in (2,3):continue
            for h in range(1,16):
                if (h&a).bit_count()%2 or any(not ((h&pairs[j][0]).bit_count()%2) for j in selected):continue
                label=f'{key}/{a}/{h}/'+','.join(map(str,selected))
                yield basis,a,h,pairs,selected,label,None


def check(catalogue,certificates,generate=False):
    signed=set(json.loads(SIGNED.read_text()))
    counts={2:0,3:0}
    used=set()
    for basis,a,h,pairs,selected,label,_ in catalogue:
        k=len(selected);counts[k]+=1
        if label.rsplit('/',1)[0] in signed:continue
        rows=parity_rows(basis)
        leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        raw=(leader+2-2*START)/16
        elementary=max(1-x/2+F(k,8)*(3*x/2-1) for x in (START,END))
        if min(raw,elementary,F(3,4)-START/8)<=CAP:continue
        used.add(label)
        normals,rhs=constraints(a,pairs,selected)
        inn=[F(1,6) if x!=a and (x&h).bit_count()%2==0 else F(0) for x in range(1,16)]
        ext=[F(0)]*15
        for i,(x,y) in enumerate(pairs):
            if (x&h).bit_count()%2:ext[x-1]=ext[y-1]=F(1,8)+(PRICE/2 if i not in selected else 0)

        def valid(record):
            theta=F(record[0])
            z=[F(record[1].get(str(i),0)) for i in range(24)]
            assert all(0<=int(i)<24 for i in record[1])
            c,s=tilted_line(rows,normals,rhs,a,inn,ext,4-k,PRICE,z,theta)
            return max(c+s*START,c+s*END)<=CAP

        if generate and label not in certificates:
            for endpoint in (START,END):
                z,theta=discover(rows,normals,rhs,a,inn,ext,k,PRICE,endpoint)
                record=[str(theta),{str(i):str(w) for i,w in enumerate(z) if w}]
                if valid(record):
                    certificates[label]=record
                    break
        assert label in certificates and valid(certificates[label]),label
    assert counts=={2:2230,3:497} and used==set(certificates)
    assert (F(19,2)+2-2*START)/16<=CAP
    return len(used)


@lru_cache(None)
def verify():
    with gzip.open(STORE,'rt') as f:
        data=json.load(f)
    return check(flags(),data)


if __name__=='__main__':
    print('Verified priced ordinary wing flags',verify(),CAP)
