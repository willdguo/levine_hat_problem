"""Check the joint geometry of the merged projected cases of the 103/32 K5."""
from itertools import permutations,product
from pathlib import Path
from collections import Counter
import json,gzip,sys
import numpy as np
import tape
sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
import joint_charts as jc
OLD=(1,2,6,12);HERE=Path(__file__).resolve().parent
# Reuse the canonical old-edge enumeration but supply each base with its
# previously priced choice of the three ambiguous words.
rules={}
for a in OLD:
    k=json.loads((HERE/f'a{a}.json').read_bytes())['choice'];_,_,_,_,_,labs,cs=tape.data(a,k)
    rules[a]=(cs,labs)
def witness(a):
    bs=next(jc.bases(a));ids=sorted({v for i in bs for v in tape.EDGE[i-1]})
    assert len(ids)==4
    ren={k:i for i,k in enumerate(ids)};ren[next(i for i in range(5) if i not in ids)]=4
    return dict(chart=0,anchor=a,bs=bs,ren=tuple(ren[k] for k in range(5)),eps=0,shift=0)
def compatible(base):
    goal=tuple(tuple(base['ren'][i] for i in tape.EDGE[v-1]) for v in base['bs']);ug=[sorted(x) for x in goal]
    for a in OLD:
        for bs in jc.bases(a):
            old=[tape.EDGE[k-1] for k in bs];ids=sorted(set(k for e in old for k in e));assert len(ids)==4
            missing=next(k for k in range(5) if k not in ids)
            for p in permutations(range(4)):
                ren=dict(zip(ids,p));ren[missing]=4
                oe=tuple(tuple(ren[z] for z in e) for e in old)
                if [sorted(x) for x in oe]!=ug:continue
                target=tuple(x!=y for x,y in zip(oe,goal))
                for eps,u in product(range(2),range(8)):
                    if tuple(eps^jc.dot(k,u) for k in range(1,8))!=target:continue
                    yield dict(chart=0,anchor=a,bs=bs,ren=tuple(ren[k] for k in range(5)),eps=eps,shift=u)
def model(d,xs,separate):
    a=d['anchor'];c,l=rules[a]
    # The five word scores/closeness chart is expressed in the original label order.
    jc.C=[(list(range(5)),l,None,None,tape.EDGE)]
    jc.chart=lambda _: (c,None)
    return original(d,xs,separate)
original=jc.data
def check(base,other,separate,weights=None,allow_search=True):
    xs=np.array(list(product((-1,1),repeat=5+separate)));L=len(xs)
    x,r1,u1,t1,p1=model(base,xs,False);y,r2,u2,t2,p2=model(other,xs,separate)
    if not separate and (t1==t2).all() and p1==p2:return 'aligned',None
    i,j=np.nonzero(u1[:,None]==u2[None,:])
    A=np.concatenate((x[:,:,i],y[:,:,j]));rhs=np.asarray([float(x) for x in r1+r2])
    # Positive normalized prices with an optimal support over the 32 choices at each input.
    if weights is None:
        assert allow_search, 'no stored dual for an unaligned pair'
        from scipy.optimize import linprog
        from scipy.sparse import hstack,csr_matrix,eye,kron
        k,_,m=A.shape
        opt=linprog(np.r_[-rhs,np.ones(L)/L],A_ub=hstack((csr_matrix(A.transpose(1,2,0).reshape(-1,k)),-kron(eye(L),np.ones((m,1))))),b_ub=np.zeros(L*m),A_eq=[np.r_[np.ones(k),np.zeros(L)]],b_eq=[1.],bounds=[(0,None)]*k+[(None,None)]*L,method='highs',options={'threads':1})
        assert opt.success,opt.message
        if opt.fun>=-1e-8:return ('overlap',opt.fun)
        weights=list(map(int,np.rint(opt.x[:k]*2**20)))
    assert all(type(v) is int and 0<=v<=2**30 for v in weights)
    prices=np.array(weights,dtype=np.int64);assert len(prices)==len(r1)+len(r2)
    value=int(np.max(np.einsum('a,axb->xb',prices,A),axis=1).sum());bound=sum(w*int(z) for w,z in zip(r1+r2,prices))*L
    assert value<bound,(value,bound)
    return 'excluded',[int(i) for i in prices]
def main():
    for a in OLD:
        base=witness(a);others=list(compatible(base));table=[]
        for fresh in (False,True):
            for o in others:
                k,w=check(base,o,fresh);table.append(dict(other=o,fresh=fresh,status=k,weights=w if k=='excluded' else None))
        print(a,len(others),Counter(z['status'] for z in table),flush=True)
        (HERE/f'joint-{a}.json.gz').write_bytes(gzip.compress(json.dumps(table,separators=(',',':')).encode(),mtime=0))
if __name__=='__main__':main()
