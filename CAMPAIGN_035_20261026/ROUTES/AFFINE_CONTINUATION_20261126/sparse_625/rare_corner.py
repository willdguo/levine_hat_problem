"""Exact common-price test near M=3/4, A=U=1-M on the sparse upper wing."""
import argparse
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import json
import os
import pickle
import sys

for n in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS'):
    os.environ[n]='1'
sys.dont_write_bytecode=True
G0=F(1,4)
W0=F(1,36)
FRONTIER=(
    (F(1,4),F(1,8),(F(1,2),F(-1,16),F(-35,32))),
    (F(1,16),F(1,5),(F(1,2),F(0),F(51,256))),
    (F(1,32),F(1,4),(F(1,2),F(0),F(51,256))),
)


def feasible(points):
    # In the finite two-player game with three column moves an optimal
    # mixed row strategy needs at most three support points. Successes
    # below are certified directly as explicit convex combinations.
    pts=list(set(points))
    for a in pts:
        if min(a)>=0:return True
    pts=[a for a in pts if not any(b!=a and all(x>=y for x,y in zip(b,a)) for b in pts)]
    for a,b in combinations(pts,2):
        lo,hi=F(0),F(1);bad=False
        for x,y in zip(a,b):
            if x>y:lo=max(lo,-y/(x-y))
            elif x<y:hi=min(hi,y/(y-x))
            elif y<0:bad=True
        if not bad and lo<=hi:return True
    for a,b,c in combinations(pts,3):
        hs=[(F(-1),F(0),F(0)),(F(0),F(-1),F(0)),(F(1),F(1),F(1))]
        hs.extend((z-x,z-y,z) for x,y,z in zip(a,b,c))
        for (l,m,q),(h,k,t) in combinations(hs,2):
            den=l*k-h*m
            if den:
                x,y=(q*k-t*m)/den,(l*t-h*q)/den
                if all(u*x+v*y<=rhs for u,v,rhs in hs):return True
    return False


def vertices(plane,j,cut,g0,w0,physical_cap=None):
    c,m,a,u=plane
    bias=c+(3*m+a+u)/4-F(j,8)
    if bias<0:return None
    # gamma=1-M-A; eta=(M-3/4)/gamma; v=(A-U)/gamma.
    x=(bias/g0 if physical_cap is None else 0)-a-u-cut
    e=m-(F(3*j,2)-2)-a-u
    if physical_cap is not None:e+=bias/(physical_cap-F(3,4))
    return x,x-u,x+e*w0/(1-4*w0)


