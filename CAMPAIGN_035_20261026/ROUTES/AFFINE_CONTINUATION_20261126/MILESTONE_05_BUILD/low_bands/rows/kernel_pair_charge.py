"""Price the exact mean kernel charge of the unique high pair on count two."""
from fractions import Fraction as F


def augment(system,mode,m,n,p,q,a=F(0)):
    import numpy as np
    from r26_conditional_verify import lower_integer
    from r27_pair_graph_catalogue import SHAPES,features
    from r27_pair_graph_moments import integer_row
    assert F(1,2)<=p<=q<=1 and F(3,4)<=m<=n<=1 and a>=0
    g,b,blocks,tags,(prior,limits),aux=system
    width=blocks[0].shape[1];graph=mode in (36,40,41);assert graph or mode==25
    # This operation must be called on the actual unpadded physical group columns.
    if graph:
        suffix=5+(11 if mode in (40,41) else 0)
        tagged=width-suffix-11;first=tagged-len(SHAPES)
        for k in (2,3,4):
            sh=[(first+j,shape) for j,shape in enumerate(SHAPES) if shape[0]==k]
            assert sum(1 for col,ss in sh if ss[0]==2)==(2 if k==2 else 0)
            mass={k:-1,**{col:1 for col,ss in sh}}
            for witness in (mass,{i:-v for i,v in mass.items()},{tagged+5+k:2,15+k:-1}):
                row=integer_row(width,witness)
                assert all(np.any(np.all(B==row,axis=1)) for B in blocks)
        present=next(first+i for i,sh in enumerate(SHAPES) if sh[0]==2 and features(*sh)[0]==1)
        assert sum(sh[0]==2 and features(*sh)[0]==0 for sh in SHAPES)==1
    pos=[0,0,1,2,4];cap=5-m/2
    upper=[[F(k==3)*(1/(2*p)-1)+F(k==4)*(2/p-2) for k in range(5)]]
    for z in {p,(p+q)/2,q}:
        upper.append([pos[k]-2*z*k+4*z*z for k in range(5)])
    lower=[[pos[k]-(p+q)*k+4*p*q for k in range(5)],
           [F(k==3)*(1/(2*q)-1)+F(k==4)*(2/q-2) for k in range(5)]]
    rows=set()
    def add(coeff,sign,extras):
        row=[F(0)]*width
        for k in range(5):row[5+k]=sign*coeff[k]
        for col,val in extras:row[col]+=val
        rows.add(tuple(lower_integer(v) for v in row))
    for h in upper:
        add(h,-1,[(2,a),(17,-1)]) # all two-high line deficits >=a
        add(h,-1,[(7,1),(2,-2*cap)]) # two uncharged physical directions
        if graph:
            add(h,-1,[(tagged+1,30)])
            add(h,-1,[(present,a),(tagged,60),(tagged+1,30),(17,-1)])
    for h in lower:
        add(h,1,[(7,-1)]);add(h,1,[(2,-cap)])
        if graph:add(h,1,[(tagged+1,-30),(present,-cap)])
    extra=np.asarray(sorted(rows),dtype=blocks[0].dtype)
    return g,b,blocks,tags,([np.vstack((B,extra)) for B in prior],np.r_[limits,np.zeros(len(extra),dtype=limits.dtype)]),aux
