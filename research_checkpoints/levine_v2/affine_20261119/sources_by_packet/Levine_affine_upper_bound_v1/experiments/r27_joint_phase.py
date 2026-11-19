"""Combine the three- and four-high prices at one fixed kernel triangle."""

from fractions import Fraction as F
from functools import lru_cache

import numpy as np

import r26_conditional_verify as base
import r26_dense_kernel_triangle as triangle
import r26_inner_histogram as hist
import r27_k3_monochrome as three
import r27_k4_monochrome as four
from r24_anchor_verify import linear_group
from r24_flat_verify import SIMPLEX, lift
from r26_dense_four_central import CRITICAL_TILTS
from r26_inverse_overlap import canonical_space, local_spaces, permute_word


@lru_cache(None)
def indices():
    mark3 = [j for j,(_,_,flag) in enumerate(hist.metadata()[3]) if flag==three.MARK]
    assert len(mark3)==1
    group = linear_group()
    spaces = local_spaces()
    assert len(spaces)==96
    anchors = {}
    hits = {}
    for j,(_,_,(basis,a,h,_)) in enumerate(hist.metadata()[4]):
        if (a,h) not in anchors:
            outer = [v for v in range(16) if (h&v).bit_count()%2]
            maps = group[(group[:,a]==1)&(group[:,outer]>=8).all(1)]
            assert len(maps)==192
            anchors[a,h] = maps[0]
        rows = [lift(v) for v in basis]+[SIMPLEX[i] for i in (1,2,4,8)]
        normalized = canonical_space(permute_word(w,anchors[a,h]) for w in rows)
        if normalized in spaces:
            i = spaces.index(normalized)
            assert i>=60
            hits[j] = 32 if i<84 else 64
    assert set(hits.values())=={32,64}
    return mark3[0],hits


def clip(values,k,subtype,price,m,n,lo,hi,scale):
    mark3,hits = indices()
    if k==3 and subtype=='intersecting':
        three.verify()
        values[:,:,mark3] = -100*scale
    if k==4 and subtype=='disjoint' and price:
        assert 0<=price<=four.PRICE
        four.verify()
        for j,cost in hits.items():
            cap = min(max((b+s*x-t*(y+F(1,2)+x/4))/(F(1,2)-t)
                          for x in (m,n) for y in (lo,hi))
                      for t,b,s in CRITICAL_TILTS)-price/cost
            values[:,:,j] = np.minimum(values[:,:,j],-((-scale*cap)//1))


def add(context,data,m,n,prices=(F(1,4),F(3,8),F(1,2),F(5,8))):
    """Append conditional mean supports; the existing context may be reused."""
    assert hist.START<=m<=n<=F(177,200)
    local,deficits,bg,intervals,level = context
    groups = []
    for (tag,block,old),(lo,hi,is_triangle,_) in zip(bg,intervals):
        supports = list(old)
        if is_triangle and hi>=F(52,100):
            prior = []
            for k in range(5):
                cap = max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))+hi
                if k:
                    stronger = base.support_at_slope(data,(3855,),m,n,lo,hi,k,1)
                    if stronger is not None:
                        cap = min(cap,stronger)
                prior.append(cap)
            meet = hist.aligned_profiles(m,n,lo,hi,phase_price=F(0),subtype='intersecting')
            plain = {tuple(map(min,row,prior)) for row in meet}
            for price in prices:
                disjoint = hist.aligned_profiles(m,n,lo,hi,phase_price=price,subtype='disjoint')
                rows = plain | {tuple(min(x,y)+price/32 for x,y in zip(row,prior))
                                for row in disjoint}
                if rows:
                    supports.append((F(1,4),F(1),triangle.mean_envelope(rows),
                                     tuple(map(max,zip(*rows))),False))
        groups.append((tag,block,supports))
    return local,deficits,groups,intervals,level
