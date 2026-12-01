"""Competing rank-three anchors constructed from the 16 full frequency classes."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from itertools import product
import gzip,json
import numpy as np
import classify
ver=classify.verify_boundary;BASE=Path(__file__).resolve().parent
H=np.array(ver.CHARS,dtype=np.int64);indices=np.arange(65536);Y=(1-2*((indices[:,None]>>np.arange(16))&1)).astype(np.int64)
@lru_cache(64)
def input_words(n):return np.array(list(product((-1,1),repeat=n)),dtype=np.int64)
def describe(h):
    edges,n=ver.physical(h['record']);X=input_words(n);units=np.zeros((len(X),16),dtype=np.int64)
    for i,row in enumerate(h['decoder']):
        for r,z in row:units[i,r]=z
    return edges,X,units
def best_anchors(coeff,extra_starts=1):
    """Search genuine triples using simultaneous redecoding and single-generator responses."""
    vals=Y@coeff;hi=vals.argmax(1);lo=vals.argmin(1);v=np.ptp(vals,axis=1)
    # Since R(y)=R(-y), take the first bit of every generator to be zero.
    codes=np.arange(0,65536,2);rng=np.random.default_rng(708)
    peak=np.argpartition(v[codes],-64)[-64:]*2
    seeds=[(int(peak[i]),int(peak[-i-1])) for i in (0,1,4,11,22)]
    seeds+=list(zip(rng.integers(32768,size=extra_starts)*2,rng.integers(32768,size=extra_starts)*2))
    characters=[sum((1<<r) for r in range(16) if ((r&i).bit_count()&1)) for i in range(1,16)]
    seeds+=list((a,b) for i,a in enumerate(characters) for b in characters[i+1:])
    poles=np.array([[(-1)**((l&r).bit_count()%2) for l in range(1,8)] for r in range(8)])
    found={}
    for p,q in seeds:
        old=-1
        for it in range(8):
            sl=v[codes]+v[codes^p]+v[codes^q]+v[codes^p^q];r=int(codes[np.argmax(sl)])
            masklist=[p,q,p^q,r,r^p,r^q,r^p^q];total=v[masklist].sum().item()
            pairs=[[int(hi[i]),int(lo[i])] for i in masklist]
            identifier=tuple(sorted(masklist))
            if identifier not in found:found[identifier]=(total,dict(basis=[int(p),int(q),r],pairs=pairs))
            if it>=2 and total<=old+1e-11:break
            old=total
            # Against fixed physical arrows, pick each of the 16 image syndromes separately.
            d=np.array([coeff[:,i]-coeff[:,j] for i,j in pairs])
            synd=(poles@d).argmax(0)
            tri=[sum((1<<n) for n,number in enumerate(synd) if number&h) for h in (1,2,4)]
            tri=[y if y%2==0 else 65535^y for y in tri]
            P,Q,R=tri;ml=[P,Q,P^Q,R,P^R,Q^R,P^Q^R]
            t2=v[ml].sum().item()
            if t2>total+1e-11:
                pp=[[int(hi[i]),int(lo[i])] for i in ml];found[tuple(sorted(ml))]=(t2,dict(basis=list(map(int,tri)),pairs=pp))
                p,q=Q,R
            else:p,q=q,r
    return sorted(found.values(),key=lambda z:-z[0])
def best_anchor(coeff,extra_starts=1):
    return best_anchors(coeff,extra_starts)[0]
def main():
    for f in sorted((BASE/'classes/rank-six-251/minimax').glob('*.gz')):
        h=json.loads(gzip.decompress(f.read_bytes()))
        if F(h['value'])<=F(16,5):continue
        edges,x,units=describe(h);c=units.T@x;b,arb=best_anchor(c)
        num=h['denominator']*len(x)*2;s=c.T@H;total=sum(s[i,v]-s[j,v] for v,(i,j) in enumerate(edges))
        print(h['value'],F(b,num),F(int(total-b),num),arb,flush=True)
if __name__=='__main__':main()
