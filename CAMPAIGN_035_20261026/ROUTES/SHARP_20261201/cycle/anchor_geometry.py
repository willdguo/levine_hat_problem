"""Use maximality of the original rank-three anchor on its actual fifteen exterior sums."""
from fractions import Fraction as F
from pathlib import Path
import json,numpy as np

from orbit_price import dual


def check(j,a,proof=None):
    sc,v,t,A,b,plans=dual(j,a,F(2,5),linear_data=True)
    ex=A[:15]-A[a-1];eb=b[:15]-b[a-1]
    A=np.r_[A,ex];b=np.r_[b,eb];B=np.rint(160*b).astype(np.int64)
    assert np.max(np.abs(B-160*b))<1e-8
    if proof is None:
        from scipy.optimize import linprog
        from scipy.sparse import csr_matrix
        lp=linprog(B,A_ub=-csr_matrix(A.T),b_ub=np.zeros(A.shape[1]),A_eq=np.ones((1,len(b))),b_eq=[1],bounds=(0,None),method='highs',options={'threads':1})
        assert lp.success,lp.message
        if lp.fun>-.00001:return None
        weights=np.rint(lp.x*2**20).astype(np.int64)
        # A tiny rounding violation at a move is paid by its unit-word capacity.
        min_cost=np.min(weights@A)
        if min_cost<0:weights[15:45]-=min_cost
    else:weights=np.array(proof['weights'],dtype=np.int64)
    assert min(weights)>=0 and min(weights@A)>=0 and weights@B<0
    return dict(chart=j,anchor=a,weights=list(map(int,weights)),rhs=int(weights@B))
if __name__=='__main__':
    root=Path(__file__).resolve().parent;result=[]
    for j in (0,1):
        for a in range(1,16):
            r=check(j,a)
            if r:result.append(r)
    (root/'impossible-anchors.json').write_text(json.dumps(result,separators=(',',':'))+'\n')
    print('infeasible',len(result),[(j,[h['anchor'] for h in result if h['chart']==j]) for j in (0,1)])
