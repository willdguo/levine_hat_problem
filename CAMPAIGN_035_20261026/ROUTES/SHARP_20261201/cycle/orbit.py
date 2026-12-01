"""Exact response upper bound for a common five-bin orbit hitting a cycle chart."""
from fractions import Fraction as F
from itertools import product
X=tuple(product((-1,1),repeat=5))

def chart(choices):
    table={w[k:]+w[:k]:(j-k)%5 for w,j in zip(((-1,-1,1,-1,1),(-1,1,-1,1,1)),choices) for k in range(5)}
    cells={}
    for w in X:
        f=[j for j in range(5) if w[j]>w[(j+1)%5]]
        if f:cells[w]=f[0] if len(f)==1 else table[w]
    V=[[sum(w[i] for w,j in cells.items() if j==k) for k in range(5)] for i in range(5)]
    return cells,V

def price(choices,d):
    cells,V=chart(choices)
    h=d.denominator*32
    vals={y:[d.denominator*sum(a*b for a,b in zip(v,y)) for v in V] for y in X}
    best=None
    for w,k in cells.items():
        for j,sign in product(range(6),(-1,1)):
            total=0
            for y,baseline in vals.items():
                new=sign*(y[j] if j<5 else 1);add=d.numerator*32*(new-y[k])
                v=[b+add*t for b,t in zip(baseline,w)]
                if min(y)!=max(y):total+=max(v)-min(v)
                else:total+=2*abs(add)+2*(h//32)
            res=F(total,2*h*len(X))
            if best is None or res>best[0]:best=(res,w,k,j,sign)
    return best

if __name__=='__main__':
    for c in ((2,4),(4,4)):
        for d in (F(0),F(1,40),F(23,600),F(1,32),F(1,16)):
            print(c,d,price(c,d))
