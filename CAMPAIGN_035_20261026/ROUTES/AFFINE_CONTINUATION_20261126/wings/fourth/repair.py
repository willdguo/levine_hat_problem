"""Serial direct-box repairs at the changed signed threshold, with exact native repricing."""
import argparse,fcntl,gzip,json,sys,time
from fractions import Fraction as F
from pathlib import Path
from unittest.mock import patch
import scan as s

HERE=s.HERE;T=s.T

def read_rows():
    initial=[json.loads(f.read_bytes()) for f in (HERE/'receipts').glob('*.json')]
    recovered=[json.loads(f.read_bytes())['candidate'] for f in (HERE/'repairs').glob('*.json')]
    rows=[s.rect(h) for h in initial+s.external() if h['passes']]+[s.rect(h) for h in recovered]
    rows.append((8650,8775,F(1,2),F(1,2)+4*(T-F(313,500))))
    rows.extend((a,a+1,F(17,4)-F(a,10000)-4*T,F(1)) for a in range(8650,8775))
    return initial,recovered,rows

def holes(domain=s.RANGE):
    return s.prior.missing(*domain,read_rows()[2])

def status():
    gs=holes();area=sum((r-l)*(q-p) for l,r,p,q in gs)/F(125,2)
    doc=dict(target=str(T),complete=not gs,uncovered_fraction=str(area),gaps=[[l,r,str(p),str(q)] for l,r,p,q in gs],new_receipts=len(list((HERE/'repairs').glob('*.json'))))
    s.atomic(HERE/'repair-status.json',s.js(doc));print('GEOMETRY',len(gs),float(area),flush=True)

