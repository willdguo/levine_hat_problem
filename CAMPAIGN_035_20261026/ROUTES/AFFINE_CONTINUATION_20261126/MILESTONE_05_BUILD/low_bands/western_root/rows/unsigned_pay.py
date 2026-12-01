"""The paid exterior and marked-low comparisons with the true raw high deficit."""
from fractions import Fraction as F
from itertools import product


def augment(system,detail,m,n,p,q,target,kernel_loss=F(0)):
    import numpy as np
    import matched_rows
    from r26_conditional_verify import lower_integer,upper_integer
    physical={33:28,34:29,35:31,36:30,40:30,41:30}
    if detail not in physical:return system
    assert F(3,4)<=m<=n<=1 and F(1,2)<=p<=q<=1
    rcap=matched_rows.density_ceiling(m,target,kernel_loss)
    if rcap<p:raise ValueError('The matched-density bound excludes this rectangle')
    qmax=min(q,rcap)
    budget=max(F(5,8)-v*u-(1-v)*(1-u)/2 for v,u in product((p,qmax),(m,n)))
    g,b,blocks,tags,(prev,limits),aux=system
    crosscaps=[]
    for j in range(9):
        eta=F(j,8)
        rho=matched_rows.rooted((1-eta)*qmax+eta*rcap)
        crosscaps.append((eta,rho,4*rho*budget))
    locs=[];cross=[]
    for block,old in zip(blocks,prev):
        w=block.shape[1]
        component=w-(11 if detail in (40,41) else 0)-5
        unsigned=component-int(physical[detail] in (30,31))-4
        assert 20<unsigned<component and old.shape[1]==w
        local=np.zeros((3,w),dtype=np.int64)
        for k in range(5):
            paid=min(k*u+(4-k)*(1-u)/2-F(5,2) for u in (m,n))
            unit=min((k-2)*(3*u/2-1) for u in (m,n))
            local[0,k]=local[1,k]=lower_integer(paid)
            local[2,k]=lower_integer(unit)
            local[1,10+k]=lower_integer(-1)
            if k:local[:,unsigned+k-1]=lower_integer(-2)
        local[1,component]=lower_integer(1)
        local[1,component+1]=lower_integer(F(1,2))
        locs.append(np.vstack((block,local)))
        ext=np.zeros((len(crosscaps),w),dtype=np.int64)
        for i,(eta,rho,_) in enumerate(crosscaps):
            ext[i,component]=lower_integer(eta)
            ext[i,component+1]=lower_integer(F(1,2))
            ext[i,12]=lower_integer(-eta)
            ext[i,13]=lower_integer(-1)
            ext[i,unsigned:unsigned+4]=lower_integer(-2*rho)
        cross.append(np.vstack((old,ext)))
    rhs=np.r_[limits,np.asarray([upper_integer(v) for _,_,v in crosscaps],dtype=limits.dtype)]
    return g,b,locs,tags,(cross,rhs),aux
