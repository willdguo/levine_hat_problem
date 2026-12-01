"""One-worker warm, restricted-row repair; always price the original matrix."""
import argparse
from fractions import Fraction as F
import gzip,json,os,sys,time,warnings
from pathlib import Path
sys.dont_write_bytecode=True
import model as s,region as rg,weighted_count,unrestricted_marks

def run(args):
    s.initialize(args.work)
    from scipy import optimize
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    lin=optimize.linprog
    def single(*args,**kwargs):
        opts=dict(kwargs.pop('options',{}) or {});opts['threads']=1
        return lin(*args,options=opts,**kwargs)
    optimize.linprog=single
    warnings.filterwarnings('ignore',message='Unrecognized options detected.*')
    sys.path[:0]=[str(s.ROUTE/'wings/third'),str(s.ROUTE/'far/upper_delegated'),str(s.ROUTE/'far/middle_stronger'),str(s.ROUTE/'matched/stronger')]
    import high_precision as hp,separable,master_prices,pruned_discovery
    working=s.load(s.ROUTE/'upper_delegated_cut_range_201/working_lp.py','high628_working')
    rows=rg.records();cells=[rg.rect(h) for h in rows];cache={}
    previous=set()
    attempts=s.HERE/'repair_attempts.jsonl'
    if attempts.exists():
        for ln in attempts.read_bytes().splitlines():
            a=json.loads(ln);previous.add(tuple(a['signature']))
    donors=[]
    for i,h in enumerate(s.book['leaves']):
        if h['method'] in ('paid','thin'):continue
        om,ow=s.parameters(h);donors.append((om,*s.coordinates(h),h['denominator'],lambda i=i:s.prior(s.book['leaves'][i])))
    def read(h):
        data=(s.HERE/h['dual']).read_bytes();assert s.admin.sha(data)==h['dual_sha']
        return json.loads(gzip.decompress(data))
    def add_local(h):
        donors.append((40 if h['method']=='unrestricted-marks' else h['mode'],*rg.rect(h),h['denominator'],lambda h=h:read(h)))
    for sf in (s.HERE/'receipts').glob('*.json'):
        add_local(json.loads(sf.read_bytes()))
    # Adjacent M05 numerical vectors are only discovery proposals for modes
    # absent from this band's frozen package. Their geometry is never imported.
    for bank in (s.ROUTE/'upper_delegated_cut_range_201',s.ROUTE/'far/third_west_native_low',s.ROUTE/'far/third_upper_west'):
        for f in sorted((bank/'receipts').glob('*.json')):
            item=json.loads(f.read_bytes())
            if item.get('mode') not in (40,41) or 'dual' not in item:continue
            def fetch(path=bank/item['dual'],digest=item['dual_sha']):
                data=path.read_bytes();assert s.admin.sha(data)==digest
                return json.loads(gzip.decompress(data))
            donors.append((item['mode'],*rg.rect(item),item['denominator'],fetch))
    def save(v,c,d,l,r,p,q,mode,width,kind):
        raw=gzip.compress(s.admin.jsonbytes(c),mtime=0);sha=s.admin.sha(raw);path=s.HERE/'duals'/(sha+'.json.gz')
        s.admin.atomic(path,raw)
        h=dict(l=l,r=r,p=str(p),q=str(q),mode=mode,width=str(width),method=kind,target=str(s.T),identity=s.identity,upper=str(v),denominator=d,
               dual=str(path.relative_to(s.HERE)),dual_sha=sha,accepted=True,weighted_count=s.admin.sha(Path(weighted_count.__file__).read_bytes()))
        if kind=='unrestricted-marks':h['marks_sha']=s.admin.sha(Path(unrestricted_marks.__file__).read_bytes())
        fn=s.HERE/'receipts'/(s.admin.sha(s.admin.jsonbytes([l,r,str(p),str(q),mode,str(width),kind]))[:24]+'.json')
        s.admin.atomic(fn,s.admin.jsonbytes(h));rows.append(h);cells.append(rg.rect(h));add_local(h)
    def attempt(l,r,p,q,mode,width):
        sig=(l,r,str(p),str(q),mode,str(width),args.strategy,args.rounds,args.seconds,'unrestricted-marks' if args.marks else 'weighted-window')
        if sig in previous:return
        print('BUILD',time.strftime('%H:%M:%S'),sig,flush=True)
        kind='unrestricted-marks' if args.marks else 'weighted-window'
        if args.marks:
            assert mode==36
            mat=unrestricted_marks.build(s,l,r,p,q,width,weighted_count)
        else:
            mat=s.matrix(l,r,p,q,mode,width,'common-window')
            mat=weighted_count.augment(mat,s.context(l,r,mode,width)[3],F(l,10000),F(r,10000),p,q)
        shape=s.prev.sizes(mat)
        lifts=None
        if args.marks:
            import numpy as np
            lifts=[]
            scale=s.base.COEFFICIENT
            for block in mat[2]:
                raw=block.shape[1]-21
                candidates=np.flatnonzero((block[:-2,16]==-scale)&(block[1:-1,raw]==-2*scale)&(block[2:,raw]==2*scale))
                assert len(candidates)==1,len(candidates)
                lifts.append(int(candidates[0]))
        def adapt(c,den,shift=False):
            parts=c if len(c)==len(shape) else [c[0],c[1],*[[] for _ in mat[2]],c[-1]]
            if shift:
                assert lifts is not None
                parts=[parts[0],parts[1],*[[[j+12 if j>=bound else j,w] for j,w in loc] for loc,bound in zip(parts[2:-1],lifts)],parts[-1]]
            return [[[j,round(F(w,den)*2**22)] for j,w in part if 0<=j<n] for part,n in zip(parts,shape)]
        pref=sorted(donors,key=lambda z:(z[0]!=(40 if args.marks else mode),abs(l+r-z[1]-z[2])/1000+float(abs(p+q-z[3]-z[4]))))
        seeds=[];best=None;diagnostic={}
        def check(v,cert,den,step):
            nonlocal best
            if best is None or v<best[0]:best=(v,cert,den,step)
            return v<=s.T
        for donor_mode,*_,den,get in pref[:3]:
            baseline=get();options=[adapt(baseline,den)]
            if args.marks and donor_mode in (40,41):options.append(adapt(baseline,den,shift=True))
            trials=[(hp.price(mat,v,2**22),j,v) for j,v in enumerate(options)]
            val,j,seed=min(trials,key=lambda a:a[0]);seeds.append(seed)
            if check(val,seed,2**22,'donor'+str(j)):break
            v,cert,_=separable.search(mat,seed,s.T);seeds.append(cert)
            if check(v,cert,2**22,'separable'+str(j)):break
        if best[0]>s.T and args.strategy in ('master','masterworking','masterboth'):
            out=master_prices.search(mat,best[1],s.T,rounds=args.master_rounds,radius=.004)
            if out is not None:
                val,cert,diag=out
                assert hp.price(mat,cert,2**22)==val
                seeds.append(cert);check(val,cert,2**22,'master')
        if best[0]>s.T and args.strategy in ('working','both','masterworking','masterboth'):
            out,diagnostic['working']=working.search(mat,seeds,hp,s.T,rounds=args.rounds,seconds=args.seconds)
            if out:check(*out,'working')
        if best[0]>s.T and args.strategy in ('full','both','masterboth'):
            reduced,ids,st=pruned_discovery.prune(mat,propagate=True,dominance=True)
            print('FULL',time.strftime('%H:%M:%S'),sig,st['input'],st['retained'],flush=True)
            v,cert,d,diag=hp.solve(reduced,cache,s.T,elastic=False);cert=pruned_discovery.lift(cert,ids)
            assert hp.price(mat,cert,d)==v;check(v,cert,d,'full');diagnostic['full']=diag
        v,c,d,stage=best;assert hp.price(mat,c,d)==v
        if v<=s.T:save(v,c,d,l,r,p,q,mode,width,kind)
        with attempts.open('ab') as fp:fp.write(s.admin.jsonbytes(dict(signature=sig,stage=stage,upper=str(v),denominator=d,diagnostic=diagnostic)));fp.flush();os.fsync(fp.fileno())
        previous.add(sig)
        print('PASS' if v<=s.T else 'OPEN',time.strftime('%H:%M:%S'),sig,'upper',float(v),stage,flush=True)
    lo=args.left;hi=args.right
    if args.profile=='provisional':
        for f in sorted((s.HERE/'receipts').glob('*.json')):
            h=json.loads(f.read_bytes())
            if h.get('method')=='weighted-window' and h['mode'] in (40,41):
                l,r,p,q=rg.rect(h)
                if rg.missing(l,r,p,q,cells):attempt(l,r,p,q,36,F(h['width']))
        return
    if args.profile=='old':
        indexed=[]
        for i,h in enumerate(s.book['leaves']):
            l,r,p,q=s.coordinates(h)
            if l<lo or r>hi or not rg.missing(l,r,p,q,cells):continue
            om,ow=s.parameters(h);mode=args.mode if args.mode else om
            if mode not in (25,36):mode=36
            indexed.append((l,r,mode,ow,p,q,i))
        for l,r,mode,ow,p,q,i in sorted(indexed):
            gap=rg.missing(l,r,p,q,cells)
            if not gap:continue
            ll=min(w[0] for w in gap);rr=max(w[1] for w in gap)
            pp=min(w[2] for w in gap);qq=max(w[3] for w in gap)
            attempt(ll,rr,pp,qq,mode,ow)
        return
    xs=list(range(lo,hi,args.mstep))+[hi]
    densities=sorted({F(1,2),F(1),*[F(j,args.pden) for j in range((args.pden+1)//2,args.pden+1)]})
    if args.profile=='first':
        xs=[lo,hi];densities=[F(1,2),F(17,32),F(9,16),F(19,32),F(5,8),F(21,32),F(11,16),F(23,32),F(3,4),F(25,32),F(13,16),F(27,32),F(7,8),F(1)]
    for l,r in zip(xs,xs[1:]):
        for p,q in zip(densities,densities[1:]):
            gaps=rg.missing(l,r,p,q,cells)
            if not gaps:continue
            # Test the bounding rectangle of these exact holes for a compact cover.
            ll=min(w[0] for w in gaps);rr=max(w[1] for w in gaps)
            pp=min(w[2] for w in gaps);qq=max(w[3] for w in gaps)
            mode=args.mode
            if mode==41 and pp<F(5,8):mode=40
            attempt(ll,rr,pp,qq,mode,args.width)
    print('TERMINAL',len(rows),flush=True)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--work',required=True,type=Path)
    a.add_argument('--marks',action='store_true');a.add_argument('--mode',type=int,default=36);a.add_argument('--width',type=F,default=F(1,250))
    a.add_argument('--profile',choices=('first','grid','old','provisional'),default='first')
    a.add_argument('--left',type=int,default=8775);a.add_argument('--right',type=int,default=8786)
    a.add_argument('--mstep',type=int,default=12);a.add_argument('--pden',type=int,default=64)
    a.add_argument('--strategy',choices=('donor','master','masterworking','working','full','both','masterboth'),default='working')
    a.add_argument('--master-rounds',type=int,default=6);a.add_argument('--rounds',type=int,default=8);a.add_argument('--seconds',type=int,default=35)
    run(a.parse_args())
