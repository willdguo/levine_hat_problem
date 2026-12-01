"""Search competing global old anchors with extremizer constraints and certify with integers."""
import argparse,gzip,json,math,warnings
from fractions import Fraction as F
from pathlib import Path
import numpy as np
from scipy import sparse
from scipy.optimize import linprog,OptimizeWarning
from alternate_anchors import BASE,H,best_anchors
from price_alt_anchor import tables,cmp_column,TARGET,js,put
OUT=BASE.parent/'rank6_anchor'
def edge_column(x,k):
    v,i,j=k
    return (x[:,i]-x[:,j])[:,None]*H[None,:,v]
def integer_bound(data,weights,m):
    assert all(type(x) is int and x>=0 for x in weights) and 0<sum(weights[:m])<=sum(weights)<10**11
    z=data@np.array(weights,dtype=np.int64)
    return F(int(z.max(axis=1).sum()),len(z)*sum(weights[:m]))
def solve(h,key,iterations):
    x,base,total,initial=tables(h);edge,_=__import__('alternate_anchors').ver.physical(h['record'])
    cache=OUT/(key+'.joint-partial.json');fn=OUT/(key+'.joint.json')
    if fn.exists():return
    old=OUT/(key+'.partial.json')
    anchors=json.loads(old.read_bytes())['anchors'] if old.is_file() else [];pairs=[]
    if cache.is_file():
        ck=json.loads(cache.read_bytes());anchors=ck['anchors'];pairs=list(map(tuple,ck['extremizers']))
    cap=base.shape[0];unit0=-sparse.kron(sparse.eye(cap),np.ones((16,1)),format='csr')
    for step in range(iterations):
        data=np.concatenate([base,*[cmp_column(x,total,a)[:,:,None] for a in anchors],*[edge_column(x,k)[:,:,None] for k in pairs]],axis=2)
        m=15+len(anchors);n=m+len(pairs)
        A=sparse.hstack((sparse.csr_matrix(data.reshape(-1,n)),unit0),format='csr')
        eq=np.r_[np.ones(m),np.zeros(cap+len(pairs))][None,:]
        with warnings.catch_warnings():
            warnings.simplefilter('ignore',OptimizeWarning)
            sol=linprog(np.r_[np.zeros(n),np.ones(cap)/cap],A_ub=A,b_ub=np.zeros(16*cap),A_eq=eq,b_eq=[1],bounds=[(0,None)]*n+[(None,None)]*cap,method='highs-ds',options={'threads':1})
        assert sol.success,sol.message
        w=list(map(int,np.rint(np.maximum(0,sol.x[:n])*2**25)));u=integer_bound(data,w,m)
        if u>TARGET and sol.fun<=float(TARGET)+1e-9:
            ratios=[F(float(z)).limit_denominator(100000) for z in sol.x[:n]];den=math.lcm(*(z.denominator for z in ratios))
            if den<10**11:
                w2=[int(z*den) for z in ratios];u2=integer_bound(data,w2,m)
                if u2<u:u,w=u2,w2
        cert=dict(record=h['record'],anchors=anchors,extremizers=pairs,weights=w,upper=str(u))
        if u<=TARGET:put(fn,js(cert));print('PASS',key,str(u),step,flush=True);return
        primal=(-sol.ineqlin.marginals).reshape(cap,16);coeff=primal.T@x
        scores=coeff.T@H;raw=sum(scores[i,v]-scores[j,v] for v,(i,j) in enumerate(edge))/2
        proposed=best_anchors(coeff,extra_starts=12)
        best=raw-proposed[0][0]/2;old_count=len(anchors)+len(pairs)
        eligible=[a for hs,a in proposed if raw-hs/2<sol.fun-1e-7 and a not in anchors]
        anchors.extend(eligible[:7])
        for v,(i,j) in enumerate(edge):
            k=int(scores[:,v].argmax());l=int(scores[:,v].argmin())
            if scores[k,v]>scores[i,v]+1e-9 and (v,i,k) not in pairs:pairs.append((v,i,k))
            if scores[l,v]<scores[j,v]-1e-9 and (v,l,j) not in pairs:pairs.append((v,l,j))
        print('candidate',key,step,float(u),best,'added',len(anchors)+len(pairs)-old_count,flush=True)
        put(cache,js(dict(record=h['record'],anchors=anchors,extremizers=pairs,upper=str(u),alternative=best)))
        if old_count==len(anchors)+len(pairs):return
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--rounds',type=int,default=40);a=p.parse_args()
    for f in sorted((BASE/'classes/rank-six-251/minimax').glob('*.gz')):
        h=json.loads(gzip.decompress(f.read_bytes()))
        if F(h['value'])>TARGET:solve(h,f.name.split('.')[0],a.rounds)
