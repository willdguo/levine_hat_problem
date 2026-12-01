"""Single-worker changed-premise scan and full LP repair on the delegated band."""
import argparse
from fractions import Fraction as F
from pathlib import Path
import os,sys,json,time,gzip
sys.dont_write_bytecode=True
import scope as s
m=s.m

def run(args):
    s.initialize(args.work)
    from scipy import optimize
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    primary=optimize.linprog
    def single(*a,**kw):
        op=dict(kw.pop('options',{}) or {});op['threads']=1
        return primary(*a,options=op,**kw)
    optimize.linprog=single
    sys.path.insert(0,str(s.CONT/'far'/'middle_stronger'))
    import separable, master_prices
    sys.path.insert(0,str(s.CONT/'far'/'upper_delegated'))
    from scipy.optimize._highspy._core import HighsBasis,HighsBasisStatus
    import numpy as np
    basis_dir=args.work/'third-west-delegated-bases';basis_dir.mkdir(exist_ok=True)
    rows=s.records();cache={};attempt=s.HERE/'attempts.jsonl';tried=set()
    if attempt.exists():
        for line in attempt.read_bytes().splitlines():
            z=json.loads(line)
            if F(z['upper'])>m.T:tried.add(tuple(z['signature']))
    def analytics():
        for i in s.ids:
            cells=[s.coordinates(h) for src,h in rows]
            for l,r,p,q in m.missing(*m.rect(m.leaves[i]),cells):
                a=min(q,F(1,2)+4*(m.T-F(313,500)));b=max(p,F(17,4)-F(l,10000)-4*m.T)
                mode,width=m.parameters(m.leaves[i])
                if p<a:
                    u,k=m.analytic(l,p,a);s.publish(rows,i,l,r,p,a,k,mode,width,u)
                if b<q:
                    u,k=m.analytic(l,b,q);s.publish(rows,i,l,r,b,q,k,mode,width,u)
    analytics()
    st=s.snap(rows);print('START',st['covered'],len(st['gaps']),st['uncovered_fraction'],flush=True)
    donors=[]
    for source,h in rows:
        if not h.get('dual'):continue
        path=(s.HERE/h['dual'] if source=='local' else s.WINGS/source/h['dual'])
        donors.append((h['index'],h.get('mode',m.parameters(m.leaves[h['index']])[0]),*s.coordinates(h),path,h['dual_sha'],h.get('denominator',2**22)))
    for f in (s.WINGS/'near').glob('*.json'):
        h=json.loads(f.read_bytes())
        if not h.get('dual') or h.get('index') not in s.ids: continue
        assert h['identity']==s.identity
        donors.append((h['index'],h['mode'],*s.coordinates(h),s.WINGS/'near'/h['dual'],h['dual_sha'],h.get('denominator',2**22)))
    near_dir=s.HERE/'near';near_dir.mkdir(exist_ok=True)
    for f in near_dir.glob('*.json'):
        h=json.loads(f.read_bytes())
        if h.get('dual'):
            donors.append((h['index'],h['mode'],*s.coordinates(h),s.HERE/h['dual'],h['dual_sha'],h.get('denominator',2**22)))
    # Neighbouring receipts are proposals only; the full current-system
    # integer check is performed again on every accepted candidate.
    for route in (s.CONT/'far/third_upper_west',s.CONT/'far/third_upper_delegated',
                  s.CONT/'western_root',s.WINGS/'window'):
        for fp in (route/'receipts').glob('*.json'):
            h=json.loads(fp.read_bytes())
            if not h.get('dual') or h.get('mode') not in (40,41):continue
            path=route/h['dual']
            if not path.exists():path=fp.parent/h['dual']
            if not path.exists():continue
            donors.append((h.get('index',-1),h['mode'],*s.coordinates(h),path,h['dual_sha'],h.get('denominator',2**22)))
    def go(i,l,r,p,q,mode,width):
        # Model and basis dimensions stay fixed over many neighboring density intervals.
        kind=args.kind
        sig=(i,l,r,str(p),str(q),mode,width,kind,"master-window")
        if sig in tried:return False
        parents={}
        mat=s.matrix(i,l,r,p,q,kind,mode,width,parents)
        cand=[m.prior(i)]
        nearby=sorted((v for v in donors if v[1]==mode),key=lambda v:abs(l+r-v[2]-v[3])/1000+float(abs(p-v[4])+abs(q-v[5])))
        for _,_,_,_,_,_,path,sha,den in nearby[:6]:
            data=path.read_bytes();assert m.admin.sha(data)==sha
            c=json.loads(gzip.decompress(data))
            if den!=2**22:c=[[[j,round(F(w*2**22,den))] for j,w in part] for part in c]
            cand.append(c)
        if args.stage=='full' and (*sig[:-1],'fixed') in tried:cand=[]
        best=None;den=2**22;diag={}
        for prior in cand:
            gs=[(j,w) for j,w in prior[0] if j<len(mat[0])]
            vs=[(j,w) for j,w in prior[1] if j<mat[0].shape[1]-1]
            cs=[(j,w) for j,w in prior[-1] if j<len(mat[4][1])]
            loc=([[x for x in v if x[0]<len(block)] for v,block in zip(prior[2:-1],mat[2])]
                 if len(prior)==len(mat[2])+3 else [[] for _ in mat[2]])
            c=[gs,vs,*loc,cs];u=m.base.certify(mat,c)
            if u>m.T:u,c,_=separable.search(mat,c,m.T)
            if best is None or u<best[0]:best=(u,c)
            if u<=m.T:break
        if best is not None and best[0]>m.T:
            ci=len(mat[4][1]);free=list(range(max(0,ci-80)+3,ci,4))
            proposal=master_prices.search(mat,best[1],m.T,rounds=6,radius=0.004,
                                          extra_cross_ids=free,options={'threads':1})
            if proposal is not None and proposal[0]<best[0]:
                best=proposal[:2]
            diag=dict(engine='fixed-plus-master')
        if (best is None or best[0]>m.T) and args.stage=='full':
            existing=mat
            row_map=None
            if args.prune:
                sys.path.insert(0,str(s.CONT/'matched/stronger'))
                import pruned_discovery
                existing,row_map,prune_stats=pruned_discovery.prune(mat,propagate=True,dominance=True)
                print('Pruned',time.strftime('%H:%M:%S'),sig,prune_stats['input'],prune_stats['retained'],flush=True)
            G0,B0,blocks0,tags,(xs0,ends0),aux=existing
            if args.pad:
                G=np.pad(G0,((0,(-len(G0))%128),(0,0)))
                B=np.pad(B0,(0,(-len(B0))%128))
                blocks=[np.pad(bl,((0,(-len(bl))%16),(0,0))) for bl in blocks0]
                ends=np.pad(ends0,(0,(-len(ends0))%128))
                xs=[np.pad(y,((0,(-len(ends0))%128),(0,0))) for y in xs0]
                discovery_system=(G,B,blocks,tags,(xs,ends),aux)
            else:
                G,B,blocks,xs,ends=G0,B0,blocks0,xs0,ends0
                discovery_system=existing
            nr=len(G)+sum(len(z) for z in blocks)+len(ends)
            nc=G.shape[1]+sum(z.shape[1] for z in blocks)
            eq=G.shape[1]-1
            shape=((nr,nc),(eq,nc),False)
            prefix=f'{mode}-{nr}-{nc}-{eq}-'
            mm=(l+r)//2;pp=round(float(p+q)*512)
            files=list(basis_dir.glob(prefix+'*.npz'))
            for folder in (Path('/private/tmp/levine-west-common-201320/third-upper-delegated-bases'),
                           Path('/private/tmp/levine-wings-20261126/third-upper-delegated-bases')):
                files.extend(folder.glob(prefix+'*.npz'))
            if files:
                def score(f):
                    aa,bb=map(int,f.stem[len(prefix):].split('-'))
                    return abs(aa-mm)/1000+abs(bb-pp)/512
                near=np.load(min(files,key=score));hb=HighsBasis()
                hb.row_status=[HighsBasisStatus(int(v)) for v in near['row']]
                hb.col_status=[HighsBasisStatus(int(v)) for v in near['col']]
                hb.valid=True;cache[shape]=hb
            print('FULL',time.strftime('%H:%M:%S'),sig,flush=True)
            u,c,d,info=s.hp.solve(discovery_system,cache,m.T,elastic=False);diag=info
            if args.pad:
                c=[[(j,w) for j,w in c[0] if j<len(G0)],c[1],
                   *[[(j,w) for j,w in part if j<len(bl)] for part,bl in zip(c[2:-1],blocks0)],
                   [(j,w) for j,w in c[-1] if j<len(ends0)]]
                assert s.hp.price(existing,c,d)==u
            if row_map is not None:
                c=pruned_discovery.lift(c,row_map)
                assert s.hp.price(mat,c,d)==u
            if best is None or u<best[0]:best=(u,c);den=d
            if shape in cache:
                bb=cache[shape];np.savez_compressed(basis_dir/(prefix+f'{mm}-{pp}.npz'),row=np.asarray(list(map(int,bb.row_status)),dtype='int8'),col=np.asarray(list(map(int,bb.col_status)),dtype='int8'))
        u,c=best;assert s.hp.price(mat,c,den)==u
        actual=kind
        if u<=m.T:
            for parent_kind,parent_mat in parents.items():
                if parent_kind==kind:continue
                z=[[(ix,v) for ix,v in c[0] if ix<len(parent_mat[0])],c[1],
                   *[[(ix,v) for ix,v in part if ix<len(bl)] for part,bl in zip(c[2:-1],parent_mat[2])],
                   [(ix,v) for ix,v in c[-1] if ix<len(parent_mat[4][1])]]
                alt=s.hp.price(parent_mat,z,den)
                if alt<=m.T:
                    actual=parent_kind;u=alt;c=z;break
            s.publish(rows,i,l,r,p,q,actual,mode,width,u,c,den)
            h=rows[-1][1];donors.append((i,mode,l,r,p,q,s.HERE/h['dual'],h['dual_sha'],den))
        elif u<m.OLD and diag:
            tag=m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q),mode,width,kind]))[:24]
            path=near_dir/(tag+'.json')
            if not path.exists() or F(json.loads(path.read_bytes())['upper'])>u:
                data=gzip.compress(m.admin.jsonbytes(c),mtime=0);sha=m.admin.sha(data)
                f=near_dir/(sha+'.dual.json.gz');m.admin.atomic(f,data)
                h=dict(index=i,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,method=kind,target=str(m.T),upper=str(u),identity=s.identity,
                       dual=str(f.relative_to(s.HERE)),dual_sha=sha,denominator=den,accepted=False)
                m.admin.atomic(path,m.admin.jsonbytes(h))
                donors.append((i,mode,l,r,p,q,f,sha,den))
        with attempt.open('ab') as fp:fp.write(m.admin.jsonbytes(dict(signature=sig,upper=str(u),denominator=den,diagnostics=diag)));fp.flush();os.fsync(fp.fileno())
        tried.add(sig)
        print('PASS' if u<=m.T else 'OPEN',time.strftime('%H:%M:%S'),sig,u,flush=True)
        return u<=m.T
    order=sorted(s.ids,key=lambda i:(m.rect(m.leaves[i])[:2],m.parameters(m.leaves[i]),m.rect(m.leaves[i])[2:]))
    for i in order:
        if args.only is not None and i!=args.only:continue
        if args.indices and i not in set(map(int,args.indices.split(','))):continue
        rects=[s.coordinates(h) for src,h in rows]
        mode,width=m.parameters(m.leaves[i])
        if args.box:
            assert args.only==i
            ll,rr,pp,qq=m.rect(m.leaves[i]);bl,br,bp,bq=map(F,args.box)
            assert bl.denominator==br.denominator==1 and ll<=bl<br<=rr and pp<=bp<bq<=qq
            domain=(int(bl),int(br),bp,bq)
        else:domain=m.rect(m.leaves[i])
        needed=m.missing(*domain,rects)
        for l,r,p,q in needed:
            count=max(1,(r-l+args.grid-1)//args.grid) if args.grid else 1
            cuts=[l+(r-l)*j//count for j in range(count+1)]
            size=(q-p)*args.density;steps=max(1,-(-size.numerator//size.denominator))
            cutp=[p+(q-p)*j/steps for j in range(steps+1)]
            for aa,bb in zip(cuts,cuts[1:]):
                for x,y in zip(cutp,cutp[1:]):
                    if not go(i,aa,bb,x,y,mode,width) and args.upgrade and mode==25:
                        go(i,aa,bb,x,y,36,'1/250')
        if needed:st=s.snap(rows)
    print('END',st['covered'],len(st['gaps']),st['uncovered_fraction'],flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True)
    ap.add_argument('--kind',choices=['density','extended','pair','oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window'],default='oriented')
    ap.add_argument('--stage',choices=['fixed','full'],default='fixed')
    ap.add_argument('--grid',type=int,default=0);ap.add_argument('--density',type=int,default=0);ap.add_argument('--only',type=int);ap.add_argument('--indices');ap.add_argument('--box',nargs=4)
    ap.add_argument('--upgrade',action='store_true');ap.add_argument('--pad',action='store_true');ap.add_argument('--prune',action='store_true');run(ap.parse_args())
