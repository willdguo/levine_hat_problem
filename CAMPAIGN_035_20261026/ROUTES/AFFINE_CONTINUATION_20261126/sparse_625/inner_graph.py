"""Price the physical seven lifts of a type-17 line; no global implication alone."""
from fractions import Fraction as F
from itertools import combinations,product
from pathlib import Path
import argparse
import gzip
import json
import os
import sys

for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS','VECLIB_MAXIMUM_THREADS'):
    os.environ[key]='1'
sys.dont_write_bytecode=True


def templates():
    for repeated in (False,True):
        u=2;v=2 if repeated else 3
        n=3 if repeated else 4
        # Canonicalize unknown low edge by relabeling any fresh endpoints.
        opts={tuple(sorted((i,j))) for i,j in combinations(range(n),2)}
        opts.update((i,n) for i in range(n));opts.add((n,n+1))
        for other in sorted(opts):
            h,ha=(other,(0,1)) if repeated else ((u,v),other)
            yield ((0,1),(0,u),(1,u),(0,v),(1,v),h,ha)


def orientations():
    words=[sum((((k&(v+2)).bit_count()+sign)%2)<<v for v in range(6)) for k in range(8) for sign in range(2)]
    assert len(set(words))==16
    return [m for m in range(64) if m==min(m^w for w in words)]


def arrays(edges,orientation):
    import numpy as np
    n=max(j for i,j in edges)+1
    # Simultaneous reversal of y and of both root endpoints can be
    # absorbed. Normalize the first physical Y hat to +1.
    yy=np.array([(1,*s) for s in product((-1,1),repeat=n-1)],dtype=np.int64)
    walsh=np.array([[(-1)**((x&v).bit_count()) for v in range(1,8)] for x in range(8)],dtype=np.int64)
    aa=np.array([(walsh[i]-walsh[j])//2 for i in range(8) for j in range(8)])
    root=1-2*np.abs(aa)
    bb=np.column_stack([(yy[:,i]-yy[:,j])//2 for i,j in edges])
    for k in range(6):
        if orientation&(1<<k):bb[:,k+1]*=-1
    raw=root[None,:,:]*(1-2*np.abs(bb[:,None,:]))
    signed=raw-8*(aa[None,:,:]*bb[:,None,:]==-1)
    # q<=M at every physical frequency of the retained output vertices.
    rows=[];constant=[];slope=[]
    def put(row,b,m):
        rows.append(row);constant.append(b);slope.append(m)
    for k in range(7):
        for i,j in combinations(range(n),2):
            put((yy[:,i]*yy[:,j])[:,None]*root[:,k][None,:],0,1)
    put(-raw[:,:,0],0,-1)
    for i in (1,3):
        put(-raw[:,:,i]-raw[:,:,i+1],-2,1)
    put(raw[:,:,5]+raw[:,:,6],2,-1)
    # Every oriented choice agrees weakly with its best per-lift orientation.
    for k in range(1,7):
        put(-aa[:,k][None,:]*bb[:,k][:,None],0,0)
    return np.array(rows,dtype=np.int64),np.array(constant),np.array(slope),signed[:,:,1:].sum(2)


def experiment():
    import numpy as np
    from scipy.optimize import linprog,OptimizeWarning
    import scipy.sparse as sp
    import warnings
    warnings.filterwarnings('ignore',category=OptimizeWarning,message='Unrecognized options')
    ap=argparse.ArgumentParser()
    ap.add_argument('out',type=Path)
    ap.add_argument('--m',type=F,default=F(3,4))
    args=ap.parse_args()
    m=args.m; records={}; maximum=-100;location=None
    for i,edges in enumerate(templates()):
        for o in orientations():
            matrix,b,s,obj=arrays(edges,o);n_y,n_word=obj.shape
            left=matrix.reshape(len(b),-1)
            eq=sp.kron(sp.eye(n_y),np.ones((1,n_word)))
            target=b+float(m)*s
            answer=linprog(-obj.ravel(),A_ub=sp.csr_matrix(left),b_ub=target,A_eq=eq,
                           b_eq=np.full(n_y,1/n_y),bounds=(0,None),method='highs',options={'threads':1})
            if not answer.success:
                records[f'{i}/{o}']={'status':'infeasible-floating'};continue
            price=[round(max(0.,-float(x))*2**18) for x in answer.ineqlin.marginals]
            den=2**18
            vals=np.array(price,dtype=np.int64)
            assert (den*9+sum(price)*2)*n_y<2**62
            root=den*obj-(vals@left).reshape(n_y,n_word)
            upper=F(int(root.max(1).sum()),den*n_y)+F(int(vals@b),den)+m*F(int(vals@s),den)
            records[f'{i}/{o}']=dict(upper=str(upper),prices=[(k,x) for k,x in enumerate(price) if x])
            if upper>maximum:maximum=upper;location=(i,o,edges,-answer.fun)
    print('cases',len(records),'maximum',maximum,float(maximum),'A floor',1+3*m/2-maximum/2,'location',location,flush=True)
    args.out.write_bytes(gzip.compress(json.dumps(dict(m=str(m),records=records),sort_keys=True,separators=(',',':')).encode(),mtime=0))


if __name__=='__main__':experiment()
