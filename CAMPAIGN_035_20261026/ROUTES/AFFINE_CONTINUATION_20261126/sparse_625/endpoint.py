"""Discover or verify a normalized all-delta endpoint proof for the sparse branch."""
import argparse
from fractions import Fraction as F
from pathlib import Path
import gzip
import json
import os
import pickle
import sys
import time
import warnings
from functools import lru_cache

for n in ('OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'):
    os.environ[n]='1'
sys.dont_write_bytecode=True


def run(shared=None):
    ap=argparse.ArgumentParser()
    ap.add_argument('experiments',type=Path);ap.add_argument('file',type=Path)
    ap.add_argument('--search',action='store_true');ap.add_argument('--fixed-cache',type=Path)
    ap.add_argument('--eps-inv',type=int,default=100)
    ap.add_argument('--band',type=F,nargs=2,metavar=('M_LOW','M_HIGH'),
                    help='exact closed physical interval, with strictly positive epsilon floor')
    ap.add_argument('--small',action='store_true')
    ap.add_argument('--small-cache',type=Path)
    ap.add_argument('--physical',action='store_true')
    ap.add_argument('--coupled',action='store_true')
    ap.add_argument('--joint',action='store_true')
    ap.add_argument('--flags-cache',type=Path)
    ap.add_argument('--resume',type=Path)
    ap.add_argument('--grid4',type=int,default=0,help='also bisect M on a 2**bits grid in a bounded slab')
    ap.add_argument('--density-axis',action='store_true',help='split physical w directly on bounded slabs')
    ap.add_argument('--density-point',type=F,help='at an exact point use this physical w')
    ap.add_argument('--total-prices',action='store_true')
    ap.add_argument('--relative',action='store_true')
    ap.add_argument('--balanced',action='store_true',help='center the near-deterministic counts, bound rare cells and equilibrate priced LPs')
    ap.add_argument('--kernel-zero',action='store_true',help='use the weakened minimum-kernel zero-high prices')
    ap.add_argument('--kernel-cache',type=Path)
    ap.add_argument('--kernel-all',action='store_true')
    ap.add_argument('--rich-cache',type=Path)
    ap.add_argument('--corner',action='store_true',help='apply the separately verified joint corner comparison')
    ap.add_argument('--rare-corner',action='store_true',help='apply the signed rare-high comparison for w<=1/36')
    ap.add_argument('--rare-frontier',action='store_true',help='use the larger piecewise low-density/line-gap frontiers')
    ap.add_argument('--charts-cache',type=Path)
    ap.add_argument('--limit',type=int,default=20000)
    ap.add_argument('--point',type=F,nargs=3,help='diagnostic alpha,u,z')
    ap.add_argument('--at-M',type=F,help='at a point, price every row at this exact physical coefficient')
    ap.add_argument('--witness',action='store_true',help='extract and check an exact feasible primal point')
    args=ap.parse_args()
    assert __debug__ and args.eps_inv>=3 and (args.search or not args.fixed_cache)
    assert not args.grid4 or (args.band and 1<=args.grid4<=12)
    assert not args.density_axis or args.band
    assert args.density_point is None or (args.point and args.band and args.at_M)
    sys.path.insert(0,str(args.experiments.resolve()))
    import numpy as np
    from scipy.optimize import linprog, OptimizeWarning
    warnings.filterwarnings('ignore',category=OptimizeWarning,message='Unrecognized options')
    import r27_sparse_marked_line as marked
    from endpoint_model import GRID, Slopes, matrix
    source=(shared[0] if shared is not None else
            pickle.loads(args.fixed_cache.read_bytes()).source if args.fixed_cache else marked.Profiles())
    small=None
    if args.small:
        import r28_flat_small_prices as extra_prices
        if shared is not None:small=shared[1];assert small is not None
        elif args.small_cache and args.search and args.small_cache.is_file():
            small=pickle.loads(args.small_cache.read_bytes())
        else:
            small=extra_prices.source_tables()
            if args.search and args.small_cache:
                args.small_cache.write_bytes(pickle.dumps(small))
    eps=F(1,args.eps_inv);emin=F(0)
    if args.band:
        ml,mr=args.band
        assert F(7,10)<=ml<mr<1
        eps,emin=1-ml,1-mr
    if args.at_M is not None:
        assert args.point and args.band and ml<=args.at_M<=mr
        eps=emin=1-args.at_M
    inv=1/eps
    flags=None
    if args.physical:
        from flag_bank import build
        if shared is not None:flags=shared[2];assert flags is not None
        elif args.search and args.flags_cache and args.flags_cache.is_file():
            flags=pickle.loads(args.flags_cache.read_bytes())
        else:
            flags=build()
            if args.search and args.flags_cache:args.flags_cache.write_bytes(pickle.dumps(flags))
    total=None
    if args.total_prices:
        import total_line_prices as totalcmp
        assert args.physical and args.coupled and args.band
        if shared is not None and len(shared)>3 and shared[3] is not None:total=shared[3]
        else:
            if args.search and args.charts_cache and args.charts_cache.is_file():
                charts=pickle.loads(args.charts_cache.read_bytes())
            else:
                _,_,charts=marked.types_and_charts()
            prices_file=Path(__file__).with_name('exception_maxline_duals.json.gz')
            total=totalcmp.prices(charts,flags[1],json.loads(gzip.decompress(prices_file.read_bytes())))
    Slopes.line.cache_clear()
    Slopes.relative.cache_clear()
    assert not args.relative or (args.band and args.coupled and args.physical)
    kdata=None
    if args.kernel_zero:
        assert flags is not None
        if shared is not None and len(shared)>4 and shared[4] is not None:kdata=shared[4]
        elif args.search and args.kernel_cache and args.kernel_cache.is_file():kdata=pickle.loads(args.kernel_cache.read_bytes())
        else:
            import kernel_reuse
            _,idx,charts=marked.types_and_charts()
            kdata=kernel_reuse.build(charts,idx,flags[0])
            if args.search and args.kernel_cache:args.kernel_cache.write_bytes(pickle.dumps(kdata))
    rich=None
    if args.kernel_all:
        assert args.kernel_zero and args.band and ml>=F(3,4) and mr<=F(177,200)
        if shared is not None and len(shared)>5 and shared[5] is not None:rich=shared[5]
        elif args.search and args.rich_cache and args.rich_cache.exists():rich=pickle.loads(args.rich_cache.read_bytes())
        else:
            import kernel_rich
            _,idx,charts=marked.types_and_charts()
            rich=kernel_rich.build(charts,idx,flags[0])
            if args.search and args.rich_cache:args.rich_cache.write_bytes(pickle.dumps(rich))
    slopes=Slopes(source,inv,small,1/emin if emin else None,flags,total,args.relative,kdata,rich)
    mg=2**args.grid4 if args.grid4 else 0
    @lru_cache(12)
    def piece(left,right):
        if left==0 and right==mg:return slopes,eps,emin
        ee=1-(ml+(mr-ml)*F(left,mg))
        el=1-(ml+(mr-ml)*F(right,mg))
        # Keep the original source arrays and a bounded number of
        # derived slope tables. The shared value cache must not pin
        # every table after LRU eviction.
        Slopes.line.cache_clear()
        Slopes.relative.cache_clear()
        return Slopes(source,1/ee,small,1/el,flags,total,args.relative,kdata,rich),ee,el
    def local(box):
        ss,ee,el=piece(*box[6:]) if mg and len(box)==8 else (slopes,eps,emin)
        density=(tuple(F(x,2**18) for x in box[4:6]) if args.density_axis else None)
        if args.density_point is not None:density=(args.density_point,args.density_point)
        return matrix(ss,box[:6],ee,el,args.coupled,args.joint,density,args.balanced)
    c=[0]*5+[1]*9+[0]*9
    for j in range(3):c[14+j]=F(21,8)*(j-1)
    def certify(mat,rec):
        rows,rhs,bounds,base,alt=mat
        k,values=rec
        assert k in ('dual','ray','alt')
        cost,target=(alt if k=='alt' else (c,7*base))
        ws={int(j):F(t) for j,t in values.items()}
        assert all(0<=j<len(rows) and t>=0 for j,t in ws.items())
        low=-sum(t*rhs[j] for j,t in ws.items())
        for i,ub in enumerate(bounds):
            d=(cost[i] if k!='ray' else 0)+sum(t*rows[j][i] for j,t in ws.items())
            low+=min(0,d)*ub
        return low>=target if k!='ray' else low>0
    def discover(mat):
        rows,rhs,bounds,base,alt=mat
        r=np.array(rows,float);b=np.array(rhs,float);bounds=[(0,float(t)) for t in bounds]
        cp=np.array(c,float)
        if args.joint:
            # One hinge slack is sufficient for discovery. Its numerical
            # value is not evidence: only an exact residual check returns.
            ub=np.array([v for _,v in bounds])
            if args.balanced:
                factors=np.maximum(np.max(np.abs(r*ub),axis=1),np.abs(b))
                factors[factors==0]=1
                rr=np.column_stack((r*ub/factors[:,None],-np.ones(len(rhs))))
                bb=b/factors
                xb=[(0,1)]*23
                conversion=ub
            else:
                factors=np.ones(len(rhs));rr=np.column_stack((r,-np.ones(len(rhs))))
                bb=b;xb=bounds;conversion=np.ones(23)
            attempts=[(cp,1000)]
            for nth,(prices,penalty) in enumerate(attempts):
                result=linprog([*(prices*conversion),penalty],A_ub=rr,b_ub=bb,bounds=xb+[(0,None)],
                               method='highs',options={'threads':1})
                if not result.success:continue
                zf=np.maximum(0,-result.ineqlin.marginals)/factors
                gr=zf@r;off=float(-zf@b);ub=np.array([v for _,v in bounds])
                zz=None
                targets=[('dual',cp,float(7*base)),('ray',np.zeros(23),0.)]
                if alt:targets.append(('alt',np.array(alt[0],float),float(alt[1])))
                for k,vec,threshold in targets:
                    if off+np.minimum(0,gr+vec)@ub < threshold-1.e-8:
                        continue
                    if zz is None:
                        zz={str(i):str(F(float(x)).limit_denominator(10**6))
                            for i,x in enumerate(zf) if x>1.e-10}
                    test=[k,zz]
                    if certify(mat,test):return test
                if nth==0:
                    if result.x[-1]>=1.e-10:attempts.append((np.zeros(23),1))
                    elif alt:attempts.append((np.array(alt[0],float),1000))
            return None
        ans=linprog(cp,A_ub=r,b_ub=b,bounds=bounds,method='highs',options={'threads':1})
        if ans.success:
            k='dual'
        elif ans.status==2:
            k='ray'
            length=len(rhs)
            ans=linprog([0]*23+[1]*length,A_ub=np.column_stack((r,-np.eye(length))),
                        b_ub=b,bounds=bounds+[(0,None)]*length,method='highs',options={'threads':1})
        else:
            return None
        if not ans.success:return None
        rec=[k,{str(i):str(F(max(0,-float(x))).limit_denominator(10**6))
                for i,x in enumerate(ans.ineqlin.marginals) if x< -1.e-10}]
        if certify(mat,rec):return rec
        if alt is not None and k=='dual':
            an=linprog(np.asarray(alt[0],float),A_ub=r,b_ub=b,bounds=bounds,method='highs',options={'threads':1})
            if an.success:
                rr=['alt',{str(i):str(F(max(0,-float(x))).limit_denominator(10**6))
                           for i,x in enumerate(an.ineqlin.marginals) if x< -1.e-10}]
                if certify(mat,rr):return rr
        return None
    cap=F(1,2) if inv<=8 else inv/(4*(inv-4))
    if emin:cap=min(cap,1/(16*emin))
    ceil=lambda x:-(-x.numerator//x.denominator)
    top=ceil(GRID*cap)
    # The negative endpoint is the floor of -GRID/(4(1-3 epsilon)).
    bottom=-GRID if inv<=4 else (-GRID*inv)//(4*(inv-3))
    if emin:bottom=max(bottom,(-GRID)//(4*emin))
    acap=F(2)
    if emin:
        mr=1-emin
        if mr<=F(3,4):acap=min(acap,F(5,8)/emin-F(3,2))
        elif 1-eps>=F(3,4):acap=min(acap,(7*mr-5)/(3*mr-2))
    atop=ceil(GRID*acap)
    roots=[(0,min(GRID,atop),0,min(GRID,atop),bottom,0),(0,atop,0,atop,0,top)]
    if args.density_axis:
        wg=2**18
        flo=F(0);fhi=F(5,16)
        if ml>F(3,4):
            flo=(4*ml-3)/(4*(3*ml-2))
            fhi=min(fhi,(3*ml-2)/(16*ml-12))
        roots=[(*roots[0][:4],int(flo*wg),wg//4),(*roots[1][:4],wg//4,ceil(fhi*wg))]
    if args.point:
        a,u,z=(F(x)*GRID for x in args.point)
        assert all(v.denominator==1 for v in (a,u,z))
        box=(int(a),int(a),int(u),int(u),int(z),int(z))
        mat=local(box)
        if mat is None: print('excluded');return
        rows,rhs,cap,base,alt=mat;print('normalized local',slopes.line(*box[:4]))
        sol=linprog(c,A_ub=np.array(rows,float),b_ub=np.array(rhs,float),
                    bounds=[(0,float(x)) for x in cap],method='highs',options={'threads':1})
        print('best gain',float(base)-sol.fun/7 if sol.success else sol.message)
        if sol.success and args.witness:
            import sympy
            vals=sol.x;positive=[i for i,y in enumerate(vals) if y>1.e-9]
            tight=[([F(row[i]) for i in positive],F(y)) for row,y in zip(rows,rhs)
                   if abs(float(y)-np.array(row,float)@vals)<1.e-8]
            tight.extend(([F(int(j==k)) for j in positive],F(cap[k])) for k in positive
                         if abs(vals[k]-float(cap[k]))<1.e-8)
            mat0=sympy.Matrix([r for r,y in tight]);piv=mat0.T.rref()[1]
            assert len(piv)==len(positive),(piv,positive)
            vec=mat0[list(piv),:].inv()*sympy.Matrix([tight[i][1] for i in piv])
            x=[F(0)]*23
            for j,vv in zip(positive,vec):x[j]=F(int(vv.p),int(vv.q))
            assert all(0<=l<=u for l,u in zip(x,cap))
            for i,(co,y) in enumerate(zip(rows,rhs)):
                assert sum(v*k for v,k in zip(x,co))<=y,i
            diff=base-sum(v*k for v,k in zip(x,c))/7
            rec=dict(target='5/8',point=list(map(str,args.point)),physical=str(args.at_M),
                     gap_above_target=str(diff),actual_signed_score=str(F(5,8)+eps*diff),
                     feasible_vector=list(map(str,x)),row_count=len(rows),small=args.small,
                     physical_flags=args.physical,coupled=args.coupled)
            print('exact signed score',rec['actual_signed_score'],flush=True)
            args.file.write_text(json.dumps(rec,indent=2)+'\n')
        return
    if not args.search or args.resume:
        assert not args.resume or args.search
        saved=json.loads(gzip.decompress((args.resume if args.resume else args.file).read_bytes()))
        assert saved['eps_inv']==args.eps_inv and saved['grid']==GRID and saved.get('small',False)==args.small
        assert saved.get('band')==([str(x) for x in args.band] if args.band else None)
        assert saved.get('physical',False)==args.physical
        assert saved.get('coupled',False)==args.coupled
        assert saved.get('joint',False)==args.joint
        assert saved.get('grid4',0)==args.grid4
        assert saved.get('density_axis',False)==args.density_axis
        assert saved.get('total_prices',False)==args.total_prices
        assert saved.get('relative',False)==args.relative
        assert saved.get('balanced',False)==args.balanced
        assert saved.get('kernel_zero',False)==args.kernel_zero
        assert saved.get('kernel_all',False)==args.kernel_all
    state=dict(nodes=0,basic=0,duals=0,rays=0,open=0,depth=0,new=0)
    if args.corner:state['corner']=0
    if args.rare_corner or args.rare_frontier:state['rare']=0
    def covered_rare(box):
        if not((args.rare_corner or args.rare_frontier) and args.density_axis and args.band and args.coupled):return False
        import rare_corner
        lo=ml+(mr-ml)*F(box[6],mg) if mg else ml
        hi=ml+(mr-ml)*F(box[7],mg) if mg else mr
        wh=F(box[5],2**18)
        if args.rare_frontier:
            gap=max(0,1-F(box[0],GRID))*(1-lo)
            return F(3,4)<=lo<=hi<=F(4,5) and any(gap<=g and wh<=w for g,w,_ in rare_corner.FRONTIER)
        return lo>=F(3,4) and wh<=rare_corner.W0
    def covered_corner(box):
        if not(args.corner and args.density_axis and args.band and args.coupled):return False
        import corner
        lo,hi=(ml+(mr-ml)*F(box[6],mg),ml+(mr-ml)*F(box[7],mg)) if mg else (ml,mr)
        return (corner.M0<=lo<=hi<=corner.M1 and
                F(box[1],GRID)*(1-lo)<=corner.AD and F(box[5],2**18)<=corner.WCAP)
    def go(box,tree,depth):
        state['nodes']+=1;state['depth']=max(depth,state['depth'])
        if args.resume and tree is not None:
            kind=tree[0]
            if kind=='corner':
                assert covered_corner(box);state['corner']+=1;return tree
            if kind=='rare':
                assert covered_rare(box);state['rare']+=1;return tree
            if kind in ('basic','dual','alt','ray'):
                state[{'basic':'basic','dual':'duals','alt':'duals','ray':'rays'}[kind]]+=1
                return tree
            if kind=='split':
                axis=tree[1];k=axis*2;mid=(box[k]+box[k+1])//2
                assert box[k]<mid<box[k+1]
                l=list(box);r=list(box);l[k+1]=r[k]=mid
                return ['split',axis,go(tuple(l),tree[2],depth+1),go(tuple(r),tree[3],depth+1)]
            assert kind=='open'
        state['new']+=1
        if ((args.search and covered_corner(box)) or (not args.search and tree[0]=='corner')):
            assert covered_corner(box)
            state['corner']+=1;return ['corner']
        if ((args.search and covered_rare(box)) or (not args.search and tree[0]=='rare')):
            assert covered_rare(box)
            state['rare']+=1;return ['rare']
        if args.search and state['new']>args.limit:
            state['open']+=1;return ['open']
        if not args.search and tree[0]=='open':raise ValueError(('open',box))
        mat=local(box)
        if mat is None:
            assert args.search or tree[0]=='basic';state['basic']+=1;return ['basic']
        if not args.search and tree[0] in ('dual','alt','ray'):
            assert certify(mat,tree),(box,tree);state['rays' if tree[0]=='ray' else 'duals']+=1
            return tree
        if args.search:
            rec=discover(mat)
            if rec:
                state['rays' if rec[0]=='ray' else 'duals']+=1;return rec
            wd=F(4*GRID,2**18)/((eps+emin)/2) if args.density_axis else 4
            widths=[(weight*(box[i+1]-box[i]),i//2) for i,weight in ((0,1),(2,1),(4,wd)) if box[i+1]-box[i]>=2]
            if mg and box[7]-box[6]>=2:
                step=(mr-ml)*F(box[7]-box[6],mg)
                ecenter=1-ml-(mr-ml)*F(box[7]+box[6],2*mg)
                widths.append((GRID*step/(2*ecenter**2),3))
            if not widths:
                state['open']+=1
                if state['open']<=2:print('unresolved box',box,flush=True)
                return ['open']
            axis=max(widths)[1]
        else:
            assert tree[0]=='split';axis=tree[1]
        k=axis*2;mid=(box[k]+box[k+1])//2;assert box[k]<mid<box[k+1]
        l=list(box);r=list(box);l[k+1]=r[k]=mid
        return ['split',axis,go(tuple(l),None if args.search else tree[2],depth+1),
                go(tuple(r),None if args.search else tree[3],depth+1)]
    started=time.monotonic()
    if mg:roots=[(*root,0,mg) for root in roots]
    trees=[go(box,saved['tree'][i] if not args.search or args.resume else None,0) for i,box in enumerate(roots)]
    if args.search:
        data=dict(eps_inv=args.eps_inv,grid=GRID,tree=trees,state=state,small=args.small,
                  band=[str(x) for x in args.band] if args.band else None,
                  physical=args.physical,coupled=args.coupled,joint=args.joint,grid4=args.grid4,
                  density_axis=args.density_axis,total_prices=args.total_prices,relative=args.relative,
                  balanced=args.balanced,kernel_zero=args.kernel_zero,corner=args.corner,
                  kernel_all=args.kernel_all,rare_corner=args.rare_corner,rare_frontier=args.rare_frontier)
        args.file.write_bytes(gzip.compress(json.dumps(data,separators=(',',':')).encode(),mtime=0))
    print(state,'seconds',round(time.monotonic()-started,2),flush=True)


if __name__=='__main__':run()
