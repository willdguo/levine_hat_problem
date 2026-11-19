"""Affine maximal-line rectangles at signed target 1261/2000."""
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

import r27_dense_sparse_transfer as transfer

TARGET=F(1261,2000)
STORE=Path(__file__).with_name('r27_dense_sparse_halfstep.json.gz')


@lru_cache(None)
def records():
    with gzip.open(STORE,'rt') as f:
        data=json.load(f)
    assert data
    return {tuple(map(int,k.split('/'))):v for k,v in data.items()}


@lru_cache(None)
def region(rect):
    assert transfer.box_check(transfer._profiles(),rect,records()[rect],high_only=True,target=TARGET),rect
    m,n,w,v=rect
    return F(m,transfer.D),F(n,transfer.D),F(2*w,transfer.W),F(2*v,transfer.W)


def verify():
    return tuple(region(r) for r in records())


@lru_cache(2048)
def coverage(l,r):
    assert isinstance(l,int) and isinstance(r,int) and l<r
    m,n=F(l,10000),F(r,10000)
    selected=[region(x) for x in records() if x[0]<n*transfer.D and m*transfer.D<x[1]]
    return transfer.density_intersections(selected,m,n)


def grid_covered(l,r,p,q):
    assert 0<=p<=q<=1
    return any(a<=p<=q<=b for a,b in coverage(l,r))


def max_p(l,r):
    return max([F(1,2),*[b for a,b in coverage(l,r) if a==F(1,2)]])


if __name__=='__main__':
    print('Verified maximal-line transfer',TARGET,'on',len(verify()),'closed rectangles.')
