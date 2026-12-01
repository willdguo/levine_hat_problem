"""Price the 256 flips by the old output restriction of a seven-hat seed."""
from fractions import Fraction as F
from itertools import permutations, product
from pathlib import Path
import json
import numpy as np

HERE = Path(__file__).resolve().parent
ROW = "0 400 64 26214 22713 8385 266 20 5376 2560"
NORMALS = (1,0,0,0,2,0,1,1,0,0,0,2,0,1,0)
L = F(16,5)
C = F(205,64)


def dot(r,v):
    return (r & v).bit_count() % 2


def model():
    orientation, _, half, *stars = map(int, ROW.split())
    assert orientation == 0 and len(stars) == 7 and half == 64
    edges = [tuple(i for i,s in enumerate(stars) if (s >> j) & 1) for j in range(15)]
    assert all(len(e) == 2 for e in edges)
    x = np.array(list(product((-1,1),repeat=7)),dtype=np.int64)
    chars = np.array([[1-2*dot(r,v) for r in range(16)] for v in range(1,16)])
    weights = np.array([sum(k*dot(a,v) for a,k in enumerate(NORMALS,1)) for v in range(1,16)])
    cuts = np.array([(x[:,i]-x[:,j])//2 for i,j in edges]).T
    scores = (cuts * weights) @ chars
    assert F(int(scores.max(1).sum()),len(x)*sum(NORMALS)) == C
    return x,scores.max(1)[:,None]-scores


def terminal_pairs(x):
    """Four times conditional probabilities of positive and negative contrast."""
    heads = x.shape[1]
    pairs = list(permutations(range(heads),2))
    pairs.extend((i,heads) for i in range(heads))
    pairs.extend((heads,i) for i in range(heads))
    pairs.append((heads,heads+1))
    plus = np.zeros((len(x),len(pairs)),dtype=np.int64)
    minus = plus.copy()
    for new in product((-1,1),repeat=2):
        xx = np.column_stack((x,np.tile(new,(len(x),1))))
        for k,(i,j) in enumerate(pairs):
            plus[:,k] += xx[:,i] > xx[:,j]
            minus[:,k] += xx[:,i] < xx[:,j]
    assert all((plus+minus).sum(0) == 2*len(x))
    return plus,minus


def basis(a):
    ker = [v for v in range(1,16) if not dot(a,v)]
    us = next((i,j,k) for i,j,k in permutations(ker,3) if i^j!=k)
    e = next(v for v in range(1,16) if dot(a,v))
    return us,e


def price(a,loss,plus,minus):
    us,e = basis(a)
    rr = np.arange(16)
    restrict = np.array([sum(dot(r,v)<<j for j,v in enumerate(us)) for r in range(16)])
    sign = np.array([dot(r,e) for r in range(16)])
    masks = np.arange(256)
    choice = ((masks[:,None] >> restrict) & 1) ^ sign
    assert (choice.sum(1)==8).all()
    dplus = np.stack([loss[:,rr[row==0]].min(1) for row in choice])
    dminus = np.stack([loss[:,rr[row==1]].min(1) for row in choice])
    assert ((dplus==0)|(dminus==0)).all()
    # For lambda=2/j the loss when the contrast is active is
    # (2/j) min(j, d_desired).  All remaining breakpoints occur at lambda=0.
    den=4*len(loss)
    budget=(C-L)*sum(NORMALS)
    assert budget==F(1,40)
    ns=np.zeros((256,plus.shape[1]),dtype=np.int64)
    ds=np.ones_like(ns)
    for j in sorted(set(np.r_[dplus.ravel(),dminus.ravel()])-{0}):
        savings=np.minimum(j,dplus)@plus+np.minimum(j,dminus)@minus
        num=2*(savings*budget.denominator-budget.numerator*den)
        denom=int(j)*den*budget.denominator
        better=num*ds>ns*denom
        ns[better]=num[better]
        ds[better]=denom
    uppers=[]
    for row,denoms in zip(ns,ds):
        uppers.append(F(1,2)-min(F(int(v),int(d)) for v,d in zip(row,denoms)))
    return uppers


def main():
    x,loss=model()
    plus,minus=terminal_pairs(x)
    rows=[]
    for a in range(1,16):
        upper=price(a,loss,plus,minus)
        u=sum(upper)/256
        rows.append(dict(normal=a,mean_upper=str(u),maximum=str(max(upper)),masks=[str(t) for t in upper]))
        print(a, float(u),u,flush=True)
    (HERE/'orbit-prices.json').write_text(json.dumps(rows,separators=(',',':'))+'\n')


if __name__=='__main__':
    main()
