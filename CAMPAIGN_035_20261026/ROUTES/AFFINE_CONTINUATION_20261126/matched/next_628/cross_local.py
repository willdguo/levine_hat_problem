"""Localize global cross rows allowing separately marked raw and oriented-high deficits."""
from fractions import Fraction as F
from math import floor
import rooted_window as law

def augment(system,mode,m,n,p,q):
    import numpy as np
    assert mode in (40,41) and F(17,20)<=m<=n<=F(173,200)
    g,b,blocks,tags,(cross,rhs),aux=system
    width=blocks[0].shape[1];raw0=width-21
    assert width-aux in (20,21) and raw0>=21
    # Keep raw and nonraw signed weights separate. All other non-anchor
    # auxiliary coordinates are nonnegative and at most their group mass.
    first=range(20)
    keep=tuple(first)+tuple(range(raw0,raw0+4))
    omitted=[j for j in range(20,width) if j not in keep]
    cols=list(keep)
    heads=None
    for group in cross:
        group=np.asarray(group,dtype=np.int64)
        assert group.shape==(len(rhs),width)
        reduced=group[:,cols].copy()
        # Coefficients are in the native integer scale. Adding their negative
        # total to every count price subtracts at most that total times mass.
        assert int(np.max(np.abs(group)))*(1+len(omitted)) < 2**62
        if omitted:reduced[:,:5]+=np.minimum(group[:,omitted],0).sum(axis=1)[:,None]
        heads=reduced if heads is None else np.minimum(heads,reduced)
    t=law.prior.TARGET;hi=t+law.prior.EPSILON;proposed=set()
    total={(*map(int,row),int(limit)) for row,limit in zip(heads,rhs)}
    for pack in total:
        c=pack[:24];u=pack[24]
        # A globally summed raw spectator price equal to zero in every
        # high count gives the ordinary rooted projection as a special case.
        kprice=law.kernel_min(c[5:10],p,q);lp=law.exterior_min(c[10:14],p,q)
        gap=law.exterior_min(c[16:20],p,q)
        raw=law.exterior_min(tuple(F(x)+F(y,2) for x,y in zip(c[16:20],c[20:24])),p,q)
        eta=hi if kprice>=0 else t
        for base,slope in law.count_lines(c[:5],p,q):
            row=[0]*width
            for k in range(5):
                row[k]=floor(base+slope*k-u+min(kprice*(6*(1-z/2)+F(3*k,4)*(3*z/2-1)-6*eta) for z in (m,n)))
                if k<4:row[10+k]=floor(lp-F(3,4)*kprice)
                if k:
                    row[15+k]=floor(gap-F(3,4)*kprice)
                    row[raw0+k-1]=floor(2*(raw-gap))
            if max(row)>0:proposed.add(tuple(row))
    if not proposed:return system
    added=np.asarray(sorted(proposed),dtype=blocks[0].dtype)
    return g,b,[np.vstack((z,added)) for z in blocks],tags,(cross,rhs),aux
