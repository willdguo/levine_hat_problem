"""Serial repair at fixed root or true closed subboxes; full exact pricing after proposals."""
import argparse
from fractions import Fraction as F
from pathlib import Path
import gzip,json,sys,os,time,warnings
sys.dont_write_bytecode=True
import scope as s
m=s.m

def main(args):
    s.initialize(args.work)
    from scipy import optimize
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    previous=optimize.linprog
    def single(*a,**kw):
        o=dict(kw.pop('options',{}) or {});o['threads']=1
        return previous(*a,options=o,**kw)
    optimize.linprog=single
    warnings.filterwarnings('ignore',message='Unrecognized options detected.*')
    sys.path.insert(0,str(s.CONT/'far/middle_stronger'))
    import separable, master_prices
    sys.path.insert(0,str(s.CONT/'far/upper_delegated'))
    import working_lp
    roots=set(int(x) for x in args.indices.split(','))
    assert roots<=set(s.ids)
    rows=s.records();s.snap(rows)
    donors=[]
    for loc,glob,root,limited in [(s.WINGS/'near','*.json',s.WINGS/'near',True),(s.WEST/'receipts','*.json',s.WEST,False),
          (s.SRC/'receipts','*.json',s.SRC,False),(s.HERE/'near','*.json',s.HERE,True),(s.HERE/'receipts','*.json',s.HERE,True)]:
        for f in loc.glob(glob):
            h=json.loads(f.read_bytes())
            if not h.get('dual') or (limited and h.get('index') not in s.ids) or h.get('mode') not in (40,41):continue
            donors.append((h['index'],h['mode'],*s.coordinates(h),root/h['dual'],h['dual_sha'],h.get('denominator',2**22)))
    trace=s.HERE/'compact_trace';trace.mkdir(exist_ok=True)
    def attempt(i,l,r,p,q,depth):
        k=m.leaves[i]['key'];mode,width=m.parameters(m.leaves[i]);safe,typ=m.analytic(l,p,q)
        if safe<=m.T:s.publish(rows,i,l,r,p,q,typ,mode,width,safe);return True
        for density in (F(17,4)-F(l,10000)-4*m.T,F(1,2)+4*(m.T-F(313,500))):
            if p<density<q:
                a=attempt(i,l,r,p,density,depth);b=attempt(i,l,r,density,q,depth);return a and b
        tag=m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q),mode,width,args.kind,args.rounds,args.seconds]))[:25];fn=trace/(tag+'.json')
        if not fn.is_file():
            print('BUILD',i,l,r,p,q,flush=True)
            parents={};mat=s.matrix(i,l,r,p,q,args.kind,mode,width,parents)
            candidate=[m.prior(i)]
            prefix=sorted((v for v in donors if v[1]==mode),key=lambda w:(abs(float(p+q-w[4]-w[5]))+abs(l+r-w[2]-w[3])/10000,w[0]!=i))
            for _,_,_,_,_,_,path,chk,den in prefix[:4]:
                data=path.read_bytes();assert m.admin.sha(data)==chk
                c=json.loads(gzip.decompress(data))
                if den!=2**22:c=[[[j,round(F(a*2**22,den))] for j,a in v] for v in c]
                candidate.append(c)
            seeds=[];best=None;errors=[];info=[];stage='unchanged'
            def take(v,c,d=2**22):
                nonlocal best
                assert s.hp.price(mat,c,d)==v
                if best is None or v<best[0]:best=(v,c,d)
                return v<=m.T
            for raw in candidate:
                gs=[[j,z] for j,z in raw[0] if j<len(mat[0])]
                vs=[[j,z] for j,z in raw[1] if j<mat[0].shape[1]-1]
                cs=[[j,z] for j,z in raw[-1] if j<len(mat[4][1])]
                loc=[[[j,z] for j,z in v if j<len(block)] for v,block in zip(raw[2:-1],mat[2])] if len(raw)==len(mat[2])+3 else [[] for _ in mat[2]]
                seed=[gs,vs,*loc,cs];seeds.append(seed)
                val=m.base.certify(mat,seed)
                if take(val,seed):break
                standardized,v,_=separable.search(mat,seed,m.T);seeds.append(v)
                if take(standardized,v):stage='separable';break
            if best[0]>m.T:
                stage='master'
                out=master_prices.search(mat,best[1],m.T,rounds=args.master,radius=.004)
                if out is not None:
                    v,cc,_=out;seeds.append(cc);take(v,cc)
            if best[0]>m.T:
                stage='working'
                print('WORKING',i,l,r,p,q,'initial',float(best[0]),flush=True)
                sol,info=working_lp.search(mat,seeds,s.hp,m.T,rounds=args.rounds,seconds=args.seconds)
                if sol is not None:take(*sol)
            u,c,d=best
            if u<=m.T:
                method=args.kind
                for pk,pm in parents.items():
                    if pk==args.kind:continue
                    x=[[[j,v] for j,v in c[0] if j<len(pm[0])],c[1],
                        *[[[j,v] for j,v in cp if j<len(b)] for cp,b in zip(c[2:-1],pm[2])],
                        [[j,v] for j,v in c[-1] if j<len(pm[4][1])]]
                    nu=s.hp.price(pm,x,d)
                    if nu<=m.T:method=pk;c=x;u=nu;break
                s.publish(rows,i,l,r,p,q,method,mode,width,u,c,d)
                h=rows[-1][1];donors.insert(0,(i,mode,l,r,p,q,s.HERE/h['dual'],h['dual_sha'],d));s.snap(rows)
            elif u<m.OLD:
                data=gzip.compress(m.admin.jsonbytes(c),mtime=0);h=m.admin.sha(data);b=s.HERE/'near'/(h+'.dual.json.gz');m.admin.atomic(b,data)
                rec=dict(index=i,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,method=args.kind,target=str(m.T),upper=str(u),
                         identity=s.identity,dual=b.relative_to(s.HERE).as_posix(),dual_sha=h,denominator=d,accepted=False)
                m.admin.atomic(s.HERE/'near'/(tag+'.json'),m.admin.jsonbytes(rec));donors.insert(0,(i,mode,l,r,p,q,b,h,d))
            m.admin.atomic(fn,m.admin.jsonbytes(dict(index=i,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,kind=args.kind,
                stage=stage,upper=str(u),denominator=d,accepted=u<=m.T,diagnostics=info,depth=depth,identity=s.identity)))
            print('PASS' if u<=m.T else 'OPEN',i,l,r,p,q,'full',u,stage,flush=True)
            if u<=m.T:return True
        if depth>=args.depth:return False
        if depth%2==0 and r-l>1:
            mid=(l+r)//2;subs=[(l,mid,p,q),(mid,r,p,q)]
        else:
            mid=(p+q)/2;subs=[(l,r,p,mid),(l,r,mid,q)]
        ans=[attempt(i,*z,depth+1) for z in subs]
        return all(ans)
    for i in sorted(roots):
        for box in m.missing(*m.rect(m.leaves[i]),[s.coordinates(h) for _,h in rows]):
            attempt(i,*box,0)
    st=s.snap(rows);print('TERMINAL',st['covered'],st['open_indices'],flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);ap.add_argument('--indices',required=True)
    ap.add_argument('--kind',default='common-window');ap.add_argument('--rounds',type=int,default=8);ap.add_argument('--seconds',type=int,default=50)
    ap.add_argument('--master',type=int,default=6);ap.add_argument('--depth',type=int,default=0)
    main(ap.parse_args())