def verify(old,zero,rich,g0,w0,details=False,targets=(F(1,4),F(-2),F(-2)),physical_cap=None,optimize=False):
    import r27_sparse_marked_line as marked
    assert 0<g0<=F(1,4) and 0<w0<=F(1,4)
    infinite=w0==F(1,4)
    if infinite:assert physical_cap and F(3,4)<physical_cap<=F(177,200)
    else:
        implied=F(3,4)+g0*w0/(1-4*w0)
        assert min(implied,physical_cap or implied)<=F(177,200)
    zero_ids,zb,zu=zero
    rich_ids,rb,ru,trials=rich
    results={};miss=[]
    targets=list(targets)
    def allvertices(planes,j):
        if not infinite:
            return [([v for l in planes for cap in ([None,physical_cap] if physical_cap else [None])
                    if (v:=vertices(l,j,0,g0,w0,cap)) is not None],(1,1,1))]
        mcap=physical_cap-F(3,4);E=mcap/g0
        groups=[([],scale) for scale in ((1,1,1),(1,1,1),(0,1/E,1/E))]
        for c,m,a,u in planes:
            bias=c+(3*m+a+u)/4-F(j,8)
            if bias<0:continue
            x=-a-u;l=m-(F(3*j,2)-2)-a-u
            intercept=bias/g0+x
            groups[0][0].append((intercept,intercept-u,intercept+l*E))
            groups[1][0].append((intercept-u,intercept+l*E,intercept+l*E-u))
            # For e>=E, use s=1/e and r=s*v. The domain has vertices
            # (s,r)=(0,0),(1/E,0),(1/E,1/E). Since g*e<=mcap we
            # have I/(g*e)>=I/mcap even when e is arbitrarily large.
            slope=bias/mcap+l
            groups[2][0].append((slope,slope+x/E,slope+(x-u)/E))
        return groups
    def passes(choices,p):
        return all(feasible([tuple(x-p*s for x,s in zip(row,scale)) for row in choice]) for choice,scale in choices)
    def record(choices,j):
        if passes(choices,targets[j]):return True
        if not optimize:return False
        bot,top=-16384,int(targets[j]*256)
        assert passes(choices,F(bot,256))
        while top-bot>1:
            mid=(top+bot)//2
            if passes(choices,F(mid,256)):bot=mid
            else:top=mid
        targets[j]=F(bot,256)
        return True
    def rational(row,den):return tuple(F(int(x),den) for x in row)
    for j in range(3):
        arr,reject,bonus,pack=old.pack[j,F(1)]
        ix,flat=old.extra[j,F(1)]
        lookup={}
        for i,vec in zip(ix,flat):lookup.setdefault(int(i),[]).append(vec)
        ids=list(map(int,old.idx[j][17]))
        for rowno,i in enumerate(ids):
            if reject[i]:continue
            planes=[(F(0),)*4]
            for q,p in zip(arr[i],bonus[i]):
                p=F(int(p),marked.sparse.previous.line.MULTIPLIER_SCALE)
                c,m,a=rational(q,marked.UNIT)
                planes.append((c-p/2,m+p,a-p,F(0)))
            planes.extend((*rational(q,8),F(0))for q in pack[i])
            planes.extend(rational(q,marked.UNIT) for q in lookup.get(i,[]))
            if j==0:
                assert zero_ids[rowno]==i
                planes.extend(rational(q,zu) for q in zb[2][rowno])
            else:
                assert rich_ids[j][rowno]==i
                planes.extend(rational(q,ru) for q in rb[j,F(1)][rowno])
            pts=allvertices(planes,j)
            choices=pts
            if j==1 and i==646 and not passes(choices,targets[j]):
                choices=[]
                for c,m,a,u in trials:
                    l=(3-c,-F(1,2)-m,-a,-u)
                    for (vv,scale),(ww,_) in zip(pts,allvertices([l],j)):
                        choices.append((vv+ww,scale))
            ok=record(choices,j)
            if not ok:
                miss.append((j,i))
                if len(miss)<=4 and details:print('not covered',j,i,flush=True)
        # The omitted total support gives R >= 5/2 - (37/10-2M+A).
        # At (3/4,1/4,0) in M,A,lambda this has positive intercept.
        # D_omitted >= 3/10+j(3M/2-1)-A.
        q=(F(3,10)-j,F(3*j,2),F(-1),F(0))
        assert record(allvertices([q],j),j)
        results[j]=len(ids)-sum(1 for i in ids if reject[i])
    c0,c1,c2=targets
    margin=min(c0,(1-4*w0)*c0+4*w0*c1,(1-2*w0)*c0+2*w0*c2)
    if not optimize:assert margin>=0
    return dict(gap_cap=str(g0),density_cap=str(w0),physical_cap=str(physical_cap) if physical_cap else None,
                targets=list(map(str,targets)),payoff_margin=str(margin),counts=results,misses=miss)


def run():
    ap=argparse.ArgumentParser()
    ap.add_argument('experiments',type=Path);ap.add_argument('output',type=Path)
    ap.add_argument('--cache',action='store_true')
    ap.add_argument('--g0',type=F,default=G0);ap.add_argument('--w0',type=F,default=W0)
    ap.add_argument('--prices',type=F,nargs=3,default=[F(1,4),F(-2),F(-2)])
    ap.add_argument('--physical-cap',type=F)
    ap.add_argument('--opt-prices',action='store_true')
    ap.add_argument('--frontier',action='store_true')
    args=ap.parse_args();assert __debug__;sys.path.insert(0,str(args.experiments.resolve()))
    import r27_sparse_marked_line as marked
    if args.cache:
        load=lambda x:pickle.loads((Path('/private/tmp')/x).read_bytes())
        old=load('levine-fano-fixed-1126.pkl').source
        zero=load('levine-sparse625-weakenedk0.pkl');rich=load('levine-sparse625-rich-1126.pkl')
    else:
        import flag_bank,kernel_reuse,kernel_rich
        old=marked.Profiles();_,idx,charts=marked.types_and_charts();marks,_=flag_bank.build()
        zero=kernel_reuse.build(charts,idx,marks);rich=kernel_rich.build(charts,idx,marks)
    assert not args.opt_prices or args.cache
    if args.frontier:
        r=[]
        for g,w,p in FRONTIER:
            rec=verify(old,zero,rich,g,w,True,p,F(4,5))
            assert not rec['misses'] and F(rec['payoff_margin'])>=0
            r.append(rec)
            print('frontier',g,w,p,rec['payoff_margin'],flush=True)
    else:
        r=verify(old,zero,rich,args.g0,args.w0,True,args.prices,args.physical_cap,args.opt_prices)
        print(r['counts'],len(r['misses']),'misses',r['targets'],r['payoff_margin'],flush=True)
        if not args.cache:assert not r['misses']
    args.output.write_text(json.dumps(r,indent=2)+'\n')


if __name__=='__main__':run()
