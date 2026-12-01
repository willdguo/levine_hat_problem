"""One fixed cyclic quarter with two independent varying classes."""
from fractions import Fraction as F
from itertools import combinations,product
import numpy as np
# Twice the class moments. t >= 0 by global output-sign symmetry per class.
vertices={(0,0,0,0)}
for k in range(1,5):
    for subset in combinations(range(4),k):
        for vsign in (-1,1):
            w=[0]*4
            for j in subset:w[j]=(2 if k==1 else 1)*(vsign if j==1 else 1)
            vertices.add(tuple(w))
V=sorted(vertices)
def score(vs):
    s=0
    for z in product((-1,1),repeat=3):
        h=[vs[i][0]*z[i]-vs[(i-1)%3][0]*z[(i-1)%3]+vs[(i+1)%3][1]*z[(i+1)%3] for i in range(3)]
        p=sum(v[2 if zz>0 else 3] for v,zz in zip(vs,z))
        n=sum(v[3 if zz>0 else 2] for v,zz in zip(vs,z))
        s+=max(max(h)-min(h), max(h)+n+2,p-min(h)+2,p+n+2)
    return s # /128
if __name__=='__main__':
    a=(2,0,0,0)
    mat=np.array([[score([a,i,j]) for j in V] for i in V])
    r=F(7,10)
    candidates=[]
    for i,v in enumerate(V):
        size=F(max(map(abs,v)),2)
        if size<=r:candidates.append([(i,F(1))])
        for j,w in enumerate(V):
            high=F(max(map(abs,w)),2)
            if size<r<high:
                p=(r-size)/(high-size);candidates.append([(i,1-p),(j,p)])
    val,c,d=max((sum(F(int(mat[i,j]),128)*p*q for i,p in u for j,q in v),u,v) for u in candidates for v in candidates)
    print(len(V),str(val),[(V[i],str(p)) for i,p in c],[(V[i],str(p)) for i,p in d])
