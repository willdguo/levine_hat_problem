"""Exact replay of a closed rectangle cover using the high-only affine bound."""
import gzip
import json
from collections import Counter, defaultdict
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import r26_conditional_verify as base


STORE = Path(__file__).with_name('r26_high_moments.json.gz')
PREMISE = F(633,1000)
TARGET = F(1267,2000)
WIDTH = F(3,500)


def rectangle(key):
    left,right,a,b,c,*den = map(int,key.split('/'))
    assert len(den)<=1
    p,q = F(a,b),F(c,den[0] if den else 1)
    assert left<right and F(1,2)<=p<q<=1
    assert key=='/'.join(map(str,(left,right,p,q)))
    return left,right,p,q


def check_cover(cells,premise,first=None,last=None,*,allow_overlaps=False):
    """Check the union of closed rectangles, requiring a partition by default."""
    assert (first is None)==(last is None)
    enter,leave = defaultdict(list),defaultdict(list)
    for l,r,p,q in cells:
        if allow_overlaps:
            assert l<r and F(1,2)<=p<q<=1
            if first is not None:
                # A witness is valid on any subinterval of its proved domain.
                l,r=max(l,first),min(r,last)
                if l>=r:
                    continue
        enter[l].append((p,q))
        leave[r].append((p,q))
    grid = sorted(set(enter)|set(leave))
    assert grid
    if first is None and last is None:
        assert grid[0]<=F(12,5)*(premise-F(1,3))*base.GRID
        assert grid[-1]>=8*(F(3,4)-premise)*base.GRID
    else:
        assert (grid[0],grid[-1])==(first,last)
    active=Counter()
    for i,x in enumerate(grid):
        for pair in leave[x]:
            assert active[pair]>0
            active[pair]-=1
            if active[pair]==0:
                del active[pair]
        for pair in enter[x]:
            assert allow_overlaps or pair not in active
            active[pair]+=1
        if i<len(grid)-1:
            cursor=F(1,2)
            for lo,hi in sorted(active):
                assert lo<=cursor,(x,lo,cursor)
                assert allow_overlaps or lo==cursor,(x,lo,cursor)
                cursor=max(cursor,hi)
            assert cursor==1,(x,cursor)
    assert not active


def replay(saved,raw,marked,outer,conditional,premise=PREMISE,target=TARGET,width=WIDTH):
    @lru_cache(maxsize=4)
    def local(l,r):
        m,n = F(l,base.GRID),F(r,base.GRID)
        prof,deficits = base.global_lp.build_local(raw,marked,l,r)
        blocks = base.mode_matrices(conditional,m,n,prof,deficits,width,with_types=True)
        return prof,deficits,blocks
    cells={rectangle(key):cert for key,cert in saved.items()}
    assert len(cells)==len(saved) and target>=premise
    check_cover(cells,premise)
    worst = F(0)
    for (l,r,p,q),cert in sorted(cells.items()):
        m,n=F(l,base.GRID),F(r,base.GRID)
        prof,deficits,blocks = local(l,r)
        passive=base.outer.bounds(outer,m,n,p,q)
        rows,rhs=base.global_lp.system(m,n,p,q,prof,deficits,passive)
        base.high_mean_rows(rows,rhs,m,n,prof)
        system=base.make_system(rows,rhs,blocks,base.common_rows(m,n,p,q,premise,high_only=True),
                                fourier=(m,n))
        ub=base.certify(system,cert)
        assert ub<=target,(l,r,p,q,ub)
        worst=max(worst,ub)
    return len(cells),worst


if __name__=='__main__':
    saved=json.loads(gzip.decompress(STORE.read_bytes()))
    raw,marked=base.global_lp.setup()
    count,worst=replay(saved,raw,marked,base.outer.profiles(),base.conditional.profiles(extended=True))
    print(f'Covered {count} rectangles. Largest exact signed-score upper bound {worst}; target {TARGET}.')
