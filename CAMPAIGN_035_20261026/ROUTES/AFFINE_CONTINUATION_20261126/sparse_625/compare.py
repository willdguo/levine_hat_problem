"""One-worker fixed-line sparse search and rational replay, with closed dyadic boxes."""
import argparse
from fractions import Fraction as F
from functools import lru_cache
import hashlib
import json
import os
from pathlib import Path
import pickle
import sys
import time

for variable in ("OPENBLAS_NUM_THREADS","VECLIB_MAXIMUM_THREADS","OMP_NUM_THREADS","MKL_NUM_THREADS"):
    os.environ[variable]="1"
sys.dont_write_bytecode=True

T = F(5,8)
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("experiments",type=Path)
    ap.add_argument("output",type=Path)
    ap.add_argument("--slab",type=int,nargs=2,required=True,help="coefficient endpoints / 10000")
    ap.add_argument("--search",action="store_true")
    ap.add_argument("--rooted",action="store_true",help="add sparse low-root moments and same-line incidence rows")
    ap.add_argument("--affine-cost",action="store_true",help="keep the count masses in the score objective")
    ap.add_argument("--narrow",action="store_true",help="remove the analytically excluded high-M density and line-deficit wedges")
    ap.add_argument("--resume",type=Path,help="in discovery only, continue at open leaves of this prior tree")
    ap.add_argument("--farkas",action="store_true",help="also discover strict infeasibility rays where the primary soft LP uses a slack")
    ap.add_argument("--point",type=F,nargs=4,help="test an exact (M,A,w,U) in the fixed-line relaxation")
    ap.add_argument("--sweep",type=F,help="diagnose feasible point scores over a small grid at this physical M")
    ap.add_argument("--fixed-cache",type=Path,help="exploration only: previously constructed fixed profiles")
    ap.add_argument("--max-nodes",type=int,default=1500)
    ap.add_argument("--max-depth",type=int,default=25)
    args=ap.parse_args()
    assert __debug__ and (not args.fixed_cache or args.search)
    sys.path.insert(0,str(args.experiments.resolve()))
    import numpy as np
    from scipy.optimize import linprog, OptimizeWarning
    import warnings
    warnings.filterwarnings("ignore",category=OptimizeWarning,message="Unrecognized options")
    import r28_flat_typed_line as line
    import r27_sparse_marked_line as marked
    import r26_inverse_convolution as convolution
    trans=line.transfer; D,W=line.D,line.W
    first,last=args.slab
    assert 7140<=first<last<=10000 and (last<=7500 or first>=7500)
    assert all(i*D%10000==0 for i in args.slab)
    M,N=first*D//10000,last*D//10000
    if args.fixed_cache:
        db=pickle.loads(args.fixed_cache.read_bytes()).source
    else:
        db=marked.Profiles()
    if (not args.search and not args.point) or args.resume:
        assert not args.resume or args.search
        check=json.loads((args.resume if args.resume else args.output).read_text())
        assert check['source']==PIN and check['target']==str(T) and check['slab']==args.slab
        assert check.get('rooted',False)==args.rooted
        assert check.get('affine_cost',False)==args.affine_cost
        assert check.get('narrow',False)==args.narrow
        tree=check['tree']
    result=dict(nodes=0,duals=0,elementary=0,open=0,new_nodes=0)
    tic=time.monotonic()

    def prune(box):
        m,n,a,b,w,v,ul,ur=box
        ml,mr,al,ar=F(m,D),F(n,D),F(a,D),F(b,D)
        hi=F(v,W)
        if ul>b:
            return True
        if mr<=F(3,4) and al>1+3*mr/2-3*T:
            return True
        if ml>=F(3,4):
            if not hi:
                return True
            cap=max(3*x-2+2*(1-x/2-T)/hi for x in (ml,mr))
            if al>cap:
                return True
        if mr<=F(3,4) or ar<=3*ml/2-1:
            if F(ur,D)<2*max(0,al-1-mr/2+2*T):
                return True
        if marked.sparse.previous.simple(m,n,a,w,v,db.old.exterior(m,n,a,b),T,marked.sparse.ZERO_RANGE,circuit=True):
            return True
        return False

    @lru_cache(maxsize=1000)
    def fano(m,n,a,b,w,v):
        return convolution.comparisons(m,n,a,b,w,v,db.old.fano(m,n),db.old.exterior(m,n,a,b))

    def matrix(box):
        m,n,a,b,w,v,ul,ur=box
        ur=min(ur,b)
        assert ul<=ur
        src,src_rhs=fano(m,n,a,b,w,v)
        mat=list(src); rhs=list(src_rhs)
        m0,n0,a0,b0=[F(x,D) for x in (m,n,a,b)]
        if n0<=F(3,4) or b0<=3*m0/2-1:
            dmin=max(0,a0-1-n0/2+2*T)
            if dmin:
                mat.append([0]*5+[-1]*4+[0]*14);rhs.append(-7*F(w,W)*dmin)
        data=db.bounds(m,n,a,b,ul,ur)
        if 17 not in data:
            return None
        for (j,price),bound in data[17].items():
            row=[0]*23
            row[14+j],row[17+j],row[20+j]=bound,-price,-1
            mat.append(row);rhs.append(0)
        for j in (1,2):
            row=[0]*23
            row[14+j],row[17+j],row[20+j]=F(2*a-ur,D),-(2 if j==1 else 1),-1
            mat.append(row);rhs.append(0)
        row=[0]*23
        row[16],row[19]=F(ul,D),-1
        mat.append(row);rhs.append(0)
        if args.rooted:
            import rooted
            extra,limits=rooted.rows(m0,n0,a0,F(w,W),F(v,W))
            mat.extend(extra);rhs.extend(limits)
        return mat,rhs

    def objective(m,n):
        if not args.affine_cost:
            return trans.OBJECTIVE
        return [-max(j*x+(7-j)*(1-x/2) for x in (F(m,D),F(n,D)))
                for j in range(5)]+[1]*9+[0]*9

    def discover(mat,rhs,cost):
        rows=np.asarray(mat,dtype=float); length=len(rhs)
        # Uniform inequality slacks keep exploratory LPs feasible. Only
        # the native rational residual check below can accept a witness.
        result=linprog([*cost,*([5]*length)],
            A_ub=np.column_stack((rows,-np.eye(length))),b_ub=np.asarray(rhs,dtype=float),
            bounds=[*( (0,s) for s in trans.LIMITS),*((0,None) for _ in rhs)],
            method="highs",options={"threads":1})
        if not result.success:
            return None,True
        return ({str(i):str(F(max(0,-float(z))).limit_denominator(10**6))
                 for i,z in enumerate(result.ineqlin.marginals) if z< -1.e-9},
                max(result.x[23:],default=0)>1.e-10)

    def ray(mat,rhs,multi):
        weights={int(i):F(z) for i,z in multi.items()}
        assert all(0<=i<len(mat) and z>=0 for i,z in weights.items())
        lower=-sum(z*rhs[i] for i,z in weights.items())
        for j,cap in enumerate(trans.LIMITS):
            lower+=min(0,sum(z*mat[i][j] for i,z in weights.items()))*cap
        return lower>0

    def certified(mat,rhs,multi,m,n,v):
        if not args.affine_cost:
            return trans.proves(mat,rhs,multi,m,n,v,T)
        weights={int(i):F(z) for i,z in multi.items()}
        assert all(0<=i<len(mat) and z>=0 for i,z in weights.items())
        lower=-sum(z*rhs[i] for i,z in weights.items())
        for j,cost in enumerate(objective(m,n)):
            residual=cost+sum(z*mat[i][j] for i,z in weights.items())
            lower+=min(residual,0)*trans.LIMITS[j]
        return lower>=-7*T

    if args.sweep:
        m=int(args.sweep*D)
        assert F(m,D)==args.sweep
        best=(-100,None)
        counts=[0,0]
        for w in [i*W//128 for i in range(1,41)]:
            p=F(w,W);M0=F(m,D); d=1-M0/2;high=3*M0/2-1
            if d+p*high<=T:continue
            cap=1+3*M0/2-3*T if M0<=F(3,4) else 2*high+2*(d-T)/p
            if cap<0: continue
            for ia in range(13):
                a=int(ia*cap*D/12)
                ul=max(0,int(2*(F(a,D)-1-M0/2+2*T)*D)) if M0<=F(3,4) or F(a,D)<=high else 0
                if ul>a:continue
                for iu in range(5):
                    u=ul+(a-ul)*iu//4;box=(m,m,a,a,w,w,u,u)
                    if prune(box):continue
                    rows0=matrix(box)
                    if rows0 is None:continue
                    mat,rhs=rows0
                    z=linprog(trans.OBJECTIVE,A_ub=np.array(mat,dtype=float),b_ub=np.array(rhs,dtype=float),
                              bounds=[(0,x) for x in trans.LIMITS],method='highs',options={"threads":1})
                    counts[0]+=1
                    if not z.success:continue
                    counts[1]+=1
                    score=float(d+p*high)-z.fun/7
                    if score>best[0]:
                        best=(score,tuple(map(str,(M0,F(a,D),p,F(u,D)))))
                    if score>float(T)+.00001:
                        print('CANDIDATE OBSTRUCTION',best,'counts',counts,flush=True)
                        args.output.write_text(json.dumps(dict(best=best,counts=counts,scope='floating diagnostic'))+'\n')
                        return
        print('DIAGNOSTIC',best,'counts',counts,flush=True)
        args.output.write_text(json.dumps(dict(best=best,counts=counts,scope='floating diagnostic'))+'\n')
        return

    if args.point:
        import sympy
        m0,a0,w0,u0=args.point
        grid=[m0*D,a0*D,w0*W,u0*D]
        assert all(z.denominator==1 for z in grid)
        m,a,w,u=map(int,grid)
        box=(m,m,a,a,w,w,u,u)
        mat,rhs=matrix(box)
        solve=linprog(trans.OBJECTIVE,A_ub=np.array(mat,dtype=float),b_ub=np.array(rhs,dtype=float),
                      bounds=[(0,s) for s in trans.LIMITS],method='highs',options={"threads":1})
        assert solve.success,solve.message
        val=np.array(solve.x); pos=[i for i,z in enumerate(val) if z>1.e-9]
        candidates=[([row[i] for i in pos],y) for row,y in zip(mat,rhs)
                    if abs(np.dot(np.array(row,float),val)-float(y))<1.e-8]
        for j in pos:
            if abs(val[j]-trans.LIMITS[j])<1.e-8:
                candidates.append(([int(i==j) for i in pos], trans.LIMITS[j]))
        M0=sympy.Matrix([row for row,y in candidates])
        pivot=M0.T.rref()[1]
        assert len(pivot)==len(pos), (pivot,pos)
        sol=M0[list(pivot),:].inv()*sympy.Matrix([candidates[i][1] for i in pivot])
        v=[F(0)]*23
        for i,y in zip(pos,sol):
            v[i]=F(int(y.p),int(y.q))
        assert all(0<=x<=limit for x,limit in zip(v,trans.LIMITS))
        for i,(row,upper) in enumerate(zip(mat,rhs)):
            assert sum(x*z for x,z in zip(v,row))<=upper,(i,upper)
        score=1-m0/2+w0*(3*m0/2-1)-sum(v[5:14])/7
        rec=dict(source=PIN,point=list(map(str,args.point)),rooted=args.rooted,
                 rows=len(rhs),feasible=list(map(str,v)),score=str(score),numeric_score=float(score))
        print(rec,flush=True)
        args.output.write_text(json.dumps(rec,indent=2)+'\n')
        return

    def visit(box,rec=None,depth=0):
        result['nodes']+=1
        if args.resume and rec is not None:
            if rec[0] in ('basic','dual','ray'):
                result['elementary' if rec[0]=='basic' else 'duals']+=1
                return rec
            if rec[0]=='split':
                axis=rec[1];k=2*axis;mid=(box[k]+box[k+1])//2
                assert box[k]<mid<box[k+1]
                low=list(box);high=list(box);low[k+1]=high[k]=mid
                return ['split',axis,visit(tuple(low),rec[2],depth+1),visit(tuple(high),rec[3],depth+1)]
            assert rec[0]=='open'
        result['new_nodes']+=1
        if not args.search and rec[0]=='open':
            raise AssertionError(('unresolved proof leaf',box))
        if args.search and result['new_nodes']>args.max_nodes:
            result['open']+=1;return ['open']
        basic=prune(box)
        if not basic and (args.search or rec[0] in ('basic','dual','ray')):
            sys0=matrix(box)
            if sys0 is None:
                basic=True
        if basic:
            assert args.search or rec[0]=='basic'
            result['elementary']+=1;return ['basic']
        if not args.search and rec[0]=='ray':
            assert ray(*sys0,rec[1]),box
            result['duals']+=1;return rec
        if args.search or rec[0]=='dual':
            m,n,a,b,w,v,ul,ur=box
            multi,slack=discover(*sys0,objective(m,n)) if args.search else (rec[1],False)
            if multi is not None and certified(*sys0,multi,m,n,v):
                result['duals']+=1;return ['dual',multi]
            assert args.search,box
            if args.farkas and slack:
                direction,_=discover(*sys0,[0]*23)
                if direction is not None and ray(*sys0,direction):
                    result['duals']+=1;return ['ray',direction]
        if args.search:
            pairs=list(zip(box[::2],box[1::2]))
            widths=[(F(r-l,scale),i) for i,((l,r),scale) in enumerate(zip(pairs,(D,D,W,D))) if r-l>=2]
            if not widths or depth>=args.max_depth:
                result['open']+=1;return ['open']
            axis=max(widths)[1]
        else:
            assert rec[0]=='split'
            axis=rec[1]
        k=2*axis
        mid=(box[k]+box[k+1])//2
        assert box[k]<mid<box[k+1]
        low=list(box);high=list(box)
        low[k+1]=high[k]=mid
        x=visit(tuple(low),None if args.search else rec[2],depth+1)
        y=visit(tuple(high),None if args.search else rec[3],depth+1)
        return ['split',axis,x,y]

    if last<=7500:
        cap=1+3*F(N,2*D)-3*T
    else:
        cap=max(3*x-2+2*(1-x/2-T)/F(5,16) for x in (F(M,D),F(N,D)))
    top=-(-cap.numerator*D//cap.denominator)
    all_tree=[]
    domains=[(0,W//4,top),(W//4,5*W//16,top)]
    if args.narrow:
        m,n=F(M,D),F(N,D)
        assert F(3,4)<m<n<=1
        wlo=(4*m-3)/(4*(3*m-2))
        whi=min(F(5,16),(3*m-2)/(16*m-12))
        ceil=lambda z:-(-z.numerator//z.denominator)
        domains=[(int(wlo*W),W//4,min(top,ceil((1-m)*D))),
                 (W//4,ceil(whi*W),min(top,ceil((1-m)*(7*n-5)/(3*n-2)*D)))]
    for i,(lo,hi,local_top) in enumerate(domains):
        seed=tree[i] if not args.search or args.resume else None
        all_tree.append(visit((M,N,0,local_top,lo,hi,0,local_top),seed))
    if args.search:
        record=dict(source=PIN,slab=args.slab,target=str(T),tree=all_tree,stats=result,
                    rooted=args.rooted,affine_cost=args.affine_cost,narrow=args.narrow)
        args.output.write_text(json.dumps(record,separators=(',',':'))+'\n')
    print({**result,'seconds':round(time.monotonic()-tic,2)},flush=True)


if __name__=='__main__':
    main()
