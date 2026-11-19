"""Kernel moment inequalities after weighting by a conditional exterior deficit."""
from fractions import Fraction as F
from math import comb

import numpy as np

import r26_conditional_verify as base


def joint_counts(rows,rhs,m,n,p,q):
    # All first three factorial moments depend on the same density. Centering
    # the high indicators keeps the errors on their second and third moments
    # quadratic and cubic in the density interval width.
    z=(p+q)/2
    radius=(q-p)/2
    def add(start,weight,constant=0):
        row=[F(0)]*21;row[start:start+5]=weight
        rows.append(row);rhs.append(constant)
    def choose(k,j):
        return comb(k,j) if k>=j else 0
    for j in (2,3):
        size=comb(4,j)
        seq=[sum(choose(k,i)*comb(4-i,j-i)*(-z)**(j-i) for i in range(j+1))
             for k in range(5)]
        add(0,seq,size*radius**j)
        add(0,[-x for x in seq],size*radius**j if j%2 else 0)
    for start,offset in ((10,0),(15,1)):
        seq=[choose(k-offset,2)-2*z*(k-offset)+3*z*z for k in range(5)]
        add(start,[x-3*radius*radius for x in seq])
        add(start,[-x for x in seq])
    # Conditional on a marked exterior position the other three high
    # indicators are pairwise independent, including for deficit-weighted
    # marks. For k=0 a high-mark term is identically zero.
    for endpoint in (m,n):
        # The exact score before subtracting deficits has slope 3p/4-1/2.
        penalty=max(F(0),*( (x-endpoint)*(3*y/4-F(1,2))
                             for x in (m,n) for y in (p,q)))
        row=[-k*(3*endpoint/2-1)/8 for k in range(5)]
        rows.append(row+[F(1,6)]*5+[F(1,8)]*10+[F(1)])
        rhs.append(1-endpoint/2+penalty)


def common_counts(m,n,p,q,target,low,high):
    tmin,tmax=3*m/2-1,3*n/2-1
    extra=[]
    def charge(a,b,c,d):
        # a*k+b on the mass variables, and c*L+d*A.
        extra.append(base.local_row([(k,a*k+b) for k in range(5)]
                     +[(10+k,c) for k in range(5)]+[(15+k,d) for k in range(5)]))
    charge(tmin,-2*tmin,0,-1)
    for x in (m,n):
        penalty=max(F(0),*((y-x)*(6*z-4) for y in (m,n) for z in (p,q)))
        charge(1-3*x/2,-8*(1-x/2-target)-penalty,1,1)
    if high is not None:
        charge(tmin,-2*tmin+high[0],0,-1)
        charge(-tmax,2*tmax-high[1],0,1)
        if low is not None:
            charge(tmin,-2*tmin+high[0]+low[0],-1,-1)
            charge(-tmax,2*tmax-high[1]-low[1],1,1)
    return np.asarray(extra)


def square_variance(system,p,q):
    """Second moment of the conditional proportion of pairs of low points."""
    g,b,blocks,tags=system
    low,high=1-q,1-p
    center=(low*low+high*high)/2
    radius=(high*high-low*low)/2
    terms=[F(comb(4-k,2),6) for k in range(5)]
    # For a fixed kernel plane the conditional mean is the average
    # of the three low-set autocorrelations at its three directions.
    # Each autocorrelation is in [0,1-p]. At repetitions the same
    # identity holds, with the three formal directions counted separately.
    cuts=[-center+(high*i/16) for i in range(17)]
    width=blocks[0].shape[1]+1
    tangents=[]
    for a in cuts:
        row=[0]*width
        for k in range(5):
            row[k]=base.lower_integer(2*a*(terms[k]-center)-a*a)
        row[-1]=-base.COEFFICIENT
        tangents.append(row)
    tangents=np.asarray(tangents,dtype=np.int64)
    new=[np.vstack((np.pad(block,((0,0),(0,1))),tangents)) for block in blocks]
    row=np.zeros((1,width),dtype=np.int64)
    row[0,0]=base.lower_integer(-F(1,3))
    row[0,-1]=base.COEFFICIENT
    rhs=np.asarray([base.upper_integer(radius*radius-low**4/3)])
    return g,b,new,tags,([row]*len(new),rhs),1


def comparisons(intervals, width, m,n,p,q,target,low=None,high=None):
    """Return coefficient matrices for inequalities summed across inner groups.

    Each of L, A and their sum has the same conditional expectation given
    every kernel restriction. A nonnegative affine function of these means
    can therefore weight any known kernel-only moment inequality.
    """
    lower_a=4*(p-F(1,2))*(3*m/2-1)
    upper_a=4*(q-F(1,2))*(3*n/2-1)
    uncertainty=upper_a-lower_a
    budget=4*(F(3,2)-m/4-2*target)
    max_weight=budget+uncertainty
    lower_k=2*target-F(1,2)-n/4
    delta=(1-m)/2
    matrices=[[] for _ in intervals]
    limits=[]

    def add(phi, a, b, c, rhs=0):
        for i, (value,rows) in enumerate(zip(phi,matrices)):
            row=[0]*width
            for k in range(5):
                row[k]=base.lower_integer(value*a)
                row[10+k]=base.lower_integer(value*b)
                row[15+k]=base.lower_integer(value*c)
            rows.append(row)
        limits.append(base.upper_integer(rhs))

    forms=[(0,1,0),(-lower_a,0,1),(-lower_a,1,1)]
    lo_l,hi_l=low if low is not None else (0,budget)
    lo_a,hi_a=high if high is not None else (0,budget)
    ranges=[(lo_l,hi_l),(lo_a,hi_a+uncertainty),
            (lo_l+lo_a,min(budget,hi_l+hi_a)+uncertainty)]
    tests=[[lower_k-v for u,v,typ,tail in intervals]]
    if n<=F(7,8):
        tests.append([int(tail)-F(495,868) for u,v,typ,tail in intervals])
    for x in (F(1,4),F(1,2),F(3,4),F(1)):
        slope=2*x+3*x*x
        tests.append([int(typ)+slope*(u-F(1,2))-1-(x*x+2*x**3)*delta
                      for u,v,typ,tail in intervals])
    for (a,b,c),(small,large) in zip(forms,ranges):
        for phi in tests:
            add(phi,a-small,b,c)
            add(phi,large-a,-b,-c)
        # K_* >= 2t-u+(L+A-a0)/4. For each of the three
        # weights X in the list, L+A-a0 >= X-uncertainty.
        # Hence E[K X] >= (2t-u-uncertainty/4)X+X^2/4.
        # The upper endpoint v of each group bounds its K from above.
        for knot in (F(1,4),F(1,2),F(3,4)):
            z=max_weight*knot
            phi=[lower_k-uncertainty/4+z/2-v for u,v,typ,tail in intervals]
            add(phi,a,b,c,z*z/4)
    return [np.asarray(rows,dtype=np.int64) for rows in matrices],np.asarray(limits,dtype=np.int64)
