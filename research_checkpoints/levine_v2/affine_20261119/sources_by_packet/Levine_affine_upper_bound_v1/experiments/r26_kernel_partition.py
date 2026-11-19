"""Matched directions and weighted structural mass on a fixed kernel plane."""
from fractions import Fraction as F
from functools import lru_cache

import numpy as np

import r26_conditional_verify as base
from r26_dense_four_central import CRITICAL, CRITICAL_TILTS
from r26_dense_kernel_type import WORDS, WALSH, canonical, span
from r26_flat_kernel_seven import subspaces


class Intervals(list):
    """The kernel types belonging to each score interval are fixed before sampling the exterior."""


@lru_cache(None)
def partition():
    kinds={canonical(tuple(sorted(span(b)))) for b in subspaces(4)}
    assert len(kinds)==19
    special=set(CRITICAL.values())
    groups=[(3855,),(2313,),(9,15,13107)]
    other=kinds-special
    groups.extend(tuple(sorted(t for t in other if bool(matched(t))==has)) for has in (False,True))
    assert set().union(*groups)==kinds and sum(map(len,groups))==len(kinds)
    return tuple(groups)


@lru_cache(None)
def matched(kind):
    words=[w^u for i,w in enumerate(WORDS) if kind>>i&1 for u in WALSH]
    return sum(all((w&(1|(3<<(h-1)))).bit_count()%2==0 for w in words) for h in (2,4,6))


def local_groups(groups,intervals,m,p):
    extended=[]
    for (tag,block),types in zip(groups,intervals.types):
        rows=[]
        def add(terms):
            row=np.zeros(block.shape[1],dtype=np.int64)
            for j,c in terms:row[j]=base.lower_integer(c)
            rows.append(row)
        if set(types).isdisjoint(CRITICAL.values()):
            add([(20,1)])
        c=min(matched(t) for t in types)
        if c and p>F(1,2):
            add([(k,c*(m-F(1,2))) for k in range(5)]+[(5+k,-1) for k in range(5)]
                +[(15+k,-F(c,2)/(2*p-1)) for k in range(5)])
        extended.append((tag,np.vstack((block,*rows))) if rows else (tag,block))
    return extended


def structural_rate(density):
    """Upper bound for a structural square conditional on its fixed high base."""
    assert F(1,2)<=density<=1
    if density<=F(3,4):
        return 3*(F(1,16)+(density-F(1,2))**2)
    return F(3,2)*(density-F(1,2))


def incidence(system,intervals,m,n,p,q,rate=None):
    """Charge the high deficits on a six-flag plane to its four marked points."""
    g,b,blocks,tags=system[:4]
    previous,limits=system[4]
    if rate is None:
        rate=F(3,4)*q*q
    matrices=[]
    for (lo,hi,tag,tail),block,prior in zip(intervals,blocks,previous):
        # A/4=M-T on these planes. The three structural tilts give
        # lower bounds on A. The unique zero-triangle direction also
        # gives A >= 2M-1-2R, pointwise on the six flags.
        minima=[4*min(x+(lo/2+z*(F(1,2)+x/4)-c-s*x)/(F(1,2)-z) for x in (m,n))
                for z,c,s in CRITICAL_TILTS]
        need=max(0,5*m-7+6*lo,*minima)
        row=np.zeros(block.shape[1],dtype=np.int64)
        row[20]=base.lower_integer(need)
        row[15:20]=base.lower_integer(-rate)
        matrices.append(np.vstack((prior,row)))
    return g,b,blocks,tags,(matrices,np.r_[limits,np.int64(0)]),system[5]
