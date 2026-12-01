"""Eliminate a local chart by exact mixed prices using global maximality of the old anchor."""
import argparse,gzip,json,math,warnings
from fractions import Fraction as F
from pathlib import Path
import numpy as np
from scipy import sparse
from scipy.optimize import linprog,OptimizeWarning
from alternate_anchors import BASE,H,Y,best_anchor,describe,ver
from quotients import put
OUT=BASE.parent/'rank6_anchor';TARGET=F(16,5)
js=lambda x:(json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()
def tables(h):
    e,x,units=describe(h);edges=np.array(e)
    cuts=((x[:,edges[:,0]]-x[:,edges[:,1]])//2).astype(np.int16)
    signed=cuts[:,None,:]*H[None,:,:].astype(np.int16)
    native=signed@(H[1:]<0).T.astype(np.int16)
    return x,native,signed.sum(axis=2).astype(np.int16),units
def cmp_column(x,total,anchor):
    p,q,r=anchor['basis'];assert all(0<=k<65536 for k in (p,q,r)) and len(anchor['pairs'])==7
    row=total.copy()
    for mask,(i,j) in zip([p,q,p^q,r,p^r,q^r,p^q^r],anchor['pairs'],strict=True):
        assert 0<=i<x.shape[1] and 0<=j<x.shape[1]
        row-=((x[:,i]-x[:,j])//2)[:,None]*Y[mask]
    return row
def certify(x,native,total,anchors,weights):
    assert all(type(w) is int and w>=0 for w in weights) and 0<sum(weights)<10**12 and len(weights)==15+len(anchors)
    z=native@np.array(weights[:15],dtype=np.int64)
    for w,a in zip(weights[15:],anchors):z+=int(w)*cmp_column(x,total,a).astype(np.int64)
    assert int(np.max(np.abs(z)))<=22*sum(weights)
    return F(int(z.max(axis=1).sum()),len(x)*sum(weights))
def solve(h,key,rounds=80):
    x,base,total,units=tables(h);out=OUT/(key+'.json');cache=OUT/(key+'.partial.json');anchors=[];columns=[base]
    if cache.exists():
        ck=json.loads(cache.read_bytes());assert ck['record']==h['record']
        anchors=ck['anchors'];columns+=[cmp_column(x,total,a)[:,:,None] for a in anchors]
    count=len(x);boundsys=-sparse.kron(sparse.eye(count),np.ones((16,1)),format='csr')
    for it in range(len(anchors),rounds):
        if not anchors or it>0 and 'primal' in locals():
            model=units if not anchors else primal
            c=model.T@x;_,a=best_anchor(c,extra_starts=3+it%5)
            if a not in anchors:anchors.append(a);columns.append(cmp_column(x,total,a)[:,:,None])
        data=np.concatenate(columns,axis=2);L=data.shape[2]
        A=sparse.hstack([sparse.csr_matrix(data.reshape(-1,L)),boundsys],format='csr')
        eq=np.r_[np.ones(L),np.zeros(count)][None,:]
        with warnings.catch_warnings():
            warnings.simplefilter('ignore',OptimizeWarning)
            sol=linprog(np.r_[np.zeros(L),np.ones(count)/count],A_ub=A,b_ub=np.zeros(16*count),A_eq=eq,b_eq=[1],bounds=[(0,None)]*L+[(None,None)]*count,method='highs-ds',options={'threads':1})
        assert sol.success,sol.message
        w=list(map(int,np.rint(np.maximum(0,sol.x[:L])*2**25)));u=certify(x,base,total,anchors,w)
        if u>TARGET and sol.fun<=float(TARGET)+1e-8:
            rr=[F(float(z)).limit_denominator(10**4) for z in sol.x[:L]];den=math.lcm(*(z.denominator for z in rr))
            if den<10**12:
                w2=[max(0,int(z*den)) for z in rr]
                u2=certify(x,base,total,anchors,w2)
                if u2<u:w,u=w2,u2
        print(key,it+1,sol.fun,str(u),flush=True)
        cert=dict(record=h['record'],anchor=anchors,weights=w,upper=str(u),old_value=h['value'])
        if u<=TARGET:put(out,js(cert));return
        put(cache,js(dict(record=h['record'],anchors=anchors,upper=str(u))))
        primal=(-sol.ineqlin.marginals).reshape(count,16)
    return
def main():
    p=argparse.ArgumentParser();p.add_argument('--rounds',type=int,default=80);p.add_argument('--replay',action='store_true');o=p.parse_args();OUT.mkdir(exist_ok=True)
    results=[]
    for f in sorted((BASE/'classes/rank-six-251/minimax').glob('*.gz')):
        h=json.loads(gzip.decompress(f.read_bytes()))
        if F(h['value'])<=TARGET:continue
        key=f.name.split('.')[0];proof=OUT/(key+'.json')
        if not proof.exists():
            assert not o.replay
            solve(h,key,o.rounds)
        if not proof.exists():continue
        ch=json.loads(proof.read_bytes());assert ch['record']==h['record']
        x,b,t,_=tables(h);u=certify(x,b,t,ch['anchor'],ch['weights']);assert u==F(ch['upper'])<=TARGET
        results.append(dict(key=key,upper=str(u)))
    print('eliminated',len(results),'of 4',flush=True)
    if len(results)==4:put(OUT/'verified.json',js(dict(target=str(TARGET),verified=results)))
if __name__=='__main__':main()
