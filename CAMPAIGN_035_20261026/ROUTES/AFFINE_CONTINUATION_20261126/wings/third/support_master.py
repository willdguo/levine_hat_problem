"""Compress a numerical native dual to one exact supporting row on global variables."""
from fractions import Fraction as F
import high_precision


def caps(width):return [1]*5+[30]*5+[40]*10+[1]*(width-20)


def local_support(system,cert,den=2**22):
    """Return global link prices, with zero score price, and their exact support."""
    w=system[0].shape[1];v=[F(0)]*(w-1)
    for idx,z in cert[1]:v[idx]+=F(z,den)
    row=tuple([*v[:20],F(0),*v[20:]])
    payment=1+sum(max(F(0),-x)*cap for x,cap in zip(row,caps(w)))
    raw=high_precision.price(system,[[],*cert[1:]],den)
    return row,raw-payment


def exact_master(rows,bounds,objective,cert,den):
    """Rational box correction for nonnegative variables, X_j <= bounds[j]."""
    price=[F(0)]*len(bounds);score=F(0)
    for i,z in cert:
        assert 0<=i<len(rows) and isinstance(z,int) and z>=0
        coeff,rhs=rows[i];mult=F(z,den);score+=mult*rhs
        for j,val in enumerate(coeff):price[j]+=mult*val
    return score+sum(max(F(0),v-r)*cap for v,r,cap in zip(objective,price,bounds))


def check_exact_recombination(system,cert,den=2**22):
    import r26_conditional_verify as base
    g,b=system[:2];w=g.shape[1]
    # Normalize only the referenced original global rows.
    rows=[];weights=[]
    for i,z in cert[0]:
        rows.append((tuple(F(int(c),base.COEFFICIENT) for c in g[i]),F(int(b[i]),base.COEFFICIENT)))
        weights.append([len(rows)-1,z])
    rows.append(local_support(system,cert,den));weights.append([len(rows)-1,den]);obj=[0]*w;obj[20]=1
    assert exact_master(rows,caps(w),obj,weights,den)==high_precision.price(system,cert,den)
    return rows[-1]


def master_system(system,native_facets,line_rows=(),m=F(3,4),n=F(1)):
    import r26_conditional_verify as base
    import fano_aux
    g,b=system[:2];w=g.shape[1];use=bool(line_rows);pad=(F(0),)*5 if use else ()
    rows=[(tuple(F(int(c),base.COEFFICIENT) for c in row)+pad,F(int(r),base.COEFFICIENT)) for row,r in zip(g,b)]
    rows.extend((tuple(x)+pad,F(r)) for x,r in native_facets)
    bounds=caps(w)
    if use:
        for x,y,r in fano_aux.reduced_rows(line_rows):rows.append((tuple(x)+(F(0),)*(w-20)+tuple(y),r))
        bounds += [1,2*(4+n),2*(5-m/2),2*(5-m/2),2*(5-m/2)]
    objective=[0]*len(bounds);objective[20]=1
    return rows,bounds,objective


def discover(rows,bounds,objective,target):
    import numpy as np
    from scipy.optimize import linprog
    lhs=np.asarray([x for x,r in rows],dtype=float);rhs=np.asarray([r for x,r in rows],dtype=float)
    # Elastic column is discovery-only. Direct rational weak duality decides validity.
    opt=linprog(np.r_[-np.asarray(objective,dtype=float),100.],A_ub=np.column_stack((lhs,-np.ones(len(rhs)))),
                b_ub=rhs,bounds=[(0,float(z)) for z in bounds]+[(0,None)],options={'threads':1})
    assert opt.success,opt.message
    best=None
    for den in (2**22,2**36,2**44):
        cert=[[i,round(max(0.,-float(v))*den)] for i,v in enumerate(opt.ineqlin.marginals) if round(max(0.,-float(v))*den)>0]
        upper=exact_master(rows,bounds,objective,cert,den)
        if best is None or upper<best[0]:best=(upper,cert,den)
        if upper<=target:break
    return best

def combine(system,candidates,target):
    """Optimize several support facets, then lift that combination to one native dual."""
    from math import gcd,lcm
    from collections import defaultdict
    import r26_conditional_verify as base
    if not candidates:return None
    facets=[local_support(system,c,den) for c,den in candidates]
    rows,bounds,obj=master_system(system,facets)
    bound,weights,master_den=discover(rows,bounds,obj,target)
    ng=len(system[0]);used=[(i-ng,z) for i,z in weights if i>=ng]
    scale=master_den*lcm(*(candidates[i][1] for i,z in used))
    group_count=len(system[2]);out=[defaultdict(int) for _ in range(group_count+3)]
    for i,z in weights:
        if i<ng:out[0][i]+=z*(scale//master_den)
    for i,z in used:
        proof,den=candidates[i]; factor=z*(scale//(den*master_den))
        for j,vec in enumerate(proof[1:],1):
            for k,v in vec:out[j][k]+=factor*v
    common=scale
    for part in out:
        for v in part.values():common=gcd(common,abs(v))
    cert=[sorted([[k,v//common] for k,v in part.items() if v]) for part in out];scale//=common
    exact=high_precision.price(system,cert,scale)
    # Costs of residuals are convex and positively homogeneous, so the lifted
    # full-system correction cannot exceed the sum of the separate supports.
    assert exact<=bound,(exact,bound)
    return exact,cert,scale,dict(mixed_facets=len(used),master_bound=str(bound))
