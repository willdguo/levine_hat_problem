"""Rooted deficit identities for the full Fano sampler of an affine high set."""
from fractions import Fraction as F
from math import comb

import numpy as np


def unit(i):
    vec=np.full(23,F(0),dtype=object)
    vec[i]=F(1)
    return vec


def rooted_rows(rows,rhs,p,q,a,fixed=None,charged=None, m=None,n=None, *, high_pair_deficit=None):
    """Append rows to the 23-coordinate marked-line master, with M in [m,n]."""
    assert F(1,2)<=p<=q<=1 and a>=0
    v=[unit(i) for i in range(23)]
    lo=sum(v[9:14]);high=sum(v[5:9])
    low_m=[sum(comb(k,j)*v[9+k] for k in range(j,5)) for j in (1,2,3)]
    high_m=[sum(comb(k-1,j)*v[4+k] for k in range(j+1,5)) for j in (1,2)]
    def put(row,cap=0):
        rows.append(list(row));rhs.append(cap)
    for moment,lower,upper,total in (
        (low_m[0],3*p,3*q,lo),(high_m[0],3*p,3*q,high),
        (high_m[1],3*p*p,3*q*q,high)):
        put(lower*total-moment);put(moment-upper*total)
    c=2*p-1
    xmin=F(4,21)*(low_m[1]-3*q*q*lo)
    xmax=F(4,21)*(low_m[1]-3*p*p*lo)
    y=F(8,21)*v[13]
    energy=F(8,7)*v[4]
    upper_h=[F(8,7)*v[9],F(2,7)*lo]
    lower_h=[v[22]/2,xmin/q,y/q**2]
    put(y-q*xmax);put(c*xmin-y)
    if c:
        # On [c,q], (a_h-c)(q-a_h) is nonnegative.
        upper_h.extend((xmax/c,y/c**2,((q+c)*xmax-y)/(q*c)))
    for u in {p,q,(c+q)/2}:
        if u:
            lower_h.append((2*u*xmin-y)/u**2)
    rlo=p*c
    rhi=1-3*q+3*q*q
    tlo=low_m[2]-F(21,2)*q*xmax
    thi=low_m[2]-F(21,2)*p*xmin
    upper_h.append(F(2,7)*(lo-tlo/rhi))
    if rlo:
        lower_h.append(F(2,7)*(lo-thi/rlo))
    if high_pair_deficit is not None:
        assert high_pair_deficit>=0
        lower_h.append((v[22]+(2*a-high_pair_deficit)*v[15]-2*v[18])/2)
    if high_pair_deficit is not None and c:
        # The chord of 1/x on [c,q] is (c+q-x)/(cq).
        correction=F(4,7)*((c+q)*q*high-v[8])/(c*q)
        for upper in upper_h:
            put(-correction-upper,-a)
    if high_pair_deficit is not None:
        good=max(F(0),a-high_pair_deficit/2)
        r_upper=min(q,max(1/p-3+3*p,1/q-3+3*q))
        hc=F(2,7)*high
        for d_upper in upper_h:
            put(-d_upper-hc,-good*p)
            put(-xmax-q*hc,-good*p*c)
            put(-y-q*q*hc,-good*p*c*c)
            put(-q*d_upper+xmin-(q-c)*hc,-good*p*(q-r_upper))
            for t in (F(0),c,q,F(1)):
                sup=max((c-t)**2,(q-t)**2)
                distance=max(F(0),c-t,t-r_upper)
                put(-y+2*t*xmin-t*t*d_upper-sup*hc,-good*p*distance**2)
    for lower in lower_h:
        for upper in upper_h:
            put(lower-upper)
    # Price each high-high pair by 1, a_h-c, and q-a_h.
    put(-F(4,7)*q*high-xmax,-a*p*p)
    put(a*energy-F(4,7)*(v[8]-c*p*high)-y+c*xmin,a*c*q*q)
    put(-a*energy-F(4,7)*(q*q*high-v[8])-q*xmax+y,-a*q*p*p)
    if fixed is None and charged is None:
        return
    assert 0<=m<=n<=1
    for bank in (fixed or {},charged or {}):
        for label in sorted({k[1:] for k in bank}):
            gamma,price,*fees=label
            if gamma<=1:
                continue
            cost=4*(3*n/2-1+max(0,F(3,4)-m))*fees[0] if fees else 0
            local=sum(bank[(j,*label)]*v[14+j]-price*v[17+j]-v[20+j] for j in range(3))
            for upper in upper_h:
                put(local-2*(gamma-1)*upper,cost)
