"""Search upgraded moment systems. Only full-system integer repricing accepts a leaf."""
import argparse
from fractions import Fraction as F
from functools import partial
import fcntl,gzip,json,os,sys,time
from pathlib import Path
import model as M


def solve(args):
    M.setup(args.work)
    import scipy.optimize as opt
    opt.linprog=partial(opt.linprog,options={'threads':1})
    import fixed_prices, master_prices_frozen, level_prices_frozen, density_rows
    import pruned_discovery, optional_rows, full_basis
    from scipy.optimize._highspy._core import HighsBasis,HighsBasisStatus
    base=M.base;T=M.T
    old=M.old_receipts();new=M.rich_receipts()
    available={k:list(old[k])+list(new[k]) for k in M.archive}
    def sig(k,l,r,p,q,mode,width):return M.common.sha(M.common.jsonbytes([k,l,r,str(p),str(q),mode,str(width)]))[:24]
    identity=M.common.sha(M.common.jsonbytes(M.identity))
    def publish(k,l,r,p,q,method,ub,mode,width,cert=None):
        assert ub<=T
        h=dict(key=k,l=l,r=r,p=str(p),q=str(q),method=method,upper=str(ub),mode=mode,width=str(width),identity=identity,search=M.common.sha(Path(__file__).read_bytes()))
        fp=M.DATA/(sig(k,l,r,p,q,mode,width)+'.json')
        if method=='density':h['density_sha']=M.common.sha(Path(density_rows.__file__).read_bytes())
        if method=='extended':h['optional_sha']=optional_rows.digest(M)
        if cert is not None:
            z=gzip.compress(M.common.jsonbytes(cert),mtime=0)
            d=fp.with_suffix('.dual.json.gz');M.common.atomic(d,z);h.update(dual=d.name,sha256=M.common.sha(z),dual_sha=M.common.sha(z))
        M.common.atomic(fp,M.common.jsonbytes(h));available[k].append((l,r,p,q,'new',fp.name,h))
    skipped='8659/8662/33/64/133/256'
    records={};out=M.HERE/'attempts';out.mkdir(exist_ok=True)
    bases={};basis_folder=args.work/'upper-wing-bases';basis_folder.mkdir(exist_ok=True)
    near_bank={}
    for fp in out.glob('*.json'):
        v=json.loads(fp.read_bytes())
        if v.get('dual') and v.get('identity')==identity:
            near_bank.setdefault((v['key'],v['mode']),[]).append(v)
    def attempt(k,l,r,p,q,level):
        if not M.missing(l,r,p,q,available[k]):return True
        om,ow=M.archive[k][0];m,n=F(l,10000),F(r,10000)
        safe,kind=M.analytic(l,p,q)
        if safe<=T:publish(k,l,r,p,q,kind,safe,om,ow);return True
        # Split exact analytic boundaries before paying for a native system.
        for e in (F(1,2)+4*(T-F(313,500)),F(17,4)-m-4*T):
            if p<e<q:
                a=attempt(k,l,r,p,e,level);b=attempt(k,l,r,e,q,level);return a and b
        modes=[(om,ow)]
        if args.upgrade and om==25:modes.append((36,'1/250'))
        for mode,width in modes:
            model_name='extended' if args.extra_rows else ('density' if args.density_rows else 'rich')
            stamp=sig(k,l,r,p,q,mode,width);trace=out/(stamp+f'.{args.strategy}.'+model_name+'.json')
            if model_name=='rich' and (out/(stamp+f'.{args.strategy}.json')).exists():continue
            if trace.exists():continue
            mat=M.make(k,l,r,p,q,mode,width);best=None;canonical_global=len(mat[0])
            if args.extra_rows:mat=optional_rows.augment(mat,M,l,r,p,q,mode,width)
            elif args.density_rows:mat=density_rows.augment(mat,m,n,p,q,M.lex_rows)
            def observe(ub,cert):
                nonlocal best
                if best is None or ub<best[0]:best=(ub,cert)
                return ub<=T
            seed=M.archive[k][1][1]
            seeds=[seed]
            if mode!=om:
                other=sorted((z for z in M.archive if M.archive[z][0][0]==mode),key=lambda z:(abs(M.bounds[z][0]+M.bounds[z][1]-l-r),abs(M.bounds[z][2]+M.bounds[z][3]-p-q)))
                seeds=[M.archive[z][1][1] for z in other[:2]]
            else:
                # Reuse nearby re-optimized linking/cross prices on the same model.
                neighbors=[]
                for ak,rows in available.items():
                    for ll,rr,lo,hi,source,fn,h in rows:
                        if 'dual' not in h or (h.get('mode',M.archive[ak][0][0])!=mode):continue
                        neighbors.append((abs(l+r-ll-rr)/20000+float(abs(p+q-lo-hi)),fn,source,h))
                for _,_,source,h in sorted(neighbors,key=lambda v:v[:2])[:2 if args.strategy!='fixed' else 1]:
                    path=(M.DATA if source=='new' else M.OLD)/h['dual']; seeds.append(json.loads(gzip.decompress(path.read_bytes())))
            recent=sorted(near_bank.get((k,mode),[]),key=lambda h:(abs(l+r-h['l']-h['r'])/2000+float(abs(p+q-F(h['p'])-F(h['q']))),F(h['bound'])))
            for neighbor in recent[:2]:
                raw=(out/neighbor['dual']).read_bytes();assert M.common.sha(raw)==neighbor['dual_sha'];seeds.append(json.loads(gzip.decompress(raw)))
            for prior in seeds:
                if not len(prior)>=3:continue
                try:direct=base.certify(mat,prior)
                except (IndexError,AssertionError):direct=None
                if direct is not None and observe(direct,prior):break
                link=[[i,z] for i,z in prior[1] if i<mat[0].shape[1]-1]
                cs=[[i,z] for i,z in prior[-1] if i<len(mat[4][1])]
                warm=(prior[2:-1] if len(prior)==len(mat[2])+3 else [[] for _ in mat[2]])
                init=[[],link,*warm,cs]
                ub,cert,it=fixed_prices.search(mat,init,T)
                if observe(ub,cert):break
            if best[0]>T and (args.strategy in ('master','full') or args.strategy in ('hybrid','stabilized') and mode!=25):
                extra=list(range(len(mat[4][1])-33,len(mat[4][1]),4)) if mode in (36,40,41) else []
                engine=level_prices_frozen if args.strategy=='stabilized' else master_prices_frozen
                ret=engine.search(mat,best[1],T,rounds=args.rounds,radius=0.003,extra_cross_ids=extra)
                if ret is not None:observe(ret[0],ret[1])
            if best[0]>T and (args.strategy in ('full','pruned') or args.strategy in ('hybrid','stabilized') and mode==25):
                cert=pruned_discovery.discover(mat) if args.strategy=='pruned' else base.discover(mat)
                observe(base.certify(mat,cert),cert)
            if best[0]>T and args.strategy=='warmfull':
                ng=len(mat[0]);nb=sum(map(len,mat[2]));nc=len(mat[4][1]);eq=mat[0].shape[1]-1
                nrows=ng+nb+nc;ncols=mat[0].shape[1]+len(mat[2])*mat[2][0].shape[1]
                shape=((nrows,ncols),(eq,ncols));save=basis_folder/f'{mode}-{nrows}-{ncols}-{eq}.npz'
                if shape not in bases:
                    existing=save if save.exists() else None
                    if existing is None and model_name!='extended':
                        fallback=args.work/'upper-delegated-bases'/f'{mode}-{nrows-ng+canonical_global}-{ncols}-{eq}.npz'
                        if fallback.exists():existing=fallback
                    if existing:
                        v=M.np.load(existing);hb=HighsBasis();rows=[HighsBasisStatus(int(i)) for i in v['row']]
                        if existing!=save:rows[canonical_global:canonical_global]=[HighsBasisStatus.kBasic]*(ng-canonical_global)
                        if len(rows)==nrows+eq and len(v['col'])==ncols:
                            hb.row_status=rows;hb.col_status=[HighsBasisStatus(int(i)) for i in v['col']];hb.valid=True;bases[shape]=hb
                z,cc,diagnostics=full_basis.discover(mat,bases);observe(z,cc)
                M.common.log('Full simplex',k,l,r,p,q,z,diagnostics)
                if shape in bases:
                    result=bases[shape];M.np.savez_compressed(save,row=M.np.array(list(map(int,result.row_status)),dtype='int8'),col=M.np.array(list(map(int,result.col_status)),dtype='int8'))
            ub,cert=best
            assert base.certify(mat,cert)==ub
            if ub<=T:
                publish(k,l,r,p,q,model_name,ub,mode,width,cert);return True
            evidence=dict(key=k,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,bound=str(ub),strategy=args.strategy,identity=identity,method=model_name)
            if ub<=F(629,1000):
                encoded=gzip.compress(M.common.jsonbytes(cert),mtime=0)
                proof=trace.with_suffix('.dual.json.gz');M.common.atomic(proof,encoded)
                evidence.update(dual=proof.name,dual_sha=M.common.sha(encoded),search=M.common.sha(Path(__file__).read_bytes()))
                if args.extra_rows:evidence['optional_sha']=optional_rows.digest(M)
                elif args.density_rows:evidence['density_sha']=M.common.sha(Path(density_rows.__file__).read_bytes())
            M.common.atomic(trace,M.common.jsonbytes(evidence))
            if evidence.get('dual'):near_bank.setdefault((k,mode),[]).append(evidence)
        if level>=args.depth:return False
        if r-l>1 and (args.axis=='coefficient' or args.axis=='both' and (r-l>=1000*(q-p) or r-l>7)):
            mid=(l+r)//2;a=attempt(k,l,mid,p,q,level+1);b=attempt(k,mid,r,p,q,level+1)
        else:
            mid=(p+q)/2;a=attempt(k,l,r,p,mid,level+1);b=attempt(k,l,r,mid,q,level+1)
        return a and b
    def status():
        gaps={k:[[a,b,str(c),str(d)] for a,b,c,d in M.missing(*M.bounds[k],available[k])] for k in M.bounds}
        gaps={k:v for k,v in gaps.items() if v}
        h=dict(target=str(T),covered=590-len(gaps),originals=590,gaps=gaps,rich=sum(row[4]=='new' for entries in available.values() for row in entries),identity=identity)
        M.common.atomic(M.HERE/'progress.json',M.common.jsonbytes(h));return gaps
    pending=status();M.common.log('Initial rich',590-len(pending),'/',590)
    keys=sorted(pending,key=lambda k:(M.bounds[k][0:2],M.archive[k][0],M.bounds[k][2:]))
    if args.small_first:keys.sort(key=lambda k: len(pending[k])+float((M.bounds[k][1]-M.bounds[k][0])*(M.bounds[k][3]-M.bounds[k][2])))
    delegated=set(json.loads((M.HERE/'sparse-delegated.json').read_bytes())['keys'])
    delegated.update(json.loads((M.HERE/'central-delegated.json').read_bytes())['keys'])
    keys=[k for k in keys if k not in delegated]
    if args.only:
        assert args.only not in delegated
        keys=[args.only]
    for idx,k in enumerate(keys):
        if k==skipped and not args.only:continue
        for l,r,p,q in M.missing(*M.bounds[k],available[k]):
            slabs=[(l,r)]
            if args.mesh and r-l>args.mesh:
                count=(r-l+args.mesh-1)//args.mesh
                grid=[l+(r-l)*j//count for j in range(count+1)]
                slabs=list(zip(grid,grid[1:]))
            for a,b in slabs:attempt(k,a,b,p,q,0)
        pending=status();M.common.log('Rich',idx+1,len(keys),590-len(pending),'/',590,k)

if __name__=='__main__':
    assert __debug__
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--strategy',choices=['fixed','master','full','hybrid','stabilized','pruned','warmfull'],default='fixed');ap.add_argument('--rounds',type=int,default=10);ap.add_argument('--depth',type=int,default=0);ap.add_argument('--axis',choices=['coefficient','density','both'],default='both');ap.add_argument('--upgrade',action='store_true');ap.add_argument('--small-first',action='store_true');ap.add_argument('--density-rows',action='store_true');ap.add_argument('--extra-rows',action='store_true');ap.add_argument('--mesh',type=int,default=0);ap.add_argument('--only');args=ap.parse_args()
    with (M.V1/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        solve(args)
