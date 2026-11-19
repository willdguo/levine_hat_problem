"""Three integer supports on the marked two-high chart in the lower wing."""
from fractions import Fraction as F
from functools import lru_cache
from math import lcm

import numpy as np

from r24_flat_verify import lift,span,SIMPLEX
from r24_signed_rank4 import graphs,root_patterns
from r25_signed_dense import BITS,orientation_classes
from r26_dense_conditional import constraints

START,END=F(139,150),F(187,200)
PRICE=F(1,6)
LABEL='1,2,92/2/5/4,5'
CAP=F(119,192)


@lru_cache(None)
def verify(start=START,end=END,cap=CAP):
    assert 0<=start<=end<=1
    basis=(1,2,92);a=2;h=5;high=(4,5)
    pairs=[(v,v^a) for v in range(1,16) if v<(v^a)]
    normals,rhs=constraints(a,pairs,high)
    words=sorted(lift(s)^v for s in span(basis) for v in SIMPLEX)
    index={w:i for i,w in enumerate(words)}
    reps,classes=orientation_classes()
    orientations=1-2*((reps[:,None]>>np.arange(15))&1)
    roots=root_patterns().astype(np.int64)
    absolute=np.abs(roots)
    walsh=1-2*((np.asarray(SIMPLEX)[:,None]>>np.arange(15))&1)
    groups=[np.all(1-2*absolute==w,axis=1) for w in walsh]
    masks=(np.asarray(words)[:,None]>>np.arange(15))&1

    def support(price,sparse):
        z=[F(sparse.get(i,0)) for i in range(len(rhs))]
        assert min(z)>=0
        signed=[F(4) if i!=a and (i&h).bit_count()%2==0 else F(0) for i in range(1,16)]
        for j,(v,w) in enumerate(pairs):
            if (v&h).bit_count()%2:
                signed[v-1]=signed[w-1]=3+(12*price if j not in high else 0)
        parity=list(signed)
        parity[a-1]+=24*price
        parity=np.asarray(parity,dtype=object)-np.asarray(z,dtype=object)@normals
        den=lcm(*(w.denominator for w in [*signed,*parity]))
        raw=np.asarray([int(w*den) for w in parity])
        penalty=np.asarray([int(w*den) for w in signed])
        tab=[]
        for mask in masks:
            charged=mask*penalty
            twice=absolute@charged-(orientations*charged)@roots.T
            assert twice.min()>=0 and not np.any(twice%2)
            least=np.stack([twice[:,g].min(1)//2 for g in groups],axis=1)
            tab.append((((1-2*mask)*walsh)@raw-8*least).max(1))
        offset=-48*price+sum(w*b for w,b in zip(z,rhs))+max((z[16]-z[15])*x for x in (start,end))
        return np.asarray(tab),den,offset

    extra={11:3,13:3,15:3,17:2,18:5,19:4,20:1,23:4}
    tables=[support(0,{}),support(PRICE,{}),support(PRICE,extra)]
    largest=F(-10);count=0
    for covered in graphs(basis):
        edges=np.asarray(covered);n=int(edges.max())+1
        y=(np.arange(1<<(n-1))[:,None]>>(np.arange(n)-1).clip(min=0))&1
        y[:,0]=0
        cuts=y[:,edges[:,0]]^y[:,edges[:,1]]
        ids=np.asarray([index[int(w)] for w in cuts@BITS])
        gauges=classes[((cuts*y[:,edges[:,0]])@BITS)[:,None]^reps]
        scale=lcm(*(den*len(ids) for tab,den,c in tables),*(c.denominator for tab,den,c in tables))
        bounds=[]
        for tab,den,c in tables:
            assert (int(np.abs(tab).max())+abs(int(c))+3)*scale<2**60
            bounds.append(tab[ids[:,None],gauges].sum(0)*(scale//(den*len(ids)))+int(c*scale))
        largest=max(largest,F(int(np.minimum.reduce(bounds).max()),48*scale))
        count+=1
    assert count==1271 and largest<=cap
    if (start,end,cap)==(START,END,CAP):assert largest==CAP
    return largest


if __name__=='__main__':
    print('Two-high signed wing cap',verify())
