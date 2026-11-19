"""Transfer the maximal two-high line comparison to an affine exterior high set."""
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import r25_flat_trade_verify as trade
import r26_inverse_convolution as convolution
import r26_inverse_sparse_verify as joint

TARGET = F(101, 160)
STORE = Path(__file__).with_name("r27_dense_sparse_transfer.json.gz")
HIGH_ONLY = Path(__file__).with_name("r27_dense_sparse_high_only.json.gz")
D, W = joint.D, joint.W
OBJECTIVE = [0]*5 + [1]*9 + [0]*9
LIMITS = [1]*5 + [70]*9 + [1]*3 + [40]*6


def comparisons(m, n, a, b, w, v, fan, outside, high_only=False, target=TARGET):
    rows, rhs = joint.comparisons(m, n, a, b, w, v, fan, outside, circuit=False)
    lo, hi, al = F(w, W), F(v, W), F(a, D)
    atoms = convolution.correlation(lo, lo)
    for price in sorted({x for x, mass in atoms if x}):
        row = [0]*23
        row[5:9], row[9:14] = [-2*hi]*4, [-price]*5
        rows.append(row)
        rhs.append(-7*al*sum(mass*min(x, price) for x, mass in atoms))
    row = [0]*23
    row[4] = -1
    rows.append(row)
    rhs.append(-14*lo**4)
    if high_only:
        assert joint.previous.high_only_available(F(m,D),target) and lo>=F(1,4)
        row=[0]*23
        row[5:9]=[-1]*4
        rows.append(row)
        rhs.append(-7*(lo-F(1,4))*(F(3*m,2*D)-1))
    return rows, rhs


def proves(rows, rhs, multi, m, n, v, target=TARGET):
    z = {int(i): F(weight) for i, weight in multi.items()}
    assert all(0 <= i < len(rows) and w >= 0 for i,w in z.items())
    bound = -sum(w*rhs[i] for i,w in z.items())
    for j, objective in enumerate(OBJECTIVE):
        residual = objective + sum(w*rows[i][j] for i,w in z.items())
        bound += min(0, residual)*LIMITS[j]
    gain=max(1-F(x,2*D)+F(v,W)*(F(3*x,2*D)-1) for x in (m,n))
    return gain-bound/7 <= target


class Profiles:
    def __init__(self, fan, outside):
        self.fan = fan
        self.outside = outside

    @lru_cache(2048)
    def fano(self,m,n):
        return joint.previous.fano_bounds(self.fan,m,n)

    @lru_cache(2048)
    def exterior(self,m,n,a,b):
        return joint.previous.line.rectangle_deficits(self.outside,m,n,a,b)


def box_check(profiles, rect, saved, search=None, high_only=False, target=TARGET):
    m0,n0,w0,v0 = rect
    assert 0 < m0 < n0 <= D and W//4 <= w0 < v0 <= W//2
    seen = set()

    def visit(m,n,a,b,w,v):
        ds = profiles.exterior(m,n,a,b) if a<D else None
        if joint.previous.simple(m,n,a,w,v,ds,target,joint.ZERO_RANGE,circuit=False,affine_high=high_only):
            return True
        key = '/'.join(map(str, (m,n,a,b,w,v)))
        if search is not None or key in saved:
            rows,rhs = comparisons(m,n,a,b,w,v,profiles.fano(m,n),ds,high_only=high_only,target=target)
            if search is not None and key not in saved:
                z = search(rows,rhs,m,n,v)
                if z is not None:
                    saved[key] = z
            if key in saved:
                if not proves(rows,rhs,saved[key],m,n,v,target=target):return False
                seen.add(key)
                return True
        widths = [(F(2*(n-m),D),0) if n-m>=2 else (0,0),
                  (F(b-a,D),1) if a<D and b-a>=2 else (0,1),
                  (F(2*(v-w),W),2) if v-w>=2 else (0,2)]
        width,axis = max(widths)
        if width==0 or (search is not None and width<getattr(search,'resolution',0)):
            return False
        left = [m,n,a,b,w,v]
        right = left.copy()
        j = 2*axis
        left[j+1] = right[j] = (left[j]+left[j+1])//2
        return visit(*left) and visit(*right)

    ok = all(visit(m0,n0,a,b,w0,v0) for a,b in ((0,D),(D,30*D)))
    assert not ok or seen==set(saved)
    return ok


@lru_cache(None)
def _records():
    records={}
    for location,high in ((STORE,False),(HIGH_ONLY,True)):
        with gzip.open(location,'rt') as f:
            for label,saved in json.load(f).items():
                rect=tuple(map(int,label.split('/')))
                if rect not in records or len(saved)<len(records[rect][1]):
                    records[rect]=(high,saved)
    assert records
    return records


@lru_cache(None)
def _profiles():
    joint.verify_zero()
    fan,_,_ = trade.local_profiles()
    outside = joint.previous.line.local_profiles(joint.previous.LOCAL,F(47,5),29650,True)
    return Profiles(fan,outside)


@lru_cache(None)
def _verified_region(rect):
    high,saved=_records()[rect]
    assert len(rect)==4 and box_check(_profiles(),rect,saved,high_only=high),rect
    m,n,w,v=rect
    return F(m,D),F(n,D),F(2*w,W),F(2*v,W)


def verify():
    return tuple(_verified_region(rect) for rect in _records())


@lru_cache(4096)
def coverage(l,r):
    """Union of verified exterior-density intervals valid on an entire coefficient slab."""
    assert isinstance(l,int) and isinstance(r,int) and l<r
    m,n = F(l,10000),F(r,10000)
    regions = [_verified_region(rect) for rect in _records() if rect[0]<n*D and m*D<rect[1]]
    return density_intersections(regions,m,n)


def density_intersections(regions,m,n):
    cuts=sorted({m,n,*[x for a,b,p,q in regions for x in (a,b) if m<x<n]})
    result=[(F(1,2),F(1))]
    for lo,hi in zip(cuts,cuts[1:]):
        windows=[]
        for a,b in sorted((p,q) for x,y,p,q in regions if x<=lo<=hi<=y):
            if windows and a<=windows[-1][1]:
                windows[-1]=(windows[-1][0],max(b,windows[-1][1]))
            else:
                windows.append((a,b))
        result=[(max(a,x),min(b,y)) for a,b in result for x,y in windows if max(a,x)<=min(b,y)]
    return tuple(result)


def grid_covered(l,r,p,q):
    assert 0<=p<=q<=1
    return any(a<=p<=q<=b for a,b in coverage(l,r))


def max_p(l,r):
    """Certified right endpoint of the connected coverage interval starting at one half."""
    return max([F(1,2),*[b for a,b in coverage(l,r) if a==F(1,2)]])


if __name__=='__main__':
    print("Verified maximal-line transfer", TARGET, "on", len(verify()), "closed rectangles.")
