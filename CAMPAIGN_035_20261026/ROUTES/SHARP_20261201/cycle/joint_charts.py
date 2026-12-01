"""Find compatible pairs of five-cycle charts on the same seven directed anchor arrows."""
from itertools import product,permutations
from functools import lru_cache
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import numpy as np
import subprocess,json,gzip


from orbit import chart
from weighted import PIN,PATH
source={};exec(subprocess.check_output(['git','show',PIN+':'+PATH]),source);C=source['CHARTS']
def dot(i,j):return (i&j).bit_count()%2
def bases(a):
    ker=tuple(i for i in range(1,16) if not dot(a,i))
    for x,y,z in permutations(ker,3):
        if x^y!=z:yield (x,y,x^y,z,x^z,y^z,x^y^z)
def restrict(word,bs):return sum(dot(word,j)<<i for i,j in enumerate((bs[0],bs[1],bs[3])))
def witness(j,a):
    order,labels,choices,_,ee=C[j];bs=next(bases(a));ids=sorted({v for i in bs for v in ee[i-1]});assert len(ids)==4
    ren={k:i for i,k in enumerate(ids)};ren[next(i for i in range(5) if i not in ids)]=4
    return dict(chart=j,anchor=a,bs=bs,ren=tuple(ren[k] for k in range(5)),eps=0,shift=0)
def old_edges(desc):
    _,_,_,_,ee=C[desc['chart']];bs=desc['bs'];r=desc['ren']
    return tuple(tuple(r[z] for z in ee[i-1])[::(-1 if desc['eps']^dot(pos,desc['shift']) else 1)] for pos,i in enumerate(bs,1))
def compatible(base):
    goal=old_edges(base);ug=tuple(sorted(z) for z in goal)
    for j in (0,1):
        ee=C[j][-1]
        for a in (1,9,10,12,14):
            for bs in bases(a):
                old=[ee[k-1] for k in bs];ids=sorted(set(k for edge in old for k in edge));assert len(ids)==4
                missing=next(i for i in range(5) if i not in ids)
                for p in permutations(range(4)):
                    ren=dict(zip(ids,p));ren[missing]=4
                    oe=tuple(tuple(ren[z] for z in e) for e in old)
                    if any(sorted(x)!=y for x,y in zip(oe,ug)):continue
                    wanted=tuple(x!=y for x,y in zip(oe,goal))
                    for eps,shift in product(range(2),range(8)):
                        if tuple(eps^dot(k,shift) for k in range(1,8))==wanted:
                            yield dict(chart=j,anchor=a,bs=bs,ren=tuple(ren[k] for k in range(5)),eps=eps,shift=shift)
def hashed(d):return (d['chart'],d['anchor'],d['bs'],d['ren'],d['eps'],d['shift'])
def data(d,xs,second):
    j,a,bs,ren,eps,shift=hashed(d);order,labels,ties,_,edges=C[j]
    r=list(ren)
    if second:r[r.index(4)]=5
    x=xs[:,r]*(1-2*eps);code=np.arange(16)
    raw=np.array([[(-1)**dot(int(i),v) for i in code] for v in range(1,16)])
    ex=np.array([[dot(n,v) for v in range(1,16)] for n in range(1,16)])
    arrows=(x[:,[i for i,j in edges]]-x[:,[j for i,j in edges]])//2
    scores=np.einsum('av,xv,vr->axr',ex,arrows,raw)
    # The chosen exterior is minimal, and the directed arrows in every chart position extremize the scores among all physical heads.
    rows=[scores,scores-scores[[a-1]]]
    for v,(i,j) in enumerate(edges):
        for k in range(5):
            rows.extend([((x[:,i]-x[:,k])[:,None]*raw[v])[None,:,:],((x[:,k]-x[:,j])[:,None]*raw[v])[None,:,:]])
    rhs=[F(16,5)]*15+[F(0)]*(sum(len(z) for z in rows)-15)
    cells=chart(ties)[0]
    u=np.array([restrict(i,bs)^shift for i in code])
    targets=np.array([u[labels[cells[tuple(w)]]] if tuple(w) in cells else -1 for w in x[:,order]])
    partition=sorted(tuple(k for k,w in enumerate(x[:,order]) if cells.get(tuple(w))==i) for i in range(5))
    return np.concatenate(rows),rhs,u,targets,partition
def check(base,other,separate,weights=None,allow_search=True):
    xs=np.array(list(product((-1,1),repeat=5+separate)));L=len(xs)
    x,r1,u1,t1,p1=data(base,xs,False);y,r2,u2,t2,p2=data(other,xs,separate)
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
        weights=np.rint(opt.x[:k]*2**20).astype(np.int64)
    assert all(type(v) is int and 0<=v<=2**30 for v in weights)
    prices=np.array(weights,dtype=np.int64);assert len(prices)==len(r1)+len(r2)
    value=int(np.max(np.einsum('a,axb->xb',prices,A),axis=1).sum());bound=sum(w*int(z) for w,z in zip(r1+r2,prices))*L
    assert value<bound,(value,bound)
    return 'excluded',[int(i) for i in prices]
def run(verify=False):
    root=Path(__file__).resolve().parent
    for j in (0,1):
        for a in (1,9,10,12,14):
            base=witness(j,a);options=list(compatible(base))
            assert len(options)==20
            f=root/'joint-certificates'/f'j{j}-a{a}.json.gz';f.parent.mkdir(exist_ok=True)
            old=json.loads(gzip.decompress(f.read_bytes())) if verify else None
            cases=[]
            for sep in (False,True):
                for i,other in enumerate(options):
                    item=old[len(cases)] if verify else {}
                    if verify:
                        assert hashed(other)==(item['other']['chart'],item['other']['anchor'],tuple(item['other']['bs']),tuple(item['other']['ren']),item['other']['eps'],item['other']['shift'])
                        assert item['separate']==sep
                    k,v=check(base,other,sep,weights=item.get('weights') if verify else None,allow_search=not verify)
                    assert k in ('excluded','aligned'),(base,other,sep,k)
                    if verify:assert item['status']==k
                    result=dict(other=other,separate=sep,status=k)
                    if k=='excluded':result['weights']=v
                    cases.append(result)
            if verify:assert len(cases)==len(old)==40
            else:f.write_bytes(gzip.compress(json.dumps(cases,separators=(',',':')).encode(),mtime=0))
            print(j,a,Counter(x['status'] for x in cases),flush=True)
if __name__=='__main__':
    import sys;run('--verify' in sys.argv)
