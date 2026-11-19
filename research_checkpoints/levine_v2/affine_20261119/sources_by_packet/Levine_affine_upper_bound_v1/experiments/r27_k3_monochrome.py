"""Monochromatic five-hat score on the exceptional three-high extension."""
from fractions import Fraction as F
from functools import lru_cache

import numpy as np

from r24_anchor_verify import linear_group,stabilizer
from r24_flat_verify import lift,span,SIMPLEX
from r24_signed_rank4 import root_patterns
from r25_signed_dense import BITS,graph_representatives,orientation_classes

BASIS = (3,9,17,2016)
MARK = (BASIS,1,8,(4,5,6))
HIGHS = set(range(10,16))
SCALE = 48
# Subtract 3/8 of -q_a, and 5/48 of the three inner q_a+q_i+q_{i+a}<=2.
# Their restored constants, minus d/4, give 3/8-M/4.
PARITY = np.array([3]*7+[12]*2+[6]*6,dtype=np.int64)
PENALTY = np.array([0]+[8]*6+[12]*2+[6]*6,dtype=np.int64)
RAW_SUPPORT = F(35,32)
SIGNED_SUPPORT = F(133,128)
MAX_PRICE = F(7,8)


@lru_cache(None)
def verify():
    words=sorted(lift(s)^w for s in span(BASIS) for w in SIMPLEX)
    index={v:i for i,v in enumerate(words)}
    reps,classes=orientation_classes()
    signs=1-2*((reps[:,None]>>np.arange(15))&1)
    masks=(np.array(words)[:,None]>>np.arange(15))&1
    walsh=1-2*((np.array(SIMPLEX)[:,None]>>np.arange(15))&1)
    raw=(1-2*masks[:,None,:])*walsh[None,:,:]
    # Summing over genuine syndromes gives the raw support. In syndrome zero
    # the all-positive choice remains best after a penalty MAX_PRICE.
    sy=np.array([raw[index[lift(s)]] for s in span(BASIS)])
    assert F(int((sy@PARITY).max(1).sum()),len(sy)*SCALE)==RAW_SUPPORT
    zero=walsh@PARITY
    assert zero[0]==PARITY.sum() and zero[0]-max(zero[1:])>=MAX_PRICE*SCALE
    assert RAW_SUPPORT-MAX_PRICE/16==SIGNED_SUPPORT
    roots=root_patterns().astype(np.int64)
    absolute=np.abs(roots)
    groups=[np.all(1-2*absolute==w,axis=1) for w in walsh]
    tables=np.empty((len(words),len(reps)),dtype=np.int64)
    for i in range(len(words)):
        m=masks[i]*PENALTY
        twice=absolute@m-(signs*m)@roots.T
        assert twice.min()>=0 and not np.any(twice%2)
        negative=np.stack([twice[:,group].min(1)//2 for group in groups],axis=1)
        tables[i]=((raw[i]@PARITY)[None,:]-8*negative).max(1)

    G=np.array([g for g in stabilizer(linear_group(),BASIS) if set(g[list(HIGHS)])==HIGHS])
    largest=F(-10)
    for edges in graph_representatives(BASIS,words,index,G,anchor=1,kernel=8,expected=(32792,2925)):
        n=1+max(max(edge) for edge in edges)
        physical=[frozenset(ed) for ed in edges]
        triangle=physical[1]|physical[3]|physical[5]
        thirds=[physical[x-1]&physical[x] for x in (10,12,14)]
        assert len(triangle)==3 and not triangle&physical[0]
        assert all(len(x)==1 for x in thirds) and frozenset.union(*thirds)==triangle
        if n==5:continue
        y=(np.arange(1<<(n-1))[:,None]>>(np.arange(n)-1).clip(min=0))&1
        y[:,0]=0
        edges=np.array(edges)
        cuts=y[:,edges[:,0]]^y[:,edges[:,1]]
        ids=np.array([index[int(w)] for w in cuts@BITS])
        orient=classes[((cuts*y[:,edges[:,0]])@BITS)[:,None]^reps[None,:]]
        largest=max(largest,F(int(tables[ids[:,None],orient].sum(0).max()),SCALE*len(cuts)))
    assert largest==SIGNED_SUPPORT,largest
    return RAW_SUPPORT+F(3,8),SIGNED_SUPPORT+F(3,8)


if __name__=='__main__':
    print('Exceptional k3 monochromatic support constants',verify())
