"""Compile global (P,R,L,A) comparisons into group-local exterior inequalities."""
from fractions import Fraction as F
from itertools import combinations


def localize(row,rhs,m,n,t,S0):
    """Return exact twenty-column local rows, with implicit zero RHS.

    The source must be a proved <= inequality over the original twenty native
    global variables on precisely this branch. Omit any other global columns
    only if their coefficients are zero. Inputs in rational units, not the
    native integer matrix scale.
    """
    assert len(row)>=20 and all(x==0 for x in row[20:])
    r=list(map(F,row[:20]));u,m,n,t,S0=map(F,(rhs,m,n,t,S0))
    assert m<=n and t<=S0
    # R is present at all counts; L_4=A_0=0 pointwise.
    rho=min(r[5:10]);ell=min(r[10:14]);alpha=min(r[16:20])
    # Lowering to these uniform prices is exact when the source already
    # has constant prices on all nonzero components of each deficit.
    eta=S0 if rho>=0 else t
    supports=set()
    for i,j in combinations(range(5),2):
        slope=(r[j]-r[i])/(j-i)
        intercept=r[i]-i*slope
        if all(intercept+k*slope<=r[k] for k in range(5)):
            supports.add((intercept,slope))
    out=[]
    for a,b in sorted(supports):
        coeff=[]
        for k in range(5):
            def price(x):
                return a+b*k+rho*(6*(1-x/2)+F(3*k,4)*(3*x/2-1)-6*eta)-u
            coeff.append(min(price(m),price(n)))
        coeff += [F(0)]*5 + [ell-F(3,4)*rho]*5 + [alpha-F(3,4)*rho]*5
        out.append(coeff)
    assert out
    return out


def augment(system,global_rows,m,n,t,S0):
    """Append local rows. global_rows is a sequence of branch-valid (row,rhs) pairs."""
    import numpy as np
    from r26_conditional_verify import lower_integer
    head,b,blocks,*rest=system
    out=set()
    for row,rhs in global_rows:
        for v in localize(row,rhs,m,n,t,S0):
            v[14]=v[15]=F(0)
            out.add(tuple(lower_integer(x) for x in v))
    if not out:return system
    small=np.asarray(sorted(out),dtype=np.int64)
    new=[np.vstack((block,np.pad(small,((0,0),(0,block.shape[1]-20))))) for block in blocks]
    return head,b,new,*rest
