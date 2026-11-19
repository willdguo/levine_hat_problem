"""Price the shared monochrome event on the two structural type-3855 four-high flags."""

import json
from fractions import Fraction as F
from functools import lru_cache
from math import lcm

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import SIMPLEX, lift, span
from r24_signed_rank4 import root_patterns
from r25_signed_dense import BITS, graph_representatives, orientation_classes
from r25_signed_dense_kernel import ORDINARY, REGIMES
from r26_dense_conditional import constraints, parity_rows
from r26_dense_declare_low import weights
from r26_dense_four_central import CRITICAL_TILTS
from r26_dense_kernel_triangle import triangle
from r26_dense_outer_clip import tilted_line
from r26_signed_anchor_four import DATA


CASES = {(1, 2, 1640): (3256, 992, 32), (1, 10, 1636): (3132, 560, 64)}
PRICE = F(5, 8)


@lru_cache(1)
def verify():
    source, extra = json.loads(ORDINARY.read_text()), json.loads(DATA.read_text())
    pairs = [(v,v+1) for v in range(2,16,2)]
    selected = (3,4,5,6)
    normals, rhs = constraints(1,pairs,selected)
    hk, ck = weights(1,8,pairs,selected,F(0))
    reps, classes = orientation_classes()
    sign = 1-2*((reps[:,None]>>np.arange(15))&1)
    roots = root_patterns().astype(np.int64)
    walsh = 1-2*((np.asarray(SIMPLEX)[:,None]>>np.arange(15))&1)
    groups = [np.all(1-2*np.abs(roots)==w,axis=1) for w in walsh]
    zero = SIMPLEX.index(0)
    assert groups[zero].sum() == 1 and not roots[groups[zero]].any()

    for basis,(nraw,norbits,cost) in CASES.items():
        label = ','.join(map(str,basis))
        records = [source[f'{i}/{label}'] for i in range(len(REGIMES)) if f'{i}/{label}' in source]
        records.extend(extra.get(label,[]))
        words = sorted(lift(s)^w for s in span(basis) for w in SIMPLEX)
        index = {w:i for i,w in enumerate(words)}
        cutbits = (np.asarray(words)[:,None]>>np.arange(15))&1
        parity = parity_rows(basis)
        _, tri = triangle(basis,1,8)
        for t,b,s in CRITICAL_TILTS:
            for st,rec in records:
                z = [F(rec.get(str(i),0)) for i in range(24)]
                if F(st)==t and tilted_line(parity,normals,rhs,1,hk,ck,0,F(0),z,t)==(b,s):
                    break
            else:
                raise AssertionError((basis,t))
            penalty = np.asarray([24*F(h)+(24-48*t)*F(c) for h,c in zip(hk,ck)],dtype=object)
            assert not penalty[0] and min(penalty)>=0
            objective = penalty.copy()
            objective[0] = 12*t
            coef = objective-np.asarray(z,dtype=object)@normals
            den = lcm(PRICE.denominator,*(x.denominator for x in (*coef,*penalty)))
            v = np.asarray([int(den*x) for x in coef],dtype=np.int64)
            w = np.asarray([int(den*x) for x in penalty],dtype=np.int64)
            charge = 24*den*PRICE
            assert charge.denominator==1
            assert sum(abs(int(x)) for x in v)+8*sum(map(int,w))+int(charge)<2**48
            previous = F(int((parity@v).max(1).sum()),48*den*len(parity))
            unpriced, priced = [], []
            for mask in cutbits:
                both = np.abs(roots)@(mask*w)
                signed = (sign*(mask*w))@roots.T
                twice = both[None,:]-signed
                assert twice.min()>=0 and not (twice%2).any()
                neg = np.stack([twice[:,g].min(1)//2 for g in groups],axis=1)
                value = ((1-2*mask)*walsh)@v-8*neg
                unpriced.append(value.max(1))
                value[:,zero] -= int(charge)
                priced.append(value.max(1))
            unpriced, priced = np.asarray(unpriced), np.asarray(priced)
            observed = 0
            for edges in graph_representatives(basis,words,index,linear_group(),
                                               anchor=1,kernel=8,expected=(nraw,norbits)):
                anchor = set(edges[0])
                vertices = set().union(*(edges[v-1] for v in tri))
                assert len(vertices)==3
                if vertices&anchor:
                    continue
                observed += 1
                n = max(max(edge) for edge in edges)+1
                assert n<=12
                y = (np.arange(1<<(n-1))[:,None]>>(np.arange(n)-1).clip(min=0))&1
                y[:,0] = 0
                e = np.asarray(edges)
                cuts = y[:,e[:,0]]^y[:,e[:,1]]
                ids = np.asarray([index[int(x)] for x in cuts@BITS])
                orient = classes[((cuts*y[:,e[:,0]])@BITS)[:,None]^reps[None,:]]
                hats = sorted(vertices|anchor)
                same = (y[:,hats]==y[:,[hats[0]]]).all(1)
                assert same.sum()*16==len(y)
                value = unpriced[ids[~same,None],orient[~same]].sum(0)
                value += priced[ids[same,None],orient[same]].sum(0)
                assert F(int(value.max()),48*den*len(y))<=previous-PRICE/(2*cost)
            assert observed
    return {k:v[-1] for k,v in CASES.items()}


if __name__=='__main__':
    print('Verified monochrome four-high discounts',verify())
