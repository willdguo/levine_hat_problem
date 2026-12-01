"""Local physical-arrow marginal relaxation for the eight-translate signed C5 bound."""
import argparse
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations,permutations,product
from pathlib import Path
import json
import os
import time
import warnings

for name in ("OMP_NUM_THREADS","OPENBLAS_NUM_THREADS","VECLIB_MAXIMUM_THREADS","HIGHS_THREADS"):
    os.environ[name]="1"
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
warnings.filterwarnings("ignore",message="Unrecognized options detected.*threads")
HERE=Path(__file__).resolve().parent
N=8
W=np.array([[1-2*((i&t).bit_count()%2) for t in range(N)] for i in range(1,6)],dtype=np.int8)
FORMS=np.array([(W[i]+z*W[(i+1)%5])//2 for i in range(5) for z in (-1,1)],dtype=np.int8)


def log(*msg):print(*msg,flush=True)


@lru_cache(None)
def words(k):
    return np.array(list(product((-1,0,1),repeat=k)),dtype=np.int8)


@lru_cache(None)
def weights(k):
    return np.array([3**(k-i-1) for i in range(k)],dtype=np.int32)


@lru_cache(None)
def group():
    # p is the new-index -> old-index coordinate permutation; reversal of
    # each coordinate changes just that physical arrow's orientation.
    keys={tuple(map(int,r)) for r in np.vstack((FORMS,-FORMS))}
    supports=sorted(tuple(x!=0 for x in r) for r in FORMS)
    all_signs=np.array(list(product((-1,1),repeat=N)),dtype=np.int8)
    rows=[]
    for p in permutations(range(N)):
        f=FORMS[:,p]
        if sorted(tuple(x!=0 for x in r) for r in f)!=supports:continue
        for s in all_signs:
            if all(tuple(map(int,r)) in keys for r in (f*s)):
                rows.append((p,tuple(map(int,s))))
    return rows


def orbit_ids(k,actions):
    X=words(k)
    canonical=np.arange(3**k,dtype=np.int32)
    for p,s in actions:
        codes=((X[:,p]*s+1)@weights(k)).astype(np.int32)
        canonical=np.minimum(canonical,codes)
    reps,inv,sizes=np.unique(canonical,return_inverse=True,return_counts=True)
    return reps,inv.astype(np.int32),sizes.astype(np.int32)


@lru_cache(None)
def word_orbits():
    return orbit_ids(N,group())


def subset_classes(k):
    seen=set();out=[]
    for S in combinations(range(N),k):
        if S in seen:continue
        orbit={tuple(sorted(p[t] for t in S)) for p,_ in group()}
        seen.update(orbit)
        local=set()
        for p,s in group():
            idx=tuple(p[t] for t in S)
            if tuple(sorted(idx))==S:
                local.add((tuple(S.index(j) for j in idx),tuple(s[t] for t in S)))
        out.append((S,tuple(sorted(local)),len(orbit)))
    assert len(seen)==len(list(combinations(range(N),k)))
    return out


def endpoint_parts(k,ties):
    seq=[0]*(2*k)
    def fill(i,m):
        if i==len(seq):
            yield tuple(seq),m
            return
        for label in range(m+1):
            if i%2 and not ties and label==seq[i-1]:continue
            seq[i]=label
            yield from fill(i+1,max(m,label+1))
    yield from fill(1,1)


@lru_cache(None)
def bits(m):
    return np.array(list(product((0,1),repeat=m)),dtype=np.int8)


def local_models(k,ties=False):
    # Columns are exact histograms of all k physically realizable arrows
    # (or their convex hull after optimization) on a common fixed scale.
    total=2**(2*k);K=3**k
    found={}
    for seq,m in endpoint_parts(k,ties):
        bits0=bits(m);b=bits0[:,seq[::2]]-bits0[:,seq[1::2]]
        codes=(b+1)@weights(k)
        hist=(np.bincount(codes,minlength=K)*(total//len(bits0))).astype(np.int32)
        key=hist.tobytes()
        if key not in found:found[key]=seq
    result=np.array([np.frombuffer(buf,dtype=np.int32) for buf in found]).T.copy()
    return result,list(found.values())


def setup(k,ties=False):
    reps,global_id,sizes=word_orbits()
    val=np.abs(words(N)@FORMS.T).max(axis=1)
    assert (val==val[reps][global_id]).all()
    models,seqs=local_models(k,ties)
    data=[]
    for S,stabilizer,orbit_size in subset_classes(k):
        lr,li,_=orbit_ids(k,stabilizer);width=len(lr)
        # P[:,o]/|o| is the projected marginal distribution on a globally
        # symmetric representative; histograms within each local orbit agree.
        L=li[(words(N)[:,S]+1)@weights(k)]
        P=np.bincount(L*len(reps)+global_id,minlength=width*len(reps)).reshape((width,len(reps)))
        cols=np.zeros((width,models.shape[1]),dtype=np.int32)
        np.add.at(cols,li,models)
        cols,ix=np.unique(cols,axis=1,return_index=True)
        data.append(dict(S=S,P=P,C=cols,seq=[seqs[i] for i in ix],lr=lr,li=li))
    return reps,sizes,val[reps],data


def build_lp(k,ties=False):
    reps,sizes,val,data=setup(k,ties);n=len(reps)
    rows=[];cols=[];values=[];b=[]
    def block(A,row,col):
        i,j=A.nonzero();rows.extend((i+row).tolist());cols.extend((j+col).tolist());values.extend(A[i,j].tolist())
    block(np.ones((1,n)),0,0);b.append(1.)
    count=n
    for d in data:
        P,C=d['P'],d['C'];d['c0']=count;d['r0']=len(b)
        block(P/sizes,len(b),0);block(-C/2**(2*k),len(b),count)
        b.extend([0.]*P.shape[0]);count+=C.shape[1]
    A=coo_matrix((values,(rows,cols)),shape=(len(b),count)).tocsr()
    obj=np.r_[-val,np.zeros(count-n)]
    return reps,sizes,val,data,A,np.array(b),obj


def solve(k,ties=False):
    start=time.monotonic();reps,sizes,val,data,A,b,obj=build_lp(k,ties)
    log('group',len(group()),'global orbits',len(reps),'subset representatives',len(data),'LP',A.shape,A.nnz,
        'preparation',round(time.monotonic()-start,2))
    ret=linprog(obj,A_eq=A,b_eq=b,bounds=(0,None),method='highs-ds',options={'threads':1,'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
    assert ret.success,ret.message
    log('upper diagnostic',-ret.fun,'near rational',F(-ret.fun).limit_denominator(10**6),'positive columns',sum(ret.x>1e-9),'seconds',round(time.monotonic()-start,2))
    nm=f"lp{k}"+("-ties" if ties else "")
    np.savez_compressed(HERE/(nm+".npz"),x=ret.x,dual=ret.eqlin.marginals)
    report={'k':k,'ties':ties,'group_order':len(group()),'num_orbits':len(reps),'subset_count':len(data),
            'subset_sizes':[[list(d['S']),len(d['lr']),d['C'].shape[1]] for d in data],
            'constraint_rows':A.shape[0],'columns':A.shape[1],'nonzeros':A.nnz,'numerical_optimum':float(-ret.fun),
            'seconds':time.monotonic()-start}
    (HERE/(nm+'.json')).write_text(json.dumps(report,sort_keys=True,indent=2)+'\n')


if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('k',type=int,choices=[2,3,4,5]);a.add_argument('--ties',action='store_true');args=a.parse_args()
    solve(args.k,args.ties)
