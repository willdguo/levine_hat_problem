"""Price signed translated lines at the A=U=0, M=3/4 corner."""
import argparse
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from pathlib import Path
import gzip
import json
import os
import pickle
import sys

for name in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS'):
    os.environ[name]='1'
sys.dont_write_bytecode=True

M0=F(7498,10000)
M1=F(3,4)
AD=F(1,5000)
PSI=(F(-3,2),2,1,-2)
THETA=F(1,64)
WCAP=F(251,1000)


def domain(sign):
    # A row is (coef M, coef A, coef U, RHS).
    return ((-1,0,0,-M0),(1,0,0,M1),(0,-1,0,0),(0,1,0,AD),
            (0,0,-1,0),(0,-1,1,0),
            (-sign*2,-sign,sign*2,sign*PSI[0]))


def determinant(x,y,z):
    return x[0]*(y[1]*z[2]-y[2]*z[1])-x[1]*(y[0]*z[2]-y[2]*z[0])+x[2]*(y[0]*z[1]-y[1]*z[0])


@lru_cache(None)
def vertices(sign):
    hs=domain(sign); out=set()
    for tri in combinations(hs,3):
        x,y,z,h=zip(*tri);d=determinant(x,y,z)
        if not d:continue
        a,b,c=(F(v,d) for v in (determinant(h,y,z),determinant(x,h,z),determinant(x,y,h)))
        if all(l*a+m*b+n*c<=v for l,m,n,v in hs):out.add((1,a,b,c))
    return tuple(sorted(out))


def verify_bound(coeff,k,vs):
    return max(sum((a+k*b)*v for a,b,v in zip(coeff,PSI,pt)) for pt in vs)<=F(5,2)


def system(ch,lower):
    import numpy as np
    import total_line_prices as regular
    raw,sg,rhs,words=regular.raw_system(ch)
    kr,ks,kh,kw=lower
    assert np.array_equal(kw,words)
    cs=kh.copy()
    cs[:,2]=kh[:,3];cs[:,3]=kh[:,2]-kh[:,3]
    allrows={}
    for x,y,h in zip(np.vstack((raw,kr)),np.vstack((sg,ks)),np.vstack((rhs,cs))):
        allrows[tuple(map(int,x)),tuple(y),tuple(h)]=None
    # Pointwise optimal physical orientation gives Q_i-s_i<=2.
    for i,(a,b) in enumerate(ch[2]):
        vv=[0]*15;vv[a-1]=vv[b-1]=1
        ss=[0]*7;ss[i]=-2
        allrows[tuple(vv),tuple(ss),(4,0,0,0)]=None
    raw,sg,rhs=zip(*allrows)
    return np.asarray(raw,np.int64),np.asarray(sg,object),np.asarray(rhs,object),words


def bound(ch,sys0,weights):
    import total_line_prices as regular
    h,m,a,u=regular.affine(ch,sys0,F(1),weights)
    j=len(ch[3])-2
    return (4-j-h,F(3*j,2)-2-m,-a,-u)


def discover(ch,sys0,k,sign,vs):
    import numpy as np
    import scipy.sparse as sp
    from scipy.optimize import linprog
    raw,sg,rhs,words=sys0
    ng,nw,npoint=words.shape; flat=words.reshape(-1,npoint)
    hs=domain(sign);num=len(raw)
    B=np.hstack((raw@flat.T,np.asarray(sg,float),-np.asarray(rhs[:,1:],float)))
    G=sp.vstack((sp.csr_matrix(B),sp.hstack((sp.csr_matrix((len(hs),len(flat)+7)),
                 sp.csr_matrix([list(r[:3]) for r in hs])))))
    eq=sp.hstack((sp.kron(sp.eye(ng),np.ones((1,nw))),sp.csr_matrix((ng,10))))
    c=[0]*len(flat)+[-int(i not in ch[4]) for i in range(7)]+[-float(k*v) for v in PSI[1:]]
    out=linprog(c,A_ub=G,b_ub=[*map(float,rhs[:,0]),*(float(x[-1]) for x in hs)],
                A_eq=eq,b_eq=np.full(ng,1/ng),bounds=[(0,None)]*len(flat)+[(-2,1)]*7+[(None,None)]*3,
                method='highs',options={'threads':1,'primal_feasibility_tolerance':1.e-10,
                                        'dual_feasibility_tolerance':1.e-10})
    if not out.success:
        return None,('infeasible' if out.status==2 else str(out.message))
    for den in (10**4,10**6,2**20):
        z=[(i,str(F(-float(v)).limit_denominator(den))) for i,v in enumerate(out.ineqlin.marginals[:num]) if v< -1.e-9]
        z=[(i,v) for i,v in z if F(v)>0]
        try:plane=bound(ch,sys0,z)
        except (OverflowError,AssertionError):continue
        if verify_bound(plane,k,vs):return z,'pass'
    return None,dict(maximum=-out.fun+float(k*PSI[0]),physical=list(map(float,out.x[-3:])))


