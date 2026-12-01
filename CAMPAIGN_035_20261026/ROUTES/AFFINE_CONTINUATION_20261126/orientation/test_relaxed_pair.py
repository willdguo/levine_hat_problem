from fractions import Fraction
from itertools import permutations,product
from pathlib import Path
import json
import numpy as np

def basis(n):
    states=np.array(list(product(range(4),repeat=n)))
    obs=np.stack([states[:,i]==k for i in range(n) for k in (1,2,3)],axis=1).astype(int)
    acts=[]
    for i in range(n):
        for a,b in permutations(range(3),2):
            row=np.zeros(3*n,dtype=int)
            row[3*i+a],row[3*i+b]=1,-1
            acts.append(row)
    return obs,np.stack(acts)

def solve(m,n,seed,starts):
    X,U=basis(m);Y,V=basis(n)
    rng=np.random.default_rng(seed)
    best=-10**9
    for t in range(starts):
        f=rng.integers(len(U),size=len(Y))
        g=rng.integers(len(V),size=len(X))
        for step in range(100):
            left=Y @ (V[g].T @ X) @ U.T
            f=np.where(left[np.arange(len(Y)),f]==left.max(axis=1),f,left.argmax(axis=1))
            right=X @ (U[f].T @ Y) @ V.T
            next_g=np.where(right[np.arange(len(X)),g]==right.max(axis=1),g,right.argmax(axis=1))
            if np.array_equal(next_g,g):break
            g=next_g
        score=int(np.trace((U[f].T@Y) @ (V[g].T@X)))
        if score>best: best=score; pair=(f.tolist(),g.tolist())
    outcome=Fraction(best,len(X)*len(Y))
    return dict(m=m,n=n,starts=starts,correlation=str(outcome),orders=pair)

res=[solve(m,n,2026112601,160) for m,n in [(1,1),(1,2),(2,2),(2,3),(3,3)]]
(Path(__file__).parent/'relaxed_pairs.json').write_text(json.dumps(res,indent=2)+'\n')
for r in res:
    print(r['m'],r['n'],r['correlation'])
