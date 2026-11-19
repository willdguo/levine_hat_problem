"""Exact wide signed fallback for every previously marked exterior flag."""
from fractions import Fraction as F
from math import lcm
import json

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import lift, SIMPLEX, span
from r25_signed_dense import CASES, orientation_classes, signed_supports
from r25_signed_dense_four_catalogue import four_high_orbits
from r25_signed_dense_kernel import physical_restrictions
from r26_dense_outer_clip import SIGNED

START,END=F(93,100),F(19,20)
CAP=F(121,192)
FOUR_CAP=F(989,1600)


def verify(start=START,end=END,marked_caps=None,four_cap=FOUR_CAP):
    marks=json.loads(SIGNED.read_text());group=linear_group()
    assert len(marks)==10 and sum(count for count,duals in marks.values())==5401
    reps,orientations=orientation_classes()
    for label,(count,duals) in marks.items():
        sy,aa,hh=label.split('/');basis=tuple(map(int,sy.split(',')));a,h=int(aa),int(hh)
        words=sorted(lift(s)^w for s in span(basis) for w in SIMPLEX)
        pairs=[(v,v^a) for v in range(1,16) if v<(v^a)]
        for z in duals:
            assert all(int(i)<17 or (pairs[int(i)-17][0]&h).bit_count()%2==0 for i in z)
        tables=signed_supports(words,reps,F(0),start,end,duals,anchor=a,kernel=h)
        observed=0;worst=F(-100)
        for ids,gauge in physical_restrictions(basis,words,reps,orientations,group,
                                              anchor=a,kernel=h,expected=(CASES[basis][0],count)):
            scale=lcm(*(den*len(ids) for tab,den,off in tables),*(off.denominator for tab,den,off in tables))
            limits=[]
            for tab,den,off in tables:
                assert (int(np.abs(tab).max())*len(ids)+abs(int(off))+1)*scale<2**62
                scores=tab[ids[:,None],gauge].sum(0,dtype=np.int64)
                limits.append(scores*(scale//(den*len(ids)))+int(off*scale))
            bound=F(int(np.minimum.reduce(limits).max()),48*scale)
            worst=max(worst,bound);observed+=1
        assert observed==count
        print(f'{label} {count} graph classes: {worst} ({float(worst):.9f})',flush=True)
        assert worst<=(CAP if marked_caps is None else marked_caps.get(label,CAP)),(label,worst)
        if (a,h)==(2,8):assert worst<=four_cap
    # The catalogue applies the explicit anchor switch 2 -> 1 when marking
    # these exact two orbits, which therefore retain the same signed bound.
    assert {'1,2,92/2/8','3,5,88/2/8'}<=set(marks)
    assert sum(kind=='new-signed' for basis,kind in four_high_orbits())==2
    print('Both new-signed four-high marked orbits covered.')


if __name__=='__main__':verify()
