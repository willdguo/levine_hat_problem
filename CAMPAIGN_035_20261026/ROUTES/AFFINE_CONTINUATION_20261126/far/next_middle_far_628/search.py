"""Restartable one-worker comparisons at 157/250. Only full canonical integer repricing accepts."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import partial
import gzip,json,os,sys,tempfile,time,warnings
from pathlib import Path
import model as m
import scan
H=m.HERE


def token(b,i,box):
    return m.digest(m.content([b,i,*map(str,box)]))[:25]


def save_dual(cert):
    raw=gzip.compress(m.content(cert),mtime=0);h=m.digest(raw);p=H/'duals'/(h+'.json.gz')
    if not p.exists():
        with tempfile.NamedTemporaryFile(dir=p.parent,delete=False) as out:out.write(raw);out.flush();os.fsync(out.fileno())
        os.replace(out.name,p)
    return h


def unpack(h):
    raw=(H/'duals'/(h+'.json.gz')).read_bytes();assert m.digest(raw)==h
    return json.loads(gzip.decompress(raw))


def fit(c,mat):
    g,_,bs,_,(_,limits),_=mat
    keep=lambda part,n:[[i,z] for i,z in part if 0<=i<n and z]
    loc=[keep(part,len(b)) for part,b in zip(c[2:-1],bs)] if len(c)==len(bs)+3 else [[] for _ in bs]
    return [keep(c[0],len(g)),keep(c[1],g.shape[1]-1),*loc,keep(c[-1],len(limits))]


def initialize(tmp,cache):
    global sep,master,full,prune,extra,source_id
    m.setup(tmp,cache)
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    from scipy import optimize
    original=optimize.linprog
    def serial(*args,**kw):
        op=dict(kw.pop('options',{}) or {});op['threads']=1
        return original(*args,options=op,**kw)
    optimize.linprog=serial;warnings.filterwarnings('ignore',message='Unrecognized options detected.*threads')
    sys.path[:0]=[str(m.ROUTE/'far/middle_stronger'),str(m.ROUTE/'far/upper_delegated'),
                  str(m.ROUTE/'far/middle_third'),str(m.ROUTE/'matched/stronger'),str(m.ROUTE/'far/third_upper_delegated')]
    import separable as sep
    import master_prices as master
    import full_farkas as full
    import pruned_discovery as prune
    import extra_rows as extra
    source_id=m.digest(m.content(dict(model=m.digest(Path(m.__file__).read_bytes()),target=str(m.T),previous="4a3ddd766b35607994fc4ecf8e677b2ee46e27bd8192a14d7f5ae3b9d44766ad",strong={v:m.digest(Path(getattr(extra,v).__file__).read_bytes()) for v in ('pd','cuts','raw','window','localize','joint')})))


def make(b,h,box,family):
    l,r,p,q=box;m0,n=F(l,10000),F(r,10000);mode,width=m.params(b,h)
    if family=="old":
        return m.program(b,h,p,q,l=l,r=r)
    if family=="clipped":
        return m.clipped(m.program(b,h,p,q,l=l,r=r),l,r)
    assert family in ('oriented','window')
    mat=m.build('middle',dict(h,method="oriented"),box,mode,width)
    mat=m.clipped(mat,l,r)
    if family=='window':
        mat=extra.pd.augment(mat,m0,n,p,q,m.mods['count_rows'])
        mat=extra.cuts.augment(mat,mode,m0,n,extra.joint)
        mat=extra.raw.augment(mat,mode,m0,n,extra.joint)
        mat=extra.window.augment(mat,m0,n,m.T,F(1,10**8),extra.localize)
    return mat


def best_neighbours(b,i,box,mode,successes):
    l,r,p,q=box;prior=m.packed['leaves'][b][i]
    def d(obj):
        a,z,x,y=obj
        return abs(l+r-a-z)/5000+float(abs(p-x)+abs(q-y))
    ranked=[]
    for rec in successes:
        if rec['mode']!=mode:continue
        ranked.append((d((rec['l'],rec['r'],F(rec['p']),F(rec['q']))),rec['dual']))
    ranked.sort()
    seeds=[m.candidate(b,prior)]
    for _,h in ranked[:2]:seeds.append(unpack(h))
    return seeds


def read_accepted(b,i,box):
    f=H/'accepted'/(token(b,i,box)+'.json')
    if not f.exists():return None
    h=json.loads(f.read_bytes());assert h['source_id']==source_id and F(h['target'])==m.T and F(h['upper'])<=m.T
    return h


def publish(b,i,box,family,upper,cert,stage):
    l,r,p,q=box;h=m.packed['leaves'][b][i];mode,width=m.params(b,h)
    assert upper<=m.T
    rec=dict(index=i,band=b,l=l,r=r,p=str(p),q=str(q),family=family,mode=mode,width=str(width),
             upper=str(upper),target=str(m.T),dual=save_dual(cert),source_id=source_id,stage=stage,root=h['key'])
    m.atomic(H/'accepted'/(token(b,i,box)+'.json'),rec)
    return rec


def split(box,depth):
    l,r,p,q=box
    if depth%2==1 and r-l>=2:
        b=(l+r)//2;return [(l,b,p,q),(b,r,p,q)]
    z=(p+q)/2;return [(l,r,p,z),(l,r,z,q)]


def phase(args):
    global source_id
    rows=[]
    for f in (H/'baseline').glob('*.json'):
        a=json.loads(f.read_bytes())
        if a['band'] not in args.bands or a['status']!='pending':continue
        assert F(a['target'])==m.T
        box=a['l'],a['r'],F(a['a']),F(a['b'])
        rows.append((a['band'],a['index'],box,0))
    assert rows
    successes=[json.loads(f.read_bytes()) for f in (H/'accepted').glob('*.json')]
    assert all(h['source_id']==source_id for h in successes)
    rows.sort(key=lambda node:(node[0],node[2][:2],m.params(node[0],m.packed['leaves'][node[0]][node[1]]),node[2][2:]))
    cache={};traced=set();traces=H/'attempts.jsonl'
    if traces.exists():
        for x in map(json.loads,traces.read_bytes().splitlines()):
            assert x['source_id']==source_id
            traced.add((x['id'],x['family'],x['stage']))
    def attempt(b,i,box,family,stage):
        if read_accepted(b,i,box):return True
        tag=token(b,i,box)
        if (tag,family,stage) in traced:return False
        l,r,p,q=box;h=m.packed['leaves'][b][i];mode,width=m.params(b,h)
        mat=make(b,h,box,family)
        seeds=best_neighbours(b,i,box,mode,successes)
        best=None
        def observe(u,c):
            nonlocal best
            assert m.base.certify(mat,c)==u
            if best is None or u<best[0]:best=u,c
            return u<=m.T
        for candidate in seeds:
            seed=fit(candidate,mat)
            if observe(m.base.certify(mat,seed),seed):break
        diag={}
        if best[0]>m.T:
            u,c,_=sep.search(mat,best[1],m.T)
            observe(u,c)
        if best[0]>m.T and stage in ('master','full') and mode==36:
            out=master.search(mat,best[1],m.T,rounds=5,radius=.004)
            if out is not None:observe(out[0],out[1])
        if best[0]>m.T and stage=='full':
            reduced,maps,stats=prune.prune(mat,propagate=True,dominance=True)
            u,c,diag=full.discover(reduced,cache,m.T)
            c=prune.lift(c,maps)
            assert m.base.certify(mat,c)==u
            observe(u,c)
        u,c=best
        with traces.open('ab') as f:
            f.write(m.content(dict(id=tag,band=b,index=i,box=[l,r,str(p),str(q)],mode=mode,family=family,
                       stage=stage,upper=str(u),source_id=source_id,diagnostics=diag)));f.flush();os.fsync(f.fileno())
        traced.add((tag,family,stage))
        if u<=m.T:
            successes.append(publish(b,i,box,family,u,c,stage));return True
        miss=H/'misses'/(tag+'.json')
        if not miss.exists() or u<F(json.loads(miss.read_bytes())['upper']):
            m.atomic(miss,dict(index=i,band=b,box=[l,r,str(p),str(q)],family=family,upper=str(u),
                               dual=save_dual(c),source_id=source_id))
        return False
    total=len(rows)
    while rows:
        nex=[]
        for j,(b,i,box,depth) in enumerate(rows,1):
            if read_accepted(b,i,box):continue
            if args.families==['auto']:
                families=(['clipped','oriented','window'] if m.prices(*box[:2]) else ['oriented','window'])
            else:families=args.families
            if any(attempt(b,i,box,family,args.stage) for family in families):pass
            elif depth<args.depth:nex.extend((b,i,c,depth+1) for c in split(box,depth))
            if j%10==0 or j==len(rows):
                scan.log(f"{args.stage} {args.bands} level {depth}, processed {j}/{len(rows)}, saved leaves {len(successes)}, next {len(nex)}")
        rows=nex
    scan.log(f"Finished phase: {args.stage} {args.bands}, original misses {total}, current accepted leaves {len(successes)}")


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--profiles',type=Path);ap.add_argument('--bands',nargs='+',choices=('middle','far'),required=True)
    ap.add_argument('--stage',choices=('fixed','master','full'),default='fixed')
    ap.add_argument('--families',nargs='+',choices=('clipped','oriented','window','auto'),default=['auto'])
    ap.add_argument('--depth',type=int,default=0);a=ap.parse_args()
    with tempfile.TemporaryDirectory(prefix='levine-628-repair-') as tmp:
        initialize(tmp,a.profiles);phase(a)
if __name__=='__main__':main()
