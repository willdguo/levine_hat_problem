"""Native rational certificate pricing at arbitrary positive integer dual denominator."""
from fractions import Fraction as F
from unittest.mock import patch


def price(system,certificate,denominator):
    import r26_conditional_verify as base
    assert isinstance(denominator,int) and denominator>0
    # certify normalizes every integer multiplier, link price and objective by this
    # same denominator. The fixed matrix quantization base.COEFFICIENT is unchanged.
    with patch.object(base,'MULTIPLIER',denominator):return base.certify(system,certificate)


def solve(system,cache,target,elastic=True):
    import numpy as np
    from scipy.sparse import block_diag,csr_matrix,hstack,vstack
    from scipy.optimize._highspy._core import HighsStatus
    from warm_lp import WarmLP
    import r26_conditional_verify as base
    g,rhs,blocks,tags=system[:4];cross=system[4];aux=system[5];scale=base.COEFFICIENT
    A=block_diag([csr_matrix(z) for z in (g,*blocks)],format='csr')/scale
    b=np.r_[rhs/scale,np.zeros(A.shape[0]-len(rhs))]
    rows,limits=cross
    add=hstack((csr_matrix((len(limits),g.shape[1])),*(csr_matrix(z) for z in rows)),format='csr')
    A=vstack((A,add/scale),format='csr');b=np.r_[b,limits/scale]
    eq=g.shape[1]-1;width=blocks[0].shape[1];top=np.eye(eq,g.shape[1]);top[20:,20:]=np.eye(eq-20,g.shape[1]-20,k=1)
    links=[csr_matrix(top)]
    for tag in tags:
        main,tail=tag if isinstance(tag,tuple) else (tag,None)
        z=np.zeros((eq,width));z[:20,:20]=-np.eye(20);z[20,:5]=-int(main)
        if width-aux>20:z[21,20]=-1
        if tail is not None:z[-1,:5]=-int(tail)
        links.append(csr_matrix(z))
    links=hstack(links,format='csr')
    if elastic:
        A=hstack((A,csr_matrix(-np.ones((len(b),1)))),format='csr');links=hstack((links,csr_matrix((eq,1))),format='csr')
    model=WarmLP(A,b,[(0,None)]*A.shape[1],links,np.zeros(eq));h=model.highs
    h.setOptionValue('dual_feasibility_tolerance',1e-8);h.setOptionValue('primal_feasibility_tolerance',1e-8)
    key=(A.shape,links.shape,elastic);warm=key in cache and h.setBasis(cache[key])==HighsStatus.kOk
    obj=np.zeros(A.shape[1]);obj[20]=-1
    if elastic:obj[-1]=100
    result=model.solve(obj)
    if not result.success:
        if not elastic:return solve(system,cache,target,True)
        cert=base.discover(system);return base.certify(system,cert),cert,base.MULTIPLIER,{'fallback':True}
    basis=h.getBasis()
    if basis.valid:cache[key]=basis
    dual=np.asarray(h.getSolution().row_dual);best=None;tested={}
    for den in (2**22,2**32,2**40):
        def pack(arr,positive):
            out=[]
            for i,value in enumerate(arr):
                z=round(-float(value)*den)
                if positive:z=max(0,z)
                if z:out.append([i,z])
            return out
        weights=[pack(dual[:len(g)],True),pack(dual[A.shape[0]:],False)];pos=len(g)
        for block in blocks:
            weights.append(pack(dual[pos:pos+len(block)],True));pos+=len(block)
        weights.append(pack(dual[pos:A.shape[0]],True))
        u=price(system,weights,den);tested[str(den)]=str(u)
        if best is None or u<best[0]:best=(u,weights,den)
        if u<=target:break
    return (*best,dict(warm=bool(warm),iterations=h.getInfo().simplex_iteration_count,elastic=elastic,slack=float(result.x[-1]) if elastic else 0.0,objective=float(obj@result.x),tested=tested))
