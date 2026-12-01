"""Consequences of per-literal nonnegative signed correlation, on a normalized counterexample."""
from fractions import Fraction as F
from math import comb, gcd
from itertools import combinations
from functools import lru_cache


@lru_cache(maxsize=5)
def joint_rays(k):
    # The support is the maximum of three linear forms. Every extreme ray
    # of a common linearity cone in three dimensions is an intersection
    # of two bounding planes.
    low,high=max(0,k-2),min(2,k)
    planes=[(1,0,0),(0,1,0),(0,0,1),(0,1,-1)]
    planes.extend((-2,2-k+h,k-h) for h in (low,high))
    rays=set()
    for (a,b,c),(x,y,z) in combinations(planes,2):
        ray=(b*z-c*y,c*x-a*z,a*y-b*x)
        if max(ray)<=0:ray=tuple(-v for v in ray)
        if min(ray)<0 or max(ray)==0:continue
        norm=gcd(*ray)
        rays.add(tuple(v//norm for v in ray))
    return sorted(rays)


def joint_bound(k, weights, M):
    r,l,a=weights
    high_cuts=min(2,k) if a>=l else max(0,k-2)
    support=max((4-k)*l+k*a,2*r+2*l+(a-l)*high_cuts)
    return 3*r+(4-k)*l+F(3,2)*k*a*M+(2-M)*support


def augment(system, mode, m, n, p, q, count_rows, lex_rows, density_rows, tail_rows):
    import numpy as np
    from r26_conditional_verify import lower_integer, upper_integer
    g,rhs,blocks,tags,(cross,limits),aux=system
    assert mode in (25,36,40,41)
    low_cap=3-m
    high_cap=1+3*n/2
    local=[]
    for block in blocks:
        width=block.shape[1];extra=[]
        for k in range(5):
            for col,factor in ((5+k,7-2*m),(10+k,(4-k)*low_cap),(15+k,k*high_cap)):
                row=[F(0)]*width;row[col]=1;row[k]=-factor;extra.append(row)
            for weights in joint_rays(k):
                cap=max(joint_bound(k,weights,x) for x in (m,n))
                row=[F(0)]*width;row[k]=-cap
                row[5+k],row[10+k],row[15+k]=weights
                extra.append(row)
        if mode in (36,40,41):
            raw=width-10-(11 if mode in (40,41) else 0)
            for k in range(1,5):
                row=[F(0)]*width;row[15+k]=1;row[raw+k-1]=-2;row[k]=-2*k;extra.append(row)
        local.append(np.vstack((block,[[lower_integer(x) for x in row] for row in extra])))
    rows=[];outer=[]
    def add(row,limit=F(0)):
        rows.append([lower_integer(x) for x in row]);outer.append(upper_integer(limit))
    for c in count_rows.inequalities(p,q):
        row=[F(0)]*g.shape[1]
        for k in range(5):row[k]=3*low_cap*c[k];row[5+k]=-c[k]
        add(row)
    raw_extras=[]
    for target_high,lo,hi in ((True,p,q),(False,1-q,1-p)):
        histogram=tail_rows.histogram(lex_rows.dyadic_above(hi));bit=density_rows.scale(lo,hi)
        for mark_high,start,cap,mark_mass in ((True,15,high_cap,q),(False,10,low_cap,1-p)):
            j=(4 if mark_high else 3) if target_high else (1 if mark_high else 0)
            for tau in sorted({v for _,v in histogram}|{F(0)}):
                charge=4*cap*tail_rows.price(histogram,mark_mass,tau)
                row=[F(0)]*g.shape[1]
                for k in range(5):
                    pop=k if mark_high else 4-k
                    if pop:
                        price=F(k==j)-tau
                        row[k]=cap*pop*price;row[start+k]=-price
                add(row,charge)
            if bit is not None:
                row=[F(0)]*g.shape[1]
                for k in range(5):
                    pop=k if mark_high else 4-k
                    if not pop:continue
                    others=k-int(mark_high) if target_high else (4-k)-int(not mark_high)
                    price=F(others==3)-4*bit**2+2*bit*others-(comb(others,2) if others>=2 else 0)
                    row[k]=cap*pop*price;row[start+k]=-price
                add(row)
        if mode in (36,40,41):
            width=blocks[0].shape[1];raw=width-10-(11 if mode in (40,41) else 0)
            for tau in sorted({v for _,v in histogram}|{F(0)}):
                # Complement of Q-s, whose pointwise maximum is now 2.
                charge=8*tail_rows.price(histogram,q,tau)
                row=[F(0)]*width
                special=4 if target_high else 1
                for k in range(1,5):
                    price=F(k==special)-tau
                    row[k]=2*k*price;row[15+k]=-price;row[raw+k-1]=2*price
                raw_extras.append(([lower_integer(x) for x in row],upper_integer(charge)))
    if raw_extras:
        add_cross=np.asarray([row for row,limit in raw_extras],dtype=blocks[0].dtype)
        cross=[np.vstack((old,add_cross)) for old in cross]
        limits=np.r_[limits,np.asarray([lim for row,lim in raw_extras],dtype=limits.dtype)]
    return (np.vstack((g,np.asarray(rows,dtype=g.dtype))),np.r_[rhs,np.asarray(outer,dtype=rhs.dtype)],
            local,tags,(cross,limits),aux)
