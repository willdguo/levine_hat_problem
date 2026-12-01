"""Pointwise global-anchor certificate search for the seven-head exceptional chart."""
from pathlib import Path
import sys,json,gzip,math,itertools,warnings,os
sys.dont_write_bytecode=True
os.environ['OPENBLAS_NUM_THREADS']='1'
from fractions import Fraction as F
from functools import reduce
from scipy import sparse
from scipy.optimize import linprog,OptimizeWarning
import numpy as np
D=Path(__file__).resolve().parent;R=D.parents[1]
sys.path.insert(0,str(R/'catalogue_16_5'))
import mixed_anchor_price as engine
warnings.filterwarnings('ignore',category=OptimizeWarning)
K='3-48-776-6613-12296-19584-26214-273';BASE=R/'low_anchor'
seed=json.loads(gzip.decompress((BASE/'seeds'/(K+'.json.gz')).read_bytes()))
inputs=[json.loads(f.read_bytes()) for f in sorted(BASE.glob(K+'.*partial.json'))]
x,e,total,old=engine.tables(seed)
edges,n=__import__('alternate_anchors').ver.physical(seed['record']);T=F(16,5)
anchors=[];pairs=[(v,i,k) for v,(i,j) in enumerate(edges) for k in range(n) if k!=i]+[(v,k,j) for v,(i,j) in enumerate(edges) for k in range(n) if k!=j]
for h in inputs:
    for a in h['anchors']:
        if a not in anchors:anchors.append(a)
def optimize(normal,steps=4):
    for step in range(steps):
        data=np.concatenate([e,*[engine.mixed_column(x,total,a)[:,:,None] for a in anchors],*[engine.edge_column(x,k)[:,:,None] for k in pairs]],axis=2)
        m=15+len(anchors);ncols=m+len(pairs);count=len(x)
        mat=sparse.hstack((sparse.csr_matrix(data.reshape(-1,ncols)),-sparse.kron(sparse.eye(count),np.ones((16,1)))),format='csr')
        credits=[F(0)]*15+[engine.credit(a) for a in anchors]
        eq=np.r_[np.ones(m),np.zeros(len(pairs)+count)][None,:]
        bd=[(0,None)]*ncols+[(None,None)]*count;bd[normal-1]=(None,None)
        sol=linprog(np.r_[-np.array(credits,dtype=float),np.zeros(len(pairs)),np.ones(count)/count],A_ub=mat,b_ub=np.zeros(count*16),A_eq=eq,b_eq=[1.],bounds=bd,method='highs-ds',options={'threads':1})
        assert sol.success,sol.message
        def check(w):
            den=sum(w[:m]);assert den>0 and sum(map(abs,w))<10**11 and all(v>=0 for i,v in enumerate(w) if i!=normal-1)
            val=F(int((data@np.asarray(w,dtype=np.int64)).max(axis=1).sum()),count*den)-sum(v*z for v,z in zip(credits,w))/den
            return val
        best=None
        for limit in (10_000,1_000_000,2**28):
            r=[F(float(i)).limit_denominator(limit) for i in sol.x[:ncols]]
            den=math.lcm(*(i.denominator for i in r));w=[round(float(i)*2**28) for i in sol.x[:ncols]] if den>=10**10 else [int(i*den) for i in r]
            v=check(w)
            if best is None or v<best[0]:best=(v,w)
        v,w=best
        print(normal,step,'exact',v,'floating',sol.fun,flush=True)
        if v<=T:
            cert=dict(normal=normal,normal_weights=w[:15],anchors=[dict(a,weight=t) for a,t in zip(anchors,w[15:m]) if t],extremizers=[[*p,t] for p,t in zip(pairs,w[m:]) if t],upper=str(v),record=seed['record'])
            (D/f'excluded-{normal}.json').write_text(json.dumps(cert,separators=(',',':'))+'\n')
            return
        primal=(-sol.ineqlin.marginals).reshape(count,16);coef=primal.T@x
        score=coef.T@engine.H;raw=sum(score[i,v]-score[j,v] for v,(i,j) in enumerate(edges))/2
        new=[a for z,a in engine.candidates(coef) if raw-z<sol.fun-1e-8 and a not in anchors][:8]
        if not new:break
        anchors.extend(new)
if __name__=='__main__':
    for a in map(int,sys.argv[1:] or (9,1,7,8,14,2,3,4,5,6,10,11,12,13,15)):optimize(a)
