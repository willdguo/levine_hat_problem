"""Candidate linear inequalities proved in KERNEL_COVARIANCE.md."""
from fractions import Fraction as F


def augment(system,intervals,m,n,p,q,t):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    assert F(3,4)<=m<=n<=1 and F(1,2)<=p<=q<=1 and t>=F(5,8)
    g,b,blocks,tags,(cross,limits),aux=system
    assert len(intervals)==len(blocks)==len(cross)
    U=F(3,2)-m/4-2*t
    assert U>=0
    H=max(4*(2-x+q*(3*x/2-1)-2*t) for x in (m,n))
    high_only=min(4*(1-x/2+p*(3*x/2-1)-(F(1,2)+x/4)) for x in (m,n))
    paid=min(4*(p*x+(1-p)*(1-x)/2-F(5,8)) for x in (m,n))
    lower=max(F(0),high_only,paid)
    A=('high',lower,max(H,lower))
    L=('low',F(0),4*U)
    X=('both',lower,max(H,lower))
    K=('count',4*p,4*q)
    def linear_row(width, terms):
        coeff=[F(0)]*width
        for i,x in terms:coeff[i]+=x
        return np.array([lower_integer(x) for x in coeff],dtype=np.int64)

    def expression(which,w,yfactor):
        terms=[(5+k,yfactor/3) for k in range(5)]
        if which=='count':terms.extend((k,k*w) for k in range(5))
        if which in ('high','both'):terms.extend((15+k,w) for k in range(5))
        if which in ('low','both'):terms.extend((10+k,w) for k in range(5))
        return terms
    limits_new=[]
    for _,a,hi in (K,L,A,X):limits_new.extend((0,-a*U,0,hi*U))
    cuts=[U*F(i,8) for i in range(9)]
    limits_new.extend(4*z*z for z in cuts)
    local=[]; cross_new=[]
    for blk,prev,iv in zip(blocks,cross,intervals):
        width=blk.shape[1]
        c=max(F(0),1-n/2-iv[1]);e=max(c,1-m/2-iv[0])
        local_rows=[]
        for ay,by in ((F(1),-c),(F(-1),e)):
            for sign,P in ((1,q),(-1,p)):
                terms=[(k,sign*(k-4*P)*by) for k in range(5)]
                terms.extend((5+k,sign*(k-4*P)*ay/3) for k in range(5))
                local_rows.append(linear_row(width,terms))
        local.append(np.vstack((blk,local_rows)))
        cs=[]
        for which,a,hi in (K,L,A,X):
            for w,s in ((c,-hi),(c-U,-a),(-e,a),(U-e,hi)):
                cs.append(linear_row(width,expression(which,w,s)))
        for z in cuts:cs.append(linear_row(width,expression('both',c,-(H-8*z))))
        cross_new.append(np.vstack((prev,cs)))
    return g,b,local,tags,(cross_new,np.r_[limits,[upper_integer(x) for x in limits_new]]),aux


def condition(system,m,n,p,q,t,low,high):
    """Add the hypothesis low <= d - E K <= high on one stated branch."""
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    assert F(3,4)<=m<=n<=1 and F(1,2)<=p<=q<=1
    assert 0<=low<=high<=F(3,2)-m/4-2*t
    g,b,blocks,tags,cross,aux=system
    rows=np.zeros((2,g.shape[1]),dtype=g.dtype)
    rows[0,5:10]=lower_integer(F(-1))
    rows[1,5:10]=lower_integer(F(1))
    local=[]
    for block in blocks:
        row=np.zeros(block.shape[1],dtype=block.dtype)
        for k in range(5):
            row[k]=lower_integer(min(8*(t-(1-x/2))+4*low-k*(3*x/2-1) for x in (m,n)))
            row[10+k]=row[15+k]=lower_integer(F(1))
        local.append(np.vstack((block,row)))
    return np.vstack((g,rows)),np.r_[b,upper_integer(-3*low),upper_integer(3*high)],local,tags,cross,aux
