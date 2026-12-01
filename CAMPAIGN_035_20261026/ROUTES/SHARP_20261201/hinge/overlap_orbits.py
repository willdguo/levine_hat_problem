"""Reduce the 209 partial injections by simultaneous basis changes and independent outer-slot translations."""
from itertools import permutations,product
from collections import Counter
from physical_book_check import EX, layouts, price, matches
from fractions import Fraction as F
import argparse,json

def canonical(layout):
    pairs=[(EX.index(idx),j) for j,idx in enumerate(layout) if idx in EX]
    keys=[]
    for parts in permutations(range(1,4)):
        A=(0,*parts)
        for b,c in product(range(4),repeat=2):
            moved=tuple(sorted((A[i]^b,A[j]^c) for i,j in pairs))
            keys.append(moved)
    return min(keys)

def verify(cutoff,only=None,min_price=F(1,2)):
    groups={}
    for layout in layouts():
        groups.setdefault(canonical(layout),[]).append(layout)
    assert sum(map(len,groups.values()))==209
    for n,(key,members) in enumerate(sorted(groups.items())):
        if only is not None and n!=only:continue
        data=dict(group=n,multiplicity=len(members),layout=members[0],normal=1)
        data.update(price(members[0],1,cutoff,pair_suffix=True,min_price=min_price))
        print(json.dumps(data),flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--cutoff',type=F,default=F(16,5))
    ap.add_argument('--one',type=int)
    ap.add_argument('--min-price',type=F,default=F(1,2))
    args=ap.parse_args()
    verify(args.cutoff,args.one,args.min_price)