def run():
    ap=argparse.ArgumentParser()
    ap.add_argument('experiments',type=Path);ap.add_argument('output',type=Path)
    ap.add_argument('--search',action='store_true');ap.add_argument('--flags-cache',type=Path)
    ap.add_argument('--kernel-cache',type=Path)
    ap.add_argument('--first',type=int,default=0);ap.add_argument('--count',type=int,default=100000)
    args=ap.parse_args();assert __debug__ and (args.search or not any((args.flags_cache,args.kernel_cache)))
    sys.path.insert(0,str(args.experiments.resolve()))
    import warnings
    from scipy.optimize import OptimizeWarning
    warnings.filterwarnings('ignore',category=OptimizeWarning,message='Unrecognized options')
    import r27_sparse_marked_line as marked
    import r26_dense_signed_marks as sd
    import r33_kernel_equality as eq
    import flag_bank,kernel_reuse
    _,idx,charts=marked.types_and_charts()
    marks,exception=(pickle.loads(args.flags_cache.read_bytes()) if args.flags_cache else flag_bank.build())
    folder=args.experiments
    load=lambda f:json.loads(gzip.decompress((folder/f).read_bytes()))
    base=load('r33_kernel_equality.json.gz')
    change=load('r34_kernel_corner.json.gz')
    separate=load('r33_kernel_separation.json.gz')
    saved={} if args.search else json.loads(gzip.decompress(args.output.read_bytes()))
    custom={} if args.search else saved['custom']
    if not args.search:
        assert not saved['misses'] and saved['first']==0 and saved['count']>=2*(1374+453)
        assert not args.first and args.count>=2*(1374+453)
    misses=[];counts={};ordinal=-1
    for j in (1,2):
        for i0 in idx[j][17]:
            i=int(i0);ch=charts[j][i];cls='center' if i in eq.EXCEPTIONS[j] else 'all'
            caps=[cap for n,cap in enumerate((sd.SIGNED_CAP,sd.LOW_CAP)) if i in marks[j,n]]
            low=kernel_reuse.weakened(ch,caps)
            lines=[base[cls][str(j)][str(i)]]
            if j==1 and str(i) in change:lines.append(change[str(i)])
            if j==2 and str(i) in separate:lines.append(separate[str(i)][1][1])
            planes=[]
            for line in lines:
                c,m,u,lam=eq.affine(ch,low,line)
                planes.append((c,m,lam,u-lam))
            sys0=None
            for sign in (-1,1):
                ordinal+=1
                if not args.first<=ordinal<args.first+args.count:continue
                k=(THETA if j==1 else -1) if sign==1 else 0
                key=f'{j}/{i}/{sign}'
                if i not in exception[j] and (k==0 or k<0 and sign>0):
                    reason='ordinary'
                elif any(verify_bound(pl,k,vertices(sign)) for pl in planes):
                    reason='archive'
                else:
                    if sys0 is None:sys0=system(ch,low)
                    if args.search:
                        weights,result=discover(ch,sys0,k,sign,vertices(sign))
                        if weights is None:
                            misses.append((key,result))
                            if len(misses)<=5:print('unclosed',key,result,flush=True)
                            continue
                        custom[key]=weights
                    assert key in custom and verify_bound(bound(ch,sys0,custom[key]),k,vertices(sign)),key
                    reason='new'
                counts[reason]=counts.get(reason,0)+1
    print('corner',counts,'misses',len(misses),flush=True)
    if not misses and not args.first and args.count>=2*(1374+453):
        assert sum(counts.values())==2*(1374+453)
        if args.search and args.kernel_cache:
            kd=pickle.loads(args.kernel_cache.read_bytes())
        else:kd=kernel_reuse.build(charts,idx,marks)
        ids,banks,unit=kd
        assert list(ids)==list(map(int,idx[0][17])) and len(ids)==1412
        zero=banks[1]
        checked=0
        for sign,k in ((1,F(2)),(-1,F(0))):
            vs=vertices(sign)
            for chart in zero:
                # Each plane pays against 4d-C0. Convert to an upper
                # bound on C0 in the actual M,A,U coordinates.
                for z in chart:
                    a,b,c,d=[F(int(i),unit) for i in z]
                    if verify_bound((4-a,-2-b,-c,-d),k,vs):break
                else:raise AssertionError(('zero physical corner failure',sign,checked))
                checked+=1
            assert verify_bound((F(37,10),-2,1,0),k,vs) # omitted raw/signed class
        for sign in (-1,1):
            for j,k in ((1,THETA if sign==1 else 0),(2,-1 if sign==1 else 0)):
                assert verify_bound((F(37,10),-2,1,0),k,vertices(sign))
        assert 1+2*THETA-4*(1+THETA)*WCAP>=0 and 1-2*THETA>=0
        print('Zero-high branch and omissions passed',checked,'flag/sign tests.',flush=True)
    if args.search:
        args.output.write_bytes(gzip.compress(json.dumps(dict(custom=custom,counts=counts,misses=misses,
            first=args.first,count=args.count),sort_keys=True,separators=(',',':')).encode(),mtime=0))


if __name__=='__main__':run()
