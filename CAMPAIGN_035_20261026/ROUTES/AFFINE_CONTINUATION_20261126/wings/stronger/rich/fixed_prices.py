"""Discover local and global inequality duals at fixed linking prices.

The returned sparse integer certificate is priced by the unmodified full
r26_conditional_verify.certify. Floats and the mini-LP optima are proposals.
"""
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack


def search(system, initial, target):
    import r26_conditional_verify as base

    g,b,blocks,tags=system[:4]
    cross=system[4] if len(system)>4 else None
    auxiliary=system[5] if len(system)>5 else 0
    width=blocks[0].shape[1]
    scale=base.COEFFICIENT
    mult=base.MULTIPLIER
    v=np.zeros(g.shape[1]-1)
    for i,z in initial[1]:
        if i<len(v):v[i]=z/mult
    global_obj=np.r_[-v[:20],1.,-v[20:]]
    caps=[1]*5+[30]*5+[40]*10+[1]*(g.shape[1]-20)
    gp=linprog(-global_obj,A_ub=g/scale,b_ub=b/scale,bounds=list(zip([0.]*len(caps),caps)))
    def pack(x):
        a=np.rint(np.maximum(0.,-x)*mult).astype(np.int64)
        return [[int(i),int(a[i])] for i in np.flatnonzero(a)]
    global_cert=pack(gp.ineqlin.marginals) if gp.success else initial[0]
    gs=base.product(global_cert,g)
    glink=[0]*(g.shape[1]-1)
    for i,z in initial[1]:
        if i<len(glink):glink[i]+=int(z)*scale
    unit=scale*mult
    gs_cost=sum(z*int(b[i]) for i,z in global_cert)+sum(max(0,-r-s)*c for r,s,c in zip(gs,glink[:20]+[-unit]+glink[20:],caps))
    if cross is not None:
        cross_cert=[(i,z) for i,z in initial[-1] if i<len(cross[1])]
        gs_cost+=sum(z*int(cross[1][i]) for i,z in cross_cert)
    else:cross_cert=[]
    budget=float(target)-gs_cost/unit
    if budget<0:
        # Even zero residual on all groups would miss this threshold.
        budget=-np.inf
    local_limits=[];bound_upper=[]
    for k in range(5):
        for j,cap in [(5+k,15),(10+k,5*(4-k)),(15+k,5*k)]:
            row=np.zeros(width);row[j]=1;row[k]=-cap;local_limits.append(row);bound_upper.append(0.)
    if width-auxiliary>20:
        row=np.zeros(width);row[20]=1;row[4]=-1;local_limits.append(row);bound_upper.append(0.)
    limits=csr_matrix(local_limits)
    xbounds=[(0,None)]*(width-auxiliary)+[(0,1)]*auxiliary
    mass=np.zeros((1,width));mass[0,:5]=1
    cert=[global_cert,initial[1]]
    solved=0
    for jj,block in enumerate(blocks):
        prices=np.zeros(width)
        prices[:20]=v[:20]
        tx,tt=tags[jj] if isinstance(tags[jj],tuple) else (tags[jj],False)
        prices[:5]+=(v[20] if tx else 0)+(v[-1] if tt else 0)
        if width-auxiliary>20:prices[20]=v[21]
        if cross_cert:prices-=np.array(base.product(cross_cert,cross[0][jj]),dtype=float)/unit
        old=[(i,z) for i,z in initial[2+jj] if i<len(block)]
        residual=prices-np.array(base.product(old,block),dtype=float)/unit
        cost=max(residual[k]+15*max(0.,residual[k+5])+5*(4-k)*max(0.,residual[k+10])+5*k*max(0.,residual[k+15])
                 +(max(0.,residual[20]) if k==4 and width-auxiliary>20 else 0.) for k in range(5))
        if auxiliary:cost+=np.maximum(residual[-auxiliary:],0).sum()
        if cost<=budget-2e-8:
            cert.append(old);continue
        mat=vstack((csr_matrix(block/scale),limits),format='csr')
        br=np.r_[np.zeros(len(block)),bound_upper]
        loc=linprog(-prices,A_ub=mat,b_ub=br,A_eq=mass,b_eq=[1.],bounds=xbounds)
        if loc.success:
            cert.append(pack(loc.ineqlin.marginals[:len(block)]))
        elif loc.status==2:
            # Some kernel modes have no feasible unit-mass configuration.
            # An elastic relaxation supplies a finite dual for that mode.
            from scipy.sparse import hstack
            loc=linprog(np.r_[-prices,100.],A_ub=hstack((mat,csr_matrix(-np.ones((len(br),1))))),b_ub=br,
                        A_eq=np.column_stack((mass,[0.])),b_eq=[1.],bounds=xbounds+[(0,None)])
            cert.append(pack(loc.ineqlin.marginals[:len(block)]) if loc.success else old)
        else:cert.append(old)
        solved+=1
    if cross is not None:cert.append(cross_cert)
    bound=base.certify(system,cert)
    return bound,cert,solved
