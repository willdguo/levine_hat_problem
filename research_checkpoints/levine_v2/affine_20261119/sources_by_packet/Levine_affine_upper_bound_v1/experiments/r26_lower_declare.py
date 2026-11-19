"""Lower-coefficient declared-low comparison with the original physical high marks."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import json
from pathlib import Path

import numpy as np

import r26_conditional_verify as base
from r26_dense_conditional import constraints,parity_rows
from r26_dense_declare_low import (EXTRA,LAM,SIGNED_TWO,SIGNED_THREE,STORE,SUPPLEMENT,
                                  all_failure_floor,missing,weights)
from r26_dense_four_central import CRITICAL,CRITICAL_TILTS,critical_probability
from r26_dense_kernel_type import inner_type
from r26_dense_outer_clip import tilted_line
from r26_flat_erasure import odd_four_floor
from r26_flat_erasure_two import rank_two_odd_four_floor
from r26_half_anchor_declare import DATA,tasks
from r26_wide_critical import ordinary_cap

START,END=F(893,1250),F(19,20)
CENTER_START,CENTER_END=F(77,100),F(22,25)
WIDE=Path(__file__).with_suffix('.json')
SIGNED_K2=F(121,192)
SIGNED_TWO_TYPES={inner_type(tuple(map(int,b.split(','))),int(a),int(h))
                  for b,a,h in (key.split('/') for key in SIGNED_TWO-SIGNED_THREE)}


@lru_cache(None)
def verify():
    sources=[json.loads(f.read_text()) for f in (STORE,SUPPLEMENT,DATA,WIDE)]
    count=Counter();signed_types=set();used=set()
    for basis,a,h,pairs,chosen,label,kind in tasks():
        k=len(chosen);count[k,kind]+=1
        if kind=='signed' and k==2 and label.rsplit('/',1)[0] not in SIGNED_THREE:
            signed_types.add(inner_type(basis,a,h))
        if kind in ('signed','critical'):continue
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        nr,rb=constraints(a,pairs,chosen)
        extra=label==EXTRA
        assert extra==(kind=='extra')
        for lam in ((LAM,F(1,2)) if extra else (LAM,)):
            hk,ck=weights(a,h,pairs,chosen,lam)
            key=f'{lam}/{label}'
            if key in sources[-1]:used.add(key)
            lines=[] if extra else [((leader+2)/16,-F(1,8)),(1-F(k,8),-F(1,2)+F(3*k,16)),
                                     (F(3,4),-F(1,8))]
            for source in sources:
                for raw,z in source.get(key,[]):
                    t=F(raw)
                    if extra and t:continue
                    mult=[F(z.get(str(i),0)) for i in range(24)]
                    lines.append(tilted_line(rows,nr,rb,a,hk,ck,4-k,lam,mult,t))
            domains=((START,END,F(3,4)-lam/16,-F(1,8)),) if extra else (
                (START,F(3,4),F(23,32),-F(1,8)),(F(3,4),END,F(5,8),F(0)))
            for lo,hi,b,s in domains:
                assert missing([(x,y-s) for x,y in lines],lo,hi,b) is None,(key,lo,hi)
    assert count=={(2,'ordinary'):2204,(3,'ordinary'):484,(2,'critical'):14,(3,'critical'):6,
                   (2,'signed'):12,(3,'signed'):6,(3,'extra'):1}
    # The omitted leader and the two legacy signed spaces obey 23/32-M/8.
    assert F(19,2)+2==16*F(23,32)
    assert 14*F(9,16)+2+END<=16*F(23,32)
    assert signed_types==SIGNED_TWO_TYPES
    assert used==set(sources[-1])
    return tuple(sorted(signed_types))


def verify_signed():
    from r26_signed_anchor_orientation import verify as orientation
    knots=(START,F(735,1000),CENTER_START,CENTER_END,END)
    for lo,hi in zip(knots,knots[1:]):
        orientation(lo,hi,{k:SIGNED_K2 for k in sorted(SIGNED_TWO-SIGNED_THREE)},alpha=0)
        orientation(lo,hi,{'1,2,92/1/4':F(5,8)},alpha=0)
    orientation(START,END,{k:F(23,32) for k in ('1,2,92/2/8','3,5,88/2/8')},
                alpha=0,anchor_price=F(1,8))
    from r26_dense_signed_marks import SIGNED,SIGNED_CAP,verify as all_marks
    all_marks(SIGNED,START,F(716,1000),SIGNED_CAP)


def jensen_rows(m,n,p,q,target,local):
    """Uniform conditional Jensen rows, in the existing twenty-one global columns."""
    if not START<=m<=n<=END:return [],[]
    if CENTER_START<=m<=n<=CENTER_END and n>CENTER_START:return [],[]
    ordinary=ordinary_cap(m,n)
    raw=[]
    for k in range(4):
        val=max(1-x/2+k*(3*x/2-1)/8 for x in (m,n))
        raw.append(max(F(0),min(val,local.get((F(0),k),val))-ordinary))
    odd=max(odd_four_floor(m,n,p,q,target),rank_two_odd_four_floor(m,n,p,q,target))
    old=critical_probability(m,n,p,target)
    failure=max(all_failure_floor(odd,q),(F(6,7)-old)*F(7,5))
    cap=min(F(3,4),F(6,7)-F(3,4)*failure)
    # The extra chart gives j <= 3/4-M/8-lambda/16+lambda L/2.
    # Its constant excess vanishes at lambda=1/2 over the whole range.
    extra=max(F(0),F(3,4)-m/8-F(1,64)-ordinary)
    two=(((2,raw[2]),),((2,max(F(0),SIGNED_K2-ordinary)),(12,F(1,8))))
    three=(((3,raw[3]),),((13,F(1,4)),),((3,extra),(13,F(1,8))))
    rows=[];limits=[]
    for t,b,s in CRITICAL_TILTS:
        excess=max(F(0),b+max(s*m,s*n)-ordinary)
        ceiling=ordinary+excess*cap/(1-2*t+2*t*cap)
        for cs2 in two:
            for cs3 in three:
                row=[F(0)]*21;row[20]=1
                for i,c in ((0,raw[0]),(1,raw[1]),*cs2,*cs3):row[i]-=c
                rows.append(row);limits.append(ceiling)
    return rows,limits


def local_groups(groups,intervals,m,n):
    if not START<=m<=n<=END:return groups
    ordinary=ordinary_cap(m,n);u0=F(1,2)+m/4;u1=F(1,2)+n/4
    critical=set(CRITICAL.values())
    out=[]
    for (tag,block),(lo,hi,_,_),types in zip(groups,intervals,intervals.types):
        rows=[];types=set(types)
        if lo>=2*ordinary-u0:
            for k in (2,3):
                for lam in (F(1,4),F(1,2)):
                    non=ordinary
                    if k==2 and types&SIGNED_TWO_TYPES:non=max(non,SIGNED_K2)
                    if k==3 and 3855 in types:non=max(non,F(3,4)-m/8-lam/16)
                    for t in (F(0),F(2,15),F(1,6),F(1,4)):
                        # For j-lambda*L/2 <= non, the tilted form has upper
                        # (1-2t)non+t(H+u). For a structural flag drop L>=0.
                        cap=(1-2*t)*non+t*(hi+u1)
                        if types&critical:
                            struct=[]
                            for z,b,s in CRITICAL_TILTS:
                                rate=(1-2*t)/(1-2*z)
                                struct.append(rate*(b+max(s*m,s*n))+
                                    (1-rate)*((hi+u1) if rate<=1 else (lo+u0))/2)
                            cap=max(cap,min(struct))
                        load=min((1-x/2)/2+(F(1,2)-t)*(1-x/2+k*(3*x/2-1)/4)+
                                 t*(F(1,2)+x/4) for x in (m,n))
                        row=np.zeros(block.shape[1],dtype=np.int64)
                        for j,v in ((k,load-cap),(5+k,-F(1,6)),(10+k,-(F(1,2)-t)*(F(1,4)+lam)),
                                    (15+k,-(F(1,2)-t)/4)):
                            row[j]=base.lower_integer(v)
                        rows.append(row)
        out.append((tag,np.vstack((block,*rows))) if rows else (tag,block))
    return out


if __name__=='__main__':
    import sys
    print('Lower declared-low catalogue replayed. Signed two-high kernel types:',verify(),flush=True)
    if '--signed' in sys.argv:verify_signed()
