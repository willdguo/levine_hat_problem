"""Exact one-endpoint palette widths for the eight-translate C5 auxiliary problem."""
from collections import Counter
from fractions import Fraction as F

N=8
CHAR=[[1-2*((i&t).bit_count()%2) for t in range(N)] for i in range(1,6)]

def masks(blocks):
    states=[0]
    for b in blocks:states.extend([s|b for s in states])
    return states

def phi(a):
    bins=[abs(sum(a[t]*w[t] for t in range(N))) for w in CHAR]
    return max(bins[i]+bins[(i+1)%5] for i in range(5))

def parts(i=0,b=()):
    if i==8:yield b;return
    x=1<<i
    for j in range(len(b)):yield from parts(i+1,b[:j]+(b[j]+x,)+b[j+1:])
    yield from parts(i+1,b+(x,))

SIZE=[phi([2*((s>>t)&1)-1 for t in range(8)]) for s in range(256)]

def width(b):
    values=masks(b)
    return F(sum(SIZE[s] for s in values),len(values))

if __name__=='__main__':
    hist=Counter((len(b),width(b)) for b in parts());print('partitions',sum(hist.values()))
    high=max(w for k,w in hist)
    print('max',high); print('max by k',[str(max(w for k,w in hist if k==i)) for i in range(1,9)])
    print('strict bad',sum(v for (k,w),v in hist.items() if w>F(32,5)))
    print('possible second',sum(v for (k,w),v in hist.items() if w>F(64,5)-high))
    print('hist above 6',[(k,str(w),n) for (k,w),n in sorted(hist.items()) if w>6])
