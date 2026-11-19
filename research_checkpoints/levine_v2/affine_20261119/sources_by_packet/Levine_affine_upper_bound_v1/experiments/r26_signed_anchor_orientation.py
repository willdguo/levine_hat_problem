"""Replay marked root orientations for a signed anchor and signed pointwise caps."""
from fractions import Fraction as F
import argparse
import json
from math import lcm

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import SIMPLEX,lift,span
from r24_signed_rank4 import root_patterns
from r25_signed_dense import CASES,constraints,orientation_classes
from r25_signed_dense_kernel import physical_restrictions
from r26_dense_outer_clip import SIGNED
from r26_dense_signed_marks import CENTERED
from r26_signed_anchor_four import parity_low_normals


def supports(words,reps,m,n,duals,basis,anchor,kernel,alpha=F(8),anchor_price=F(0)):
    """Normal residuals multiply parity signs; signed residuals price negative overlaps."""
    points=np.arange(15)
    masks=(np.asarray(words)[:,None]>>points)&1
    walsh=1-2*((np.asarray(SIMPLEX)[:,None]>>points)&1)
    roots=root_patterns().astype(np.int64);absolute=np.abs(roots)
    ori=1-2*((reps[:,None]>>points)&1)
    matches=[np.all(1-2*absolute==x,axis=1) for x in walsh]
    parity=(1-2*masks[:,None,:])*walsh[None,:,:]
    norm,rhs=constraints(m,n,anchor,kernel)
    pairs=[(v,v^anchor) for v in range(1,16) if v<(v^anchor)]
    pl=parity_low_normals(basis,anchor,pairs)
    base=[F(4) if (v&kernel).bit_count()%2==0 else F(3) for v in range(1,16)]
    base[anchor-1]=F(0);tabs=[]
    for sparse in duals:
        z=[F(sparse.get(str(i),0)) for i in range(24)]
        assert min(z)>=0
        # These marked multipliers use only the unsigned physical bounds on
        # unmatched kernel lines, never the numerical exterior classification.
        assert all(not z[j] or ((pairs[j-17][0]&kernel).bit_count()%2==0) for j in range(17,24))
        signed=norm.copy()
        for j in pl:
            if (pairs[j-17][0]&kernel).bit_count()%2==0:signed[j]=0
        price=np.asarray(base,dtype=object)-np.asarray(z,dtype=object)@norm
        price[anchor-1]+=48*anchor_price
        correction=8*np.asarray(base,dtype=object)-alpha*(np.asarray(z,dtype=object)@signed)
        correction[anchor-1]=0
        den=lcm(*(F(v).denominator for v in [*price,*correction]))
        cost=np.asarray([int(den*v) for v in correction],dtype=np.int64)
        weight=np.asarray([int(den*v) for v in price],dtype=np.int64)
        assert sum(map(abs,map(int,[*cost,*weight])))<2**50
        table=np.empty((len(words),len(reps)),dtype=np.int64)
        for i,cut in enumerate(masks):
            w=cut*cost
            diff=absolute@w-(ori*w)@roots.T
            assert np.all(diff%2==0)
            penal=diff//2
            table[i]=np.column_stack([(parity[i,j]@weight)-penal[:,ids].min(1)
                                      for j,ids in enumerate(matches)]).max(1)
        tabs.append((table,den,sum(t*v for t,v in zip(z,rhs))))
    return tabs


def verify(m=F(77,100),n=F(22,25),caps=None,alpha=F(8),anchor_price=F(0)):
    if caps is None:caps={'1,2,92/2/8':F(249,400),'3,5,88/2/8':F(249,400),'1,2,92/1/4':F(119,192)}
    records=json.loads(SIGNED.read_text());records.update(json.loads(CENTERED.read_text()))
    reps,ors=orientation_classes();group=linear_group()
    for mark,cap in caps.items():
        key,aa,hh=mark.split('/');basis=tuple(map(int,key.split(',')));a,h=int(aa),int(hh)
        count,duals=records[mark];words=sorted(lift(s)^w for s in span(basis) for w in SIMPLEX)
        tables=supports(words,reps,m,n,duals,basis,a,h,alpha,anchor_price)
        observed=0
        for ids,gauge in physical_restrictions(basis,words,reps,ors,group,anchor=a,kernel=h,
                                              expected=(CASES[basis][0],count)):
            passed=np.zeros(len(reps),dtype=bool)
            for tab,den,offset in tables:
                assert int(np.abs(tab).max())*len(ids)<2**60
                right=(48*cap-offset)*den*len(ids)
                passed|=tab[ids[:,None],gauge].sum(0)<=right.numerator//right.denominator
            assert np.all(passed),(mark,observed)
            observed+=1
        assert observed==count
        print('Verified signed downward mark',mark,'over',count,'graphs:',cap,flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--half',action='store_true')
    parser.add_argument('--physical',action='store_true',help='Replay the wide cap with unsigned numerical marks.')
    args=parser.parse_args()
    if args.physical:
        verify(F(707,1000),F(95,100),{k:F(23,32) for k in ('1,2,92/2/8','3,5,88/2/8')},
               alpha=F(0),anchor_price=F(1,8))
    elif args.half:
        caps={'1,2,92/2/8':F(5,8),'3,5,88/2/8':F(5,8),'1,2,92/1/4':F(119,192),
              '1,2,92/1/8':F(5,8),'1,2,92/2/9':F(119,192),'1,2,92/2/5':F(121,192),
              '3,5,88/2/9':F(121,192)}
        verify(caps=caps,alpha=F(4))
    else:
        verify(F(707,1000),F(95,100),{k:F(23,32) for k in ('1,2,92/2/8','3,5,88/2/8')},
               anchor_price=F(1,8))
        verify(caps={'1,2,92/1/4':F(119,192)})
