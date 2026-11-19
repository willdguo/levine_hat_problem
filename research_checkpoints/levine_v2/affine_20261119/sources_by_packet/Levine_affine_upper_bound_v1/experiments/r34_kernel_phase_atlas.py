"""Exact signed-score cover on the central type 17 minimum-kernel branch.

The selector realizes A=U+lambda <= M−1/2, with relative exterior
density p>1/2. At p=1/2 the same assertion holds if the minimizing
kernel direction admits a pair of high points. Paid comparisons use
the physical exterior high-mass inequality B+(1−p)(1−M)/2 <= 5/8.
"""
from copy import copy
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import gzip
import json
import r31_kernel_minimum as minimum
import r34_kernel_range as wide
import r34_kernel_corner as corner


STORE = Path(__file__).with_suffix('.json.gz')
GRID = 1_000_000


def prepare(profiles=None):
    profiles = minimum.Profiles(low=True) if profiles is None else profiles
    assert wide.verify(profiles.flags) == 1802
    assert corner.verify(profiles) == 1374
    primary = copy(profiles)
    primary.kernel_weight = False
    kernel_weighted = copy(profiles)
    kernel_weighted.kernel_weight = True
    return primary, kernel_weighted


@lru_cache(None)
def sources():
    return prepare()


def rectangle(profiles, l, r, i, j, t, mode):
    assert 7500 <= l < r <= 8500 and 128 <= i < j <= 256
    if mode == 'gpaid-8':
        count = 0
        for k in range(8):
            lo = F((8-k)*i+k*j,8)
            hi = F((7-k)*i+(k+1)*j,8)
            ok, nodes = rectangle(profiles,l,r,lo,hi,t,'gpaid')
            if not ok:
                return False,nodes
            count += nodes
        return True, count
    assert mode in ('phase','raw','raw-high','paid','gpaid','corner')
    assert F(5,8) <= t <= F(251,400)
    m,n,p,q = F(l,10000),F(r,10000),F(i,256),F(j,256)
    charge = mode in ('paid','gpaid')
    high_cap = F(5,8) if mode in ('raw-high','paid','gpaid') else None
    lam = F(3,2)-m/4-2*t
    if lam < 0:
        return True, 0
    phase = 2*n-F(3,2)
    def excluded(u,v,lo,hi):
        if F(u-hi, GRID) >= phase:
            return True
        if mode == 'corner':
            return r<=7501 and q<=F(2,3) and v<=5000 and hi<=5000
        if mode == 'phase':
            return False
        d = 1-m/2
        low = (1-p)*(F(1,2) if charge else d)
        return d + F(5,8) + low - F(lo,GRID) <= 2*t
    return minimum.verify_rectangle(
        profiles[mode=='gpaid'],l*100,r*100,GRID,p,q,t,assume_type17=True,
        upper_A=n-F(1,2),excluded_box=excluded,initial_U=phase+lam,
        physical_high_cap=high_cap,paid_high_lows=charge,
    )


@lru_cache(None)
def records():
    with gzip.open(STORE,'rt') as f:
        return tuple((l,r,i,j,F(t),mode) for l,r,i,j,t,mode in json.load(f))


@lru_cache(None)
def verified(row):
    ok,detail = rectangle(sources(),*row)
    assert ok,(row,detail)
    return True


def choose(l,r,p,q,t):
    assert 7500<=l<r<=8500 and F(1,2)<=p<q<=1
    options = [z for z in records() if z[0]<r and l<z[1] and
               z[2]<256*q and 256*p<z[3] and z[4]<=t]
    cuts = sorted({l,r} | {x for z in options for x in z[:2] if l<x<r})
    pending = set()
    for left,right in zip(cuts,cuts[1:]):
        y = 256*p
        while y < 256*q:
            cover = [z for z in options if z[0]<=left and right<=z[1] and z[2]<=y<z[3]]
            if not cover:
                return None
            row = max(cover,key=lambda z:(z[3],z[4]))
            pending.add(row)
            y = row[3]
    return tuple(sorted(pending))


def grid_covered(l,r,p,q,t):
    rows = choose(l,r,p,q,t)
    return rows is not None and all(verified(row) for row in rows)


if __name__=='__main__':
    for item in records():
        verified(item)
    for right,target in ((8100,F(5,8)),(8250,F(313,500)),(8500,F(251,400))):
        assert grid_covered(7500,right,F(1,2),F(1),target)
    print('Verified central minimum-kernel rectangles',len(records()),flush=True)
