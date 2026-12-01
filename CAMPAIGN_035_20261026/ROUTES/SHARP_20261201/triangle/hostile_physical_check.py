"""Independent finite truth-table tests of the subgroup reward, loss and response inequalities."""
from fractions import Fraction as F
from itertools import product
from hashlib import sha256
from pathlib import Path
import json
import numpy as np
def run():
    X=np.array(list(product((-1,1),repeat=6)),dtype=np.int64)
    origY=np.array(list(product((-1,1),repeat=8)),dtype=np.int64)
    # The two selected physical hats numbered 0 and 3 are identified. All others
    # are independent, including the three outside correct-class residual labels.
    A=origY[:,0]==origY[:,3];Y=origY[A]
    assert len(Y)==128 and len({tuple(y[[0,1,2,4,5,6,7]]) for y in Y})==128
    ChX=np.column_stack((X,np.zeros(len(X),dtype=int)))
    C=np.array([next((a for a in range(3) if x[a]>x[(a+1)%3]),-1) for x in X]);mixed=C>=0
    rc=np.array([next((a for a in range(3) if y[a]>y[(a-1)%3]),-1) for y in Y]);om=rc>=0
    lookup=np.array([0,1,2,0,0,1,2,-1])
    n=len(X);m=len(Y);rng=np.random.default_rng(593712)
    minloss=None;maxg=None
    def expectancy(g,f):return F(int(np.sum(Y[:,g]*ChX.T[f])),n*m)
    for seed in range(750):
        g=np.arange(n)%8;g[~mixed]=rng.integers(0,8,np.sum(~mixed));g[mixed]=C[mixed]
        # Up to every correct 0-assignment may instead use its selected duplicate.
        alt=(C==0)&rng.integers(0,2,n).astype(bool);g[alt]=3
        bad=rng.choice(np.flatnonzero(mixed),size=seed%9,replace=False)
        for v in bad:
            k=int(C[v])
            if rng.integers(2):g[v]=4+k
            else:g[v]=rng.choice(np.flatnonzero(lookup!=k))
        L=[np.sum((C==a)&(g==4+a)) for a in range(3)];r=F(int(sum(L)),n);eta=F(int(np.sum(mixed&(lookup[g]!=C))),n)
        assert r+eta<=F(1,8)
        g0=g.copy();g0[mixed]=C[mixed]
        scores=Y[:,g]@ChX;f=np.argmax(scores,axis=1);f0=f.copy();f0[om]=rc[om]
        x=expectancy(g,f);b=expectancy(g0,f0);old=expectancy(g,f0);loss=b-old
        assert loss>=(r+eta)/4
        both=F(int(np.sum((Y[:,g0]*ChX.T[f0])[np.ix_(~om,~mixed)])),n*m)
        assert b==F(3,8)+both
        assert x==F(int(np.sum(np.ptp(scores,axis=1))),2*n*m)
        Z=[sum(F(int(L[a]),n)*int(bit[a]) for a in range(3)) for bit in product((0,1),repeat=3)]
        def hinge(t):return sum(max(F(0),z-t) for z in Z)/8
        assert x-old <= hinge(F(1,16))/2+2*hinge(F(1,16)-eta)
        assert x<=b-(r+eta)/4+hinge(F(1,16))/2+2*hinge(F(1,16)-eta)
        minloss=loss-(r+eta)/4 if minloss is None else min(minloss,loss-(r+eta)/4)
        maxg=x-old if maxg is None else max(maxg,x-old)
    return dict(finite_cases=750,input_hats=6,output_hats=8,conditional_words=128,unilateral_min_slack=str(minloss),largest_response_gain=str(maxg))
if __name__=='__main__':
    out=run();p=Path(__file__).with_name('hostile-physical-receipt.json');p.write_text(json.dumps(out,indent=2)+'\n');print(out)
