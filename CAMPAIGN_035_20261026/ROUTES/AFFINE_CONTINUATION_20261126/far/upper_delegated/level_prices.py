"""Level-set stabilization for full exact certificate discovery.

Numerical optimization is only for discovery. The original full-matrix
certify routine is the sole validity check on the sparse integer result.
"""
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack, hstack

def search(system, initial, target, *, rounds=16, radius=0.002, options=None, extra_cross_ids=()):
    import r26_conditional_verify as base
    g,b,blocks,tags=system[:4]
    cross=system[4] if len(system)>4 else None
    aux=system[5] if len(system)>5 else 0
    scale,mult=base.COEFFICIENT,base.MULTIPLIER
    nv=g.shape[1]-1;w=blocks[0].shape[1]
    cids=[i for i,z in initial[-1] if z and i<len(cross[1])] if cross else []
    cids=list(dict.fromkeys([*cids,*extra_cross_ids])) if cross else []
    nc=len(cids)
    costs=np.array([float(cross[1][i])/scale for i in cids]) if cross else np.zeros(0)
    theta=np.zeros(nv+nc)
    for i,z in initial[1]:
        if i<nv:theta[i]=z/mult
    if cross:
        cc=dict(initial[-1])
        for j,i in enumerate(cids):theta[nv+j]=cc.get(i,0)/mult
    center=theta.copy()
    gmat=csr_matrix(g/scale);gvec=b/scale
    gcaps=[1]*5+[30]*5+[40]*10+[1]*(g.shape[1]-20)
    limits=[]
    for k in range(5):
        for j,cap in ((5+k,15),(10+k,5*(4-k)),(15+k,5*k)):
            a=np.zeros(w);a[j]=1;a[k]=-cap;limits.append(a)
    if w-aux>20:
        a=np.zeros(w);a[20]=1;a[4]=-1;limits.append(a)
    bbox=csr_matrix(limits)
    lmat=[vstack((csr_matrix(x/scale),bbox),format='csr') for x in blocks]
    lvec=[np.zeros(x.shape[0]) for x in lmat]
    bounds=[(0,None)]*(w-aux)+[(0,1)]*aux
    mass=np.zeros((1,w));mass[0,:5]=1
    eqslack=np.column_stack((mass,[0.]))
    def prices(j):
        H=np.zeros((nv,w))
        H[:20,:20]=np.eye(20)
        tx,tt=tags[j] if isinstance(tags[j],tuple) else (tags[j],False)
        H[20,:5]=int(tx)
        if w-aux>20:H[21,20]=1
        if tt:H[-1,:5]+=int(tt)
        if nc:return np.vstack((H,-cross[0][j][cids,:]/scale))
        return H
    hs=[prices(j) for j in range(len(blocks))]
    def pack(x):
        a=np.rint(np.maximum(0.,-x)*mult).astype(np.int64)
        return [[int(i),int(a[i])] for i in np.flatnonzero(a)]
    def split_pack(x):
        a=np.rint(x*mult).astype(np.int64)
        return [[int(i),int(a[i])] for i in np.flatnonzero(a)]
    def lp(*a,**kw):
        if options:kw['options']=options
        return linprog(*a,**kw)
    records=[];rhs=[];uniq=set()
    def cut(a,right):
        # Key affects the discovery master only; the unrounded hyperplane is added.
        k=tuple(np.round(np.r_[a,right],11))
        if k in uniq:return
        uniq.add(k);records.append(a);rhs.append(right)
    best=None
    for it in range(rounds):
        theta=np.rint(theta*mult)/mult
        v=theta[:nv];gamma=theta[nv:]
        go=np.r_[-v[:20],1.,-v[20:]]
        gp=lp(-go,A_ub=gmat,b_ub=gvec,bounds=list(zip([0.]*len(gcaps),gcaps)))
        if not gp.success:return best
        gz=gp.x
        cut(np.r_[ -gz[:20],-gz[21:],np.zeros(nc),-1.,0.],-gz[20])
        cert=[pack(gp.ineqlin.marginals),split_pack(v)]
        local_cuts=[]
        for j,block in enumerate(blocks):
            payoff=theta@hs[j]
            loc=lp(-payoff,A_ub=lmat[j],b_ub=lvec[j],A_eq=mass,b_eq=[1.],bounds=bounds)
            if loc.success:
                slopes=hs[j]@loc.x;val=theta@slopes
                local_cuts.append((val,j,np.r_[slopes,0.,-1.]))
            elif loc.status==2:
                # Pricing on an impossible mode still needs a certificate valid
                # for the code's relaxed residual charge. Elastic dual suffices.
                mat=hstack((lmat[j],csr_matrix(-np.ones((len(lvec[j]),1)))),format='csr')
                loc=lp(np.r_[-payoff,100.],A_ub=mat,b_ub=lvec[j],A_eq=eqslack,b_eq=[1.],bounds=bounds+[(0,None)])
            cert.append(pack(loc.ineqlin.marginals[:len(block)]) if loc.success else [])
        if cross is not None:cert.append([[i,int(round(x*mult))] for i,x in zip(cids,gamma) if x>0])
        ub=base.certify(system,cert)
        if best is None or ub<best[0]:best=(ub,cert,it+1)
        if ub<=target:return best
        local_cuts.sort(reverse=True,key=lambda item:item[0])
        for val,_,row in local_cuts:
            if val>=local_cuts[0][0]-0.015:cut(row,0.)
        if not local_cuts:return best
        if it==rounds-1:break
        # The search box regularizes proposals. It never limits the proof domain.
        mesh=radius*(1 if it<6 else 4 if it<12 else 8)
        bs=[(float(x-mesh),float(x+mesh)) for x in center[:nv]]+[(max(0.,float(x-mesh)),float(x+mesh)) for x in center[nv:]]+[(None,None),(0,None)]
        obj=np.r_[np.zeros(nv),costs,1.,1.]
        dim=nv+nc
        A=np.array(records)
        # Project the current bundle of valid support planes to a score level
        # just below the target, using small price motion before large motion.
        # This is a discovery heuristic; final reported bounds are exact.
        grad=np.c_[np.eye(dim),np.zeros((dim,2))]
        level=np.vstack((np.c_[A,np.zeros((len(A),dim))],
                         np.r_[obj,np.zeros(dim)], np.c_[grad,-np.eye(dim)], np.c_[-grad,-np.eye(dim)]))
        budget=float(target)-3e-6
        centroid=center if best[0]>target else theta
        lv=lp(np.r_[np.zeros(dim+2),np.ones(dim)],A_ub=level,
              b_ub=np.r_[rhs,budget,centroid,-centroid],bounds=bs+[(0,None)]*dim)
        if lv.success:
            new=lv.x[:dim]
        else:
            master=lp(obj,A_ub=A,b_ub=rhs,bounds=bs)
            if not master.success:break
            new=master.x[:dim]
        if np.max(np.abs(theta-new))<1/mult/4:break
        theta=new
    return best
