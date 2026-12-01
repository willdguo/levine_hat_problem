"""Rows valid after simultaneous finite row/column sign maximization."""
from fractions import Fraction as F


def augment(system,mode,m,n,p,q,kernel,lex,density):
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,b,blocks,tags,(cross,lim),aux=system;w=blocks[0].shape[1]
    assert mode in (25,36,40,41)
    low=3-m/2;high=1+3*n/2;graph=mode!=25
    xcol=w-10-(11 if mode in (40,41) else 0)
    new_global=[];new_local=[];new_cross=[]
    def term(width,entries):
        row=[F(0)]*width
        for i,x in entries:row[i]+=x
        return tuple(lower_integer(v) for v in row)
    for k in range(5):
        for index,cap in ((5+k,3*low),(10+k,(4-k)*low),(15+k,k*high)):
            new_local.append(term(w,[(index,1),(k,-cap)]))
        if graph and k:
            new_local.append(term(w,[(15+k,1),(xcol+k-1,-2),(k,-2*k)]))
    laws=kernel.inequalities(p,q)
    for i,coeff in enumerate(laws):
        entries=[(k,3*low*c) for k,c in enumerate(coeff)]+[(5+k,-c) for k,c in enumerate(coeff)]
        new_global.append(term(g.shape[1],entries))
        if i<2:new_local.append(term(w,entries))
    for wanted,lo,hi in ((True,p,q),(False,1-q,1-p)):
        for highmark,start,cap in ((True,15,high),(False,10,low)):
            a=density.scale(lo,hi);types=[[]] if a is None else [[],[]]
            for k in range(5):
                pop=k if highmark else 4-k
                if pop==0:continue
                j=k-int(highmark) if wanted else 4-k-int(not highmark)
                ds=[F(j==3)-lex.rooted(lex.dyadic_above(hi))]
                if a is not None:ds.append(F(j==3)-4*a*a+2*a*j-density.choose(j,2))
                for vals,c in zip(types,ds):vals.extend(((k,pop*cap*c),(start+k,-c)))
            new_global.extend(term(g.shape[1],e) for e in types)
        if graph:
            a=density.scale(lo,hi);types=[[]] if a is None else [[],[]]
            for k in range(1,5):
                j=k-1 if wanted else 4-k
                ds=[F(j==3)-lex.rooted(lex.dyadic_above(hi))]
                if a is not None:ds.append(F(j==3)-4*a*a+2*a*j-density.choose(j,2))
                for vals,c in zip(types,ds):vals.extend(((k,2*k*c),(15+k,-c),(xcol+k-1,2*c)))
            new_cross.extend(term(w,e) for e in types)
    gg=np.asarray(sorted(set(new_global)),dtype=g.dtype);ll=np.asarray(sorted(set(new_local)),dtype=blocks[0].dtype)
    if new_cross:
        cc=np.asarray(sorted(set(new_cross)),dtype=blocks[0].dtype)
        cx=([np.vstack((pr,cc)) for pr in cross],np.r_[lim,np.zeros(len(cc),dtype=lim.dtype)])
    else:cx=(cross,lim)
    return np.vstack((g,gg)),np.r_[b,np.zeros(len(gg),dtype=b.dtype)],[np.vstack((z,ll)) for z in blocks],tags,cx,aux
