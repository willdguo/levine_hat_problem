"""Exact Farkas projections; the 12-variable floating LP only proposes nonnegative weights."""
from fractions import Fraction as F
from unittest.mock import patch

import numpy as np

import projection


def inputs(archive_rows, archive_rhs, bank, p, q, m, n, a, ul, ur):
    zero=[F(0)]*20
    blank=[F(0)]*12
    result=[]
    def put(x,y,r=0):
        result.append((tuple(map(F,x)),tuple(map(F,y)),F(r)))
    def equal(x,y,r=0):
        put(x,y,r)
        put([-v for v in x],[-v for v in y],-r)
    for row,rhs in zip(archive_rows,archive_rhs):
        x,c=projection.project_row(row[:14],[0]*3,[0]*3,[0]*3,[0]*3,rhs,
                                   density=(p,q),coefficient=(m,n))
        put(x,[*row[14:20],*row[20:23],*row[20:23]],c)
    for (j,gamma,t),price in sorted(bank.items()):
        y=blank.copy()
        y[j],y[3+j],y[6+j],y[9+j]=price,-t,-gamma,-1
        put(zero,y)
    for j in (1,2):
        y=blank.copy()
        y[j],y[3+j],y[6+j],y[9+j]=2*a-ur,-(3-j),-1,-1
        put(zero,y)
    y=blank.copy()
    y[2],y[5]=ul,-1
    put(zero,y)
    equal(zero,[1,1,1,*blank[3:]],1)
    x=zero.copy()
    x[:5]=[-F(k,2) for k in range(5)]
    equal(x,[0,1,2,*blank[3:]])
    for offset,native,scale in ((3,15,F(1,2)),(6,5,F(2,3)),(9,10,F(1,2))):
        x,y=zero.copy(),blank.copy()
        x[native:native+5]=[-scale]*5
        y[offset:offset+3]=[1]*3
        equal(x,y)
        for j in range(3):
            count=j if offset==3 else 2 if offset==6 else 2-j
            cap=4+n if offset==3 else 5-m/2
            y=blank.copy()
            y[j],y[offset+j]=-count*cap,1
            put(zero,y)
    return result


def separate(rows, point):
    from scipy.optimize import linprog
    X=np.array([x for x,y,b in rows],dtype=float)
    Y=np.array([y for x,y,b in rows],dtype=float)
    b=np.array([b for x,y,b in rows],dtype=float)
    scale=np.maximum(1,np.max(np.abs(np.column_stack((X,Y,b))),axis=1))
    opt=linprog([0.]*12+[1.], A_ub=np.column_stack((Y/scale[:,None],-np.ones(len(rows)))),
                b_ub=(b-X@point)/scale,bounds=(0,None))
    assert opt.success
    if opt.fun<=1e-9:
        return [],float(opt.fun)
    weights=np.maximum(0,-opt.ineqlin.marginals/scale)
    gran=2**30
    return [(i,int(z)) for i,z in enumerate(np.rint(gran*weights)) if z>0],float(opt.fun)


def exact(rows, weights, p,q,m,n,ul):
    ncoeff=[F(0)]*20
    aux=[F(0)]*12
    cap=F(0)
    for i,numer in weights:
        assert 0<=i<len(rows) and isinstance(numer,int) and numer>=0
        w=F(numer,2**30)
        nr,yr,b=rows[i]
        ncoeff=[a+w*z for a,z in zip(ncoeff,nr)]
        aux=[a+w*z for a,z in zip(aux,yr)]
        cap+=w*b
    reduced,cap=projection.project_row([0]*14,aux[:3],aux[3:6],aux[6:9],aux[9:],cap,
                                       density=(p,q),coefficient=(m,n),high_pair_floor=ul)
    return tuple(a+z for a,z in zip(ncoeff,reduced)),cap


def native_point(system):
    """Capture the discovery solver's proposed primal; certificates are checked separately."""
    from scipy.optimize import linprog
    import r26_conditional_verify as base
    point=None
    def capture(*args,**kwargs):
        nonlocal point
        res=linprog(*args,**kwargs)
        if res.success:
            point=res.x[:20]
        return res
    with patch("scipy.optimize.linprog",capture):
        cert=base.discover(system)
    assert point is not None
    return point,cert