def run(o):
    book,scalar=s.setup(o.work)
    sys.path[:0]=[str(s.CONT/'matched/stronger'),str(s.CONT/'far/upper_delegated'),str(s.CONT/'far/middle_stronger')]
    import r26_conditional_verify as base
    import high_precision as hp,pruned_discovery as pd
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    for path in ('repairs','repair-near','duals'):(HERE/path).mkdir(exist_ok=True)
    cache={};empty=gzip.compress(s.js([]),mtime=0);dummy=s.sha(empty)
    initial,recovered,rows=read_rows();bank=[];oldroot=s.CONT/'western_root'
    for h in initial+recovered:
        if not h.get('dual_sha'):continue
        g=h.get('mode')
        if g is None and h.get('key'):
            # Old native archive leaves use their sealed source mode.
            if not hasattr(run,'archive'):
                work=o.work/'tree';fn=next(work.rglob('r31_signed_upper_wing.json.gz'));run.archive=json.loads(gzip.decompress(fn.read_bytes()))
            g=run.archive[h['key']][0][0]
        path=(HERE/'duals'/(h['dual_sha']+'.json.gz'));bank.append((g,*s.rect(h),path,h['dual_sha'],h['denominator']))
    for h in s.external():
        old=next(iter((oldroot/'duals').glob(h['source_dual']+'*')),None)
        if old is not None:bank.append((h['mode'],*s.rect(h),old,h['source_dual'],h['denominator']))
    for f in (HERE/'repair-near').glob('*.json'):
        h=json.loads(f.read_bytes())['candidate'];path=HERE/'duals'/(h['dual_sha']+'.json.gz')
        bank.append((h['mode'],*s.rect(h),path,h['dual_sha'],h['denominator']))
    a,b=o.m;u,v=o.p;assert 8650<=a<b<=8775 and F(1,2)<=u<v<=1
    # Assignment files, if any, are closed rectangles reserved for different workers.
    forbidden=[]
    for f in (HERE/'delegations').glob('*.json'):
        h=json.loads(f.read_bytes());assert F(h['target'])==T
        for ll,rr,pp,qq in h['domains']:forbidden.append((ll,rr,F(pp),F(qq)))
    def test(l,r,p,q,mode):
        key=s.sha(s.js([l,r,str(p),str(q),mode,str(o.width),o.kind,o.stage]))
        near=HERE/'repair-near'/(key+'.json');positive=HERE/'repairs'/(key+'.json')
        if near.exists() or positive.exists():return
        shape=dict(l=l,r=r,p=str(p),q=str(q),direct_box=True,mode=mode,width=str(o.width),method=o.kind,denominator=2**22,dual=dummy)
        result={}
        def capture(mat,empty_cert):result['mat']=mat;return F(0)
        with patch.object(base,'certify',capture):scalar(shape,empty)
        mat=result.pop('mat')
        def distance(item):
            _,a,b,u,v,_,_,_=item
            return abs(l+r-a-b)/2000+float(abs(p-u)+abs(q-v))
        best=None;donors=sorted([h for h in bank if h[0]==mode],key=distance)[:o.donors]
        for _,_,_,_,_,path,dig,den in donors:
            raw=path.read_bytes();assert s.sha(raw)==dig
            cert=s.fit(json.loads(gzip.decompress(raw)),mat);ub=hp.price(mat,cert,den)
            if best is None or ub<best[0]:best=(ub,cert,den,{'prior':dig})
            if ub<=T:break
        if (best is None or best[0]>T) and o.stage=='full':
            prune,maps,counts=pd.prune(mat,propagate=True,dominance=True);print('FULL',time.strftime('%X'),l,r,p,q,mode,counts['retained'],flush=True)
            ub,cert,den,diag=hp.solve(prune,cache,T,elastic=False);cert=pd.lift(cert,maps)
            assert hp.price(mat,cert,den)==ub
            if best is None or ub<best[0]:best=(ub,cert,den,diag)
        if not best:return
        ub,cert,den,diag=best;assert hp.price(mat,cert,den)==ub
        raw=gzip.compress(s.js(cert),mtime=0);dig=s.sha(raw);fn=HERE/'duals'/(dig+'.json.gz')
        if not fn.exists():s.atomic(fn,raw)
        h=dict(shape,upper=str(ub),denominator=den,dual=dig,dual_sha=dig)
        s.atomic(positive if ub<=T else near,s.js(dict(target=str(T),candidate=h,diagnostics=diag)))
        bank.append((mode,l,r,p,q,fn,dig,den))
        print('PASS' if ub<=T else 'OPEN',time.strftime('%X'),l,r,p,q,mode,str(ub),float(ub),flush=True)
        if ub<=T:rows.append((l,r,p,q))
    for l in range(a,b,o.step):
        r=min(b,l+o.step)
        k0=(u*o.density).__floor__();k1=(v*o.density).__ceil__()
        for k in range(k0,k1):
            p=max(u,F(k,o.density));q=min(v,F(k+1,o.density))
            if not s.prior.missing(l,r,p,q,rows):continue
            for ll,rr,pp,qq in s.prior.missing(l,r,p,q,forbidden):
                if not s.prior.missing(ll,rr,pp,qq,rows):continue
                mode=o.mode if o.mode else (41 if pp>=F(5,8) else 40)
                test(ll,rr,pp,qq,mode)
        status()
    status()
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--work',required=True,type=Path);a.add_argument('--m',nargs=2,type=int,default=[8650,8775]);a.add_argument('--p',nargs=2,type=F,default=[F(1,2),F(1)])
    a.add_argument('--step',type=int,default=12);a.add_argument('--density',type=int,default=64);a.add_argument('--stage',choices=['fixed','full'],default='full');a.add_argument('--mode',type=int,choices=[25,36,40,41]);a.add_argument('--width',type=F,default=F(1,250));a.add_argument('--kind',choices=['oriented','joint-oriented','common-window'],default='common-window');a.add_argument('--donors',type=int,default=12);o=a.parse_args()
    assert o.step>0 and o.density>0 and o.donors>=0
    with (HERE/'worker.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o)
