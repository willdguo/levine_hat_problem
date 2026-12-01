"""Upper bound for an orbit meeting G, charging both mixed words of a shared wrong label."""
from fractions import Fraction as F
from itertools import combinations,product
import numpy as np
from orbit import X,chart

def certificate(choices,E,K,merge):
    # Uniform integrals are evaluated after scaling each of the thirty-two scores.
    from math import lcm
    den=lcm(32,E.denominator,K.denominator)
    m=32
    cells,V=chart(choices);nvars=len(X)
    Z=np.array(X); mixed=np.ptp(Z,axis=1)>0
    S=Z@np.array(V).T*(den//32)
    def transfer(w,j,h):
        v=h*(Z[:,j] if j<5 else np.ones(32,dtype=int))-Z[:,cells[w]]
        return v[:,None]*np.array(w)[None,:], np.abs(v[~mixed]).sum()
    allmoves=[transfer(w,j,h) for w,j,h in product(cells,range(6),(-1,1))]
    err=[*allmoves,(np.zeros((32,5),dtype=int),0)]
    dup=[(np.zeros((32,5),dtype=int),0)]
    dup += [transfer(w,cells[w],-1) for w in cells]
    if merge:
        for a,b in (merge,merge[::-1]):
            A=[w for w,i in cells.items() if i==a];B=[w for w,i in cells.items() if i==b]
            dup += [transfer(z,a,1) for z in B]
            for w,z in product(A,B):
                mw,cw=transfer(w,a,-1);mz,cz=transfer(z,a,-1)
                dup.append((mw+mz,cw+cz))
    v1=np.stack([v for v,_ in err]);v2=np.stack([v for v,_ in dup])
    c1=np.array([c for _,c in err]);c2=np.array([c for _,c in dup])
    best=(0,None)
    # Convex integral of the maximum range. In the loss triangle the
    # nondominated vertices are (E,0) and (E-K,K); zero transfers are available.
    for ee,kk in ((E,F(0)),(E-K,K)):
        a=int(ee*den);b=int(kk*den)
        for i in range(len(err)):
            vals=(S+a*v1[i])[None,mixed,:]+b*v2[:,mixed,:]
            scores=np.ptp(vals,axis=2).sum(axis=1)+2*(a*c1[i]+b*c2)+4*(den//32)
            j=int(np.argmax(scores));val=int(scores[j])
            if val>best[0]:best=(val,(i,j,ee,kk))
    return F(best[0],64*den),best[1]
if __name__=='__main__':
    for c in ((2,4),(4,4)):
        for merge in ((0,1),(0,2)):
            print(c,merge,certificate(c,F(1,40),F(1,75),merge),flush=True)
