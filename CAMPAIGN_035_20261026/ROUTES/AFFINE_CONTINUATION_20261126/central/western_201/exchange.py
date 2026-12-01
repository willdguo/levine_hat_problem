"""Numerical separation on a restricted row system; only exact full QLP pricing accepts."""
import time
import numpy as np
from scipy.sparse import csr_matrix,block_diag,hstack,vstack
from scipy.optimize._highspy._core import HighsStatus


def generate(system,seeds,exact_price,target,*,iterations=18,seconds=40,log=None):
    from warm_lp import WarmLP
    import r26_conditional_verify as base
    g,rhs,blocks,tags,(cross,limits),aux=system
    mult=base.COEFFICIENT
    ng,gw=g.shape;bs=[len(x) for x in blocks];groups=len(bs);w=blocks[0].shape[1];eq=gw-1
    # Origin-specific nonzero multipliers provide initial inequality pools.
    active=[set() for _ in blocks]
    for seed in seeds:
        if len(seed)!=groups+3:continue
        for j,rows in enumerate(seed[2:-1]):active[j].update(i for i,v in rows if v and 0<=i<bs[j])
    # Include only valid native support bounds in the auxiliary discovery LP.
    # Their prices are dropped before the original cap-aware checker evaluates.
    bounded=[]
    for k in range(5):
        for pos,cap in ((5+k,15),(10+k,5*(4-k)),(15+k,5*k)):
            row=np.zeros(w);row[pos]=1;row[k]=-cap;bounded.append(row)
    if w-aux>20:
        row=np.zeros(w);row[20]=1;row[4]=-1;bounded.append(row)
    for pos in range(w-aux,w):
        row=np.zeros(w);row[pos]=1;row[:5]=-1;bounded.append(row)
    bounded=csr_matrix(np.array(bounded))
    arrays=[];mapping=[(0,i) for i in range(ng)]
    for j,rows in enumerate(active):
        ix=sorted(rows); part=csr_matrix(blocks[j][ix]/mult)
        arrays.append(vstack((part,bounded),format='csr'))
        mapping.extend((2+j,i) for i in ix)
        mapping.extend([None]*bounded.shape[0])
    a=block_diag([csr_matrix(g/mult),*arrays],format='csr')
    br=np.r_[rhs/mult,np.zeros(a.shape[0]-ng)]
    extra=hstack((csr_matrix((len(limits),gw)),*(csr_matrix(c/mult) for c in cross)),format='csr')
    a=vstack((a,extra),format='csr');br=np.r_[br,limits/mult]
    mapping.extend((2+groups,i) for i in range(len(limits)))
    assert a.shape[0]==len(mapping)
    head=np.eye(eq,gw);head[20:,20:]=np.eye(eq-20,gw-20,k=1)
    eqs=[csr_matrix(head)]
    for tag in tags:
        main,tail=tag if isinstance(tag,tuple) else (tag,False)
        mat=np.zeros((eq,w));mat[:20,:20]=-np.eye(20)
        mat[20,:5]=-int(main)
        if w-aux>20:mat[21,20]=-1
        if isinstance(tag,tuple):mat[-1,:5]=-int(tail)
        eqs.append(csr_matrix(mat))
    links=hstack(eqs,format='csr')
    nv=a.shape[1]
    # Uniform elastic variable keeps the numerical problem feasible. Any
    # output is charged and accepted only by the entirely unmodified system.
    a=hstack((a,csr_matrix(-np.ones((a.shape[0],1)))),format='csr')
    links=hstack((links,csr_matrix((eq,1))),format='csr')
    caps=[1]*5+[30]*5+[40]*10+[1]*(gw-20)
    lims=[(0,x) for x in caps]+[(0,None)]*(nv-gw+1)
    solver=WarmLP(a,br,lims,links,np.zeros(eq));h=solver.highs
    h.setOptionValue('time_limit',float(seconds))
    h.setOptionValue('primal_feasibility_tolerance',1e-8);h.setOptionValue('dual_feasibility_tolerance',1e-8)
    mapping.extend((1,i) for i in range(eq))
    obj=np.zeros(nv+1);obj[20]=-1;obj[-1]=200
    best=None;begin=time.monotonic()
    for step in range(iterations):
        if time.monotonic()-begin>=seconds:break
        result=solver.solve(obj);sol=h.getSolution()
        if not sol.dual_valid:break
        dual=sol.row_dual
        assert len(dual)==len(mapping)
        improved=False
        for den in (2**22,2**32,2**40):
            out=[[] for _ in range(groups+3)]
            for i,where in enumerate(mapping):
                if where is None:continue
                part,j=where
                value=round(-float(dual[i])*den)
                if part!=1:value=max(0,value)
                if value:out[part].append([j,value])
            ub=exact_price(system,out,den)
            if best is None or ub<best[0]:best=ub,out,den;improved=True
            if ub<=target:return best
        if not result.success:break
        x=np.array(sol.col_value);slack=x[-1]
        chosen=[]
        for j,block in enumerate(blocks):
            lo=gw+j*w;segment=x[lo:lo+w]
            if np.max(np.abs(segment))<1e-13:continue
            values=block@segment/mult - slack
            if active[j]:values[list(active[j])]=-np.inf
            ids=np.flatnonzero(values>1e-9)
            if len(ids)>20:
                ids=ids[np.argpartition(values[ids],-20)[-20:]]
            for i in ids:chosen.append((j,int(i)))
        if log:log(step,len(mapping),len(chosen),None if best is None else str(best[0]),float(slack),float(x[20]))
        if not chosen:break
        starts=[0];idx=[];coeff=[]
        for j,i in chosen:
            active[j].add(i);vals=blocks[j][i];cols=np.flatnonzero(vals)
            idx.extend((gw+j*w+cols).tolist());coeff.extend((vals[cols]/mult).tolist())
            idx.append(nv);coeff.append(-1.0);starts.append(len(idx));mapping.append((2+j,i))
        added=len(chosen)
        status=h.addRows(added,np.full(added,-np.inf),np.zeros(added),len(coeff),np.array(starts,dtype=np.int32),
                         np.array(idx,dtype=np.int32),np.array(coeff,dtype=float))
        assert status==HighsStatus.kOk
    return best
