"""Use different degree-moment prices on raw high deficits and their complements."""
from fractions import Fraction as F
from itertools import combinations
from math import comb

from kernel_graph import graph_layout


def row(width,detail,n,relation,b,c):
    from r27_pair_graph_catalogue import SHAPES,features
    assert relation in ('present','missing')
    tag,shapes=graph_layout(width,detail);cap=3*F(n)/2-1;assert cap>0
    b,c=F(b),F(c)
    output=[F(0)]*width
    for k in range(1,5):
        output[k]-=3*c*c*k
        raw=tag+5+k
        output[raw]+=6*(c*c-b*b)/cap
        if k>=2:
            U=tag+2*(k-2)
            if relation=='missing':output[U]+=120*(b-c)/cap
            else:
                output[U]-=120*(b-c)/cap
                output[raw]+=4*(b-c)*(k-1)/cap
    for (index,k,missing,_),shape in zip(shapes,SHAPES):
        e,opposite,wedges,tri,miss=features(*shape)
        if relation=='missing':
            e=missing
            wedges=sum(bool(set(i).intersection(j)) for i,j in combinations(miss,2))
        output[index]+=4*c*e-wedges
    return output


def augment(system,detail,n,cuts):
    """cuts = [(relation,b,c),...]; all prices must be rational."""
    import numpy as np
    from r26_conditional_verify import lower_integer
    if not cuts:return system
    g,rhs,blocks,tags,(cross,limits),aux=system
    width=blocks[0].shape[1]
    cuts=sorted({tuple(lower_integer(x) for x in row(width,detail,n,*cut)) for cut in cuts})
    data=np.array(cuts,dtype=blocks[0].dtype)
    return g,rhs,blocks,tags,([np.vstack((z,data)) for z in cross],np.r_[limits,np.zeros(len(data),dtype=limits.dtype)]),aux


def separate(groups,detail,n,denominator=2048):
    import numpy as np
    from r27_pair_graph_catalogue import SHAPES,features
    v=np.asarray(groups,dtype=float).sum(axis=0);width=len(v);tag,sh=graph_layout(width,detail)
    T=float(3*F(n)/2-1);assert T>0
    p=sum(k*v[k] for k in range(5))/4;w=sum(2*v[tag+5+k] for k in range(1,5))/(4*T)
    miss=5*sum(v[tag+2*(k-2)] for k in range(2,5))/T
    total=sum((k-1)*v[tag+5+k] for k in range(2,5))/(6*T)
    result={}
    for relation,wd in [('missing',miss),('present',total-miss)]:
        degree=sum((m if relation=='missing' else comb(k,2)-m)*v[i]
                   for i,k,m,_ in sh)/6
        b=F(round(float(np.clip(wd/w,0,1))*denominator),denominator) if w>1e-12 else F(0)
        c=F(round(float(np.clip((degree-wd)/(p-w),0,1))*denominator),denominator) if p-w>1e-12 else F(0)
        cut=(relation,b,c)
        result[relation]=(sum(float(z)*x for z,x in zip(row(width,detail,n,*cut),v)),cut)
    return result
