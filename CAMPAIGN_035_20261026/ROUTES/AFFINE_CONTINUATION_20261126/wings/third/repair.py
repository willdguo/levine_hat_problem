"""Serial, restartable repairs on exact closed leaves from the previous cover."""
import argparse,collections,fcntl,gzip,json,os,sys,time
from fractions import Fraction as F
from functools import partial
from pathlib import Path
import model as m


def run(args):
    m.initialize(args.work)
    oldrich=m.HERE.parent/'stronger/rich';sys.path[:0]=[str(oldrich)]
    from scipy import optimize
    optimize.linprog=partial(optimize.linprog,options={'threads':1})
    import fixed_prices,full_basis,density_rows,tail_rows,raw_rows,budget_rows,strengthen,high_precision
    strengthen.init()
    from scipy.optimize._highspy._core import HighsBasis,HighsBasisStatus
    folder=m.HERE/'accepted';near=m.HERE/'near';folder.mkdir(exist_ok=True);near.mkdir(exist_ok=True)
    ih=m.admin.sha(m.admin.jsonbytes(m.ident));basis_dir=args.work/'upper-third-bases';basis_dir.mkdir(exist_ok=True);cache={}
    model_shas={module.__name__:m.admin.sha(Path(module.__file__).read_bytes()) for module in (density_rows,tail_rows,raw_rows,budget_rows)}
    extra=m.HERE/'extended-model-inputs.json'
    if extra.exists():assert json.loads(extra.read_bytes())==model_shas
    else:m.admin.atomic(extra,m.admin.jsonbytes(model_shas))
    accepted=collections.defaultdict(list); donors=collections.defaultdict(list)
    def signature(i,l,r,p,q,mode,width,kind):return m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q),mode,width,kind]))[:26]
    def write(i,l,r,p,q,mode,width,kind,ub,cert=None,den=2**22):
        dest=folder if ub<=m.T else near;s=signature(i,l,r,p,q,mode,width,kind)
        receipt=dest/(s+'.json')
        if receipt.exists():
            earlier=json.loads(receipt.read_bytes());assert earlier['identity']==ih
            if F(earlier['upper'])<=ub:return
        h=dict(index=i,key=m.leaves[i]['key'],l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,method=kind,target=str(m.T),upper=str(ub),identity=ih,accepted=ub<=m.T)
        if cert is not None:
            h['denominator']=den
            b=gzip.compress(m.admin.jsonbytes(cert),mtime=0);file=dest/(s+'.dual.json.gz');m.admin.atomic(file,b);h.update(dual=file.name,dual_sha=m.admin.sha(b))
        if kind in ('extended','pair','oriented'):h['extra_shas']=model_shas
        if kind in ('pair','oriented'):h['pair_sha']=strengthen.pair_hash
        if kind=='oriented':h['orientation_shas']=strengthen.orientation_hashes
        m.admin.atomic(dest/(s+'.json'),m.admin.jsonbytes(h))
        if ub<=m.T:accepted[i].append((l,r,p,q))
        if cert is not None:donors[(i,mode)].append((l,r,p,q,dest/h['dual'],h['dual_sha'],h.get('denominator',2**22)))
    oldscan={}
    for f in (m.HERE/'scan').glob('*.json'):
        h=json.loads(f.read_bytes());i=h['index'];assert h['identity']==ih
        oldscan[i]=h
        if h['accepted']:assert F(h['upper'])<=m.T;accepted[i].append(m.rect(m.leaves[i]))
    assert len(oldscan)==len(m.leaves)
    for dest in (folder,near):
        for f in dest.glob('*.json'):
            h=json.loads(f.read_bytes());assert h['identity']==ih;i=h['index'];tup=h['l'],h['r'],F(h['p']),F(h['q']);L,R,P,Q=m.rect(m.leaves[i]);assert L<=tup[0]<tup[1]<=R and P<=tup[2]<tup[3]<=Q
            if h.get('dual'):assert m.admin.sha((dest/h['dual']).read_bytes())==h['dual_sha'];donors[(i,h['mode'])].append((*tup,dest/h['dual'],h['dual_sha'],h.get('denominator',2**22)))
            if dest==folder:assert F(h['upper'])<=m.T;accepted[i].append(tup)
    def progress():
        by_leaf={i:m.missing(*m.rect(h),accepted[i]) for i,h in enumerate(m.leaves)}
        open_={i:v for i,v in by_leaf.items() if v};rectangles=[rect for rr in accepted.values() for rect in rr];holes=m.missing(8650,8900,F(1,2),F(1),rectangles)
        percent=100*float(sum((r-l)*(q-p) for l,r,p,q in holes)/125)
        meta=dict(target=str(m.T),geometric_complete=not holes,full_leaves=len(m.leaves)-len(open_),count=len(m.leaves),uncovered_percent=percent,global_holes=[[l,r,str(p),str(q)] for l,r,p,q in holes],open_indices=list(open_))
        m.admin.atomic(m.HERE/'repair-status.json',m.admin.jsonbytes(meta));return open_
    def matrix(i,l,r,p,q,mode,width,kind):
        return strengthen.make(i,l,r,p,q,mode,width,kind)
    def seedfit(cert,mat):
        def fit(x,s):return [[j,z] for j,z in x if 0<=j<s]
        n=len(mat[2]);ls=cert[2:-1];loc=[fit(ls[j*len(ls)//n],len(mat[2][j])) if ls else [] for j in range(n)]
        return [fit(cert[0],len(mat[0])),fit(cert[1],mat[0].shape[1]-1),*loc,fit(cert[-1],len(mat[4][1]))]
    def full(mat,mode):
        ng=len(mat[0]);nb=sum(map(len,mat[2]));nc=len(mat[4][1]);eq=mat[0].shape[1]-1
        nr=ng+nb+nc;nv=mat[0].shape[1]+len(mat[2])*mat[2][0].shape[1];shape=((nr,nv),(eq,nv));filename=f'{mode}-{nr}-{nv}-{eq}.npz'
        if shape not in cache:
            for fd in (basis_dir,args.work/'upper-wing-bases',args.work/'upper-delegated-bases'):
                f=fd/filename
                if f.is_file():
                    o=m.np.load(f);hb=HighsBasis();hb.row_status=[HighsBasisStatus(int(x)) for x in o['row']];hb.col_status=[HighsBasisStatus(int(x)) for x in o['col']];hb.valid=True;cache[shape]=hb;break
        ub,cert,info=full_basis.discover(mat,cache)
        if shape in cache:
            hb=cache[shape];m.np.savez_compressed(basis_dir/filename,row=m.np.asarray(list(map(int,hb.row_status)),dtype='int8'),col=m.np.asarray(list(map(int,hb.col_status)),dtype='int8'))
        return ub,cert,info
    def external(i):
        # The separately replayed Fano result is left visible as a base-model gap
        # until the standalone Fano certificate is imported and verified.
        return m.leaves[i]['key']=='8659/8662/33/64/133/256'
    def test(i,l,r,p,q,depth):
        if not m.missing(l,r,p,q,accepted[i]):return True
        h=m.leaves[i];mode,width=m.parameters(h)
        u,kind=m.analytic(l,p,q)
        if u<=m.T:write(i,l,r,p,q,mode,width,kind,u);return True
        for s in (F(1,2)+4*(m.T-F(313,500)),F(17,4)-F(l,10000)-4*m.T):
            if p<s<q:
                a=test(i,l,r,p,s,depth);b=test(i,l,r,s,q,depth);return a and b
        choice='oriented' if args.oriented else ('pair' if args.pair_charge else ('extended' if args.extended else 'density'))
        if args.upgrade and mode==25:mode,width=36,'1/250'
        stamp=signature(i,l,r,p,q,mode,width,choice)
        already=near/(stamp+'.'+args.stage+'.done.jsonl')
        if not already.exists():
            start=time.monotonic();mat=matrix(i,l,r,p,q,mode,width,choice);best=None
            def take(val,c,den=2**22):
                nonlocal best
                if best is None or val<best[0]:best=(val,c,den)
                return val<=m.T
            initial=m.prior(i);cand=[initial]
            local=sorted(donors.get((i,mode),[]),key=lambda t:abs(l+r-t[0]-t[1])/2000+abs(float(p+q-t[2]-t[3])))
            if not local:
                local=sorted((v for (other,md),rows in donors.items() if md==mode for v in rows),key=lambda t:abs(l+r-t[0]-t[1])/2000+abs(float(p+q-t[2]-t[3])))
            for d in local[:1]:
                data=d[4].read_bytes();assert m.admin.sha(data)==d[5];c0=json.loads(gzip.decompress(data));d0=d[6]
                cand.append(c0 if d0==2**22 else [[[idx,round(F(v*2**22,d0))] for idx,v in row] for row in c0])
            for s in reversed(cand):
                fitted=seedfit(s,mat)
                if take(m.base.certify(mat,fitted),fitted):break
                if args.stage!='native':
                    val,c,_=fixed_prices.search(mat,fitted,m.T)
                    if take(val,c):break
            diag={}
            if best[0]>m.T and args.stage=='full':
                val,c,diag=full(mat,mode);take(val,c)
            if best[0]>m.T and args.stage=='precise':
                val,c,den,diag=high_precision.solve(mat,cache,m.T,elastic=True);take(val,c,den)
            val,c,den=best;assert high_precision.price(mat,c,den)==val
            # Keep even a miss as a reproducible bound for the next interval.
            write(i,l,r,p,q,mode,width,choice,val,c,den)
            m.admin.atomic(already,m.admin.jsonbytes(dict(index=i,upper=str(val),elapsed=time.monotonic()-start,stage=args.stage,diag=diag)))
            if val<=m.T:return True
        if depth>=args.depth:return False
        if r-l>1 and (r-l>=1000*(q-p) or r-l>7):split=(l+r)//2;a=test(i,l,split,p,q,depth+1);b=test(i,split,r,p,q,depth+1)
        else:split=(p+q)/2;a=test(i,l,r,p,split,depth+1);b=test(i,l,r,split,q,depth+1)
        return a and b
    initial=progress();order=sorted(initial,key=lambda i:(m.parameters(m.leaves[i]),m.rect(m.leaves[i])[:2],m.rect(m.leaves[i])[2:],i));
    delegated=set(json.loads((m.HERE/'delegated-sparse.json').read_bytes())['initial_indices'])
    delegated.add(json.loads((m.HERE/'delegated-handoff.json').read_bytes())['index'])
    delegated.update(json.loads((m.HERE/'delegated-handoff-block.json').read_bytes())['indices'])
    delegated.update(json.loads((m.HERE/'delegated-root.json').read_bytes())['indices'])
    delegated.update(json.loads((m.HERE/'delegated-sparse-extension.json').read_bytes())['indices'])
    delegated.update(json.loads((m.HERE/'delegated-handoff-next.json').read_bytes())['indices'])
    delegated.update(json.loads((m.HERE/'delegated-central-new.json').read_bytes())['indices'])
    delegated.update(json.loads((m.HERE/'delegated-cut-range.json').read_bytes())['indices'])
    order=[i for i in order if i not in delegated]
    if args.only is not None:
        assert args.only not in delegated
        order=[args.only]
    if args.mode is not None:order=[i for i in order if m.parameters(m.leaves[i])[0]==args.mode]
    print('Start',args.stage,len(order),'open leaves,',len(m.leaves)-len(initial),'covered',flush=True)
    for j,i in enumerate(order):
        if external(i):continue
        for l,r,p,q in m.missing(*m.rect(m.leaves[i]),accepted[i]):
            n=max(1,(r-l+args.mesh-1)//args.mesh) if args.mesh else 1
            grid=[l+(r-l)*b//n for b in range(n+1)]
            for a,b in zip(grid,grid[1:]):test(i,a,b,p,q,0)
        if j%5==0 or j+1==len(order):
            pending=progress();print(time.strftime('%H:%M:%S'),j+1,'/',len(order),'open',len(pending),'of',len(m.leaves),flush=True)
    progress()

if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);ap.add_argument('--stage',choices=['native','fixed','full','precise'],default='fixed');ap.add_argument('--depth',type=int,default=0);ap.add_argument('--mesh',type=int,default=0);ap.add_argument('--extended',action='store_true');ap.add_argument('--pair-charge',action='store_true');ap.add_argument('--oriented',action='store_true');ap.add_argument('--upgrade',action='store_true');ap.add_argument('--mode',type=int);ap.add_argument('--only',type=int);args=ap.parse_args()
    with (m.HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(args)
