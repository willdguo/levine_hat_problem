"""Supply exactly verified additional V1 duals with separable discovery."""
import argparse
from collections import Counter
import fcntl
from fractions import Fraction as F
from functools import lru_cache,partial
import gzip
import json
import os
from pathlib import Path
import pickle
import sys

HERE=Path(__file__).resolve().parent
CONT=HERE.parents[1]
sys.dont_write_bytecode=True
sys.path[:0]=[str(CONT/'matched/stronger'),str(CONT/'matched'),str(CONT/'far/middle_stronger')]
import run_slab as common


def main(work,depth):
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name]='1'
    exp=common.verified_experiments(work)
    sys.path.insert(0,str(exp))
    import scipy.optimize as opt
    opt.linprog=partial(opt.linprog,options={'threads':1})
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import matched_rows
    import separable
    target=F(1571,2500)
    out=HERE/'band-r31_signed_upper_wing-8650-8900'
    manifest=json.loads((out/'inputs.json').read_bytes())
    token=common.sha((out/'inputs.json').read_bytes())
    assert manifest['target']==str(target) and manifest['bounds']==[8650,8900]
    for name,original in [('driver',HERE/'run.py'),('native_loader',Path(common.__file__)),('augment',Path(matched_rows.__file__))]:
        assert manifest[name]==common.sha(original.read_bytes())
    cache=(work/'profiles.pkl').read_bytes();assert common.sha(cache)==manifest['source_profiles']
    profiles=pickle.loads(cache)
    archive=(exp/'r31_signed_upper_wing.json.gz').read_bytes();assert common.sha(archive)==manifest['archive_sha']
    data=json.loads(gzip.decompress(archive))
    keys={k:native.cover.rectangle(k) for k in data}
    native.cover.check_cover(keys.values(),target,8650,8900,allow_overlaps=True)
    discovery=common.sha(common.jsonbytes([common.sha(Path(__file__).read_bytes()),common.sha(Path(separable.__file__).read_bytes())]))
    counts=Counter();fails=out/'separable-attempts';fails.mkdir(exist_ok=True)
    def path(k,p,q):return out/(common.sha(common.jsonbytes([k,str(p),str(q)]))[:24]+'.json')
    def exists(k,p,q):
        f=path(k,p,q)
        if not f.exists():return False
        a=json.loads(f.read_bytes());assert (a['key'],F(a['p']),F(a['q']),a['inputs'])==(k,p,q,token) and F(a['upper'])<=target
        if 'dual' in a:assert common.sha((out/a['dual']).read_bytes())==a['dual_sha']
        return True
    def publish(k,p,q,method,upper,dual=None):
        assert upper<=target;f=path(k,p,q)
        h=dict(key=k,p=str(p),q=str(q),inputs=token,method=method,upper=str(upper),discovery=discovery)
        if dual is not None:
            raw=gzip.compress(common.jsonbytes(dual),mtime=0)
            d=f.with_suffix('.dual.json.gz');common.atomic(d,raw)
            h.update(dual=d.name,dual_sha=common.sha(raw))
        common.atomic(f,common.jsonbytes(h));counts[method]+=1
    @lru_cache(maxsize=2)
    def ctx(l,r,detail,width):return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,detail)
    def go(k,p,q,level):
        if exists(k,p,q):return True
        l,r,_,_=keys[k];m,n=F(l,10000),F(r,10000)
        thin=F(313,500)+(q-F(1,2))/4;paid=F(17,16)-(m+p)/4
        if min(thin,paid)<=target:
            publish(k,p,q,'thin' if thin<=paid else 'paid',max(F(5,8),min(thin,paid)));return True
        attempt=fails/path(k,p,q).name
        if not attempt.exists():
            (mode,width),(_,old)=data[k]
            selected=native.refined.rows_at(ctx(l,r,mode,F(width)),profiles[2],m,n,p,q,target)
            mat=native.refined.matrix(selected,m,n,p,q,target)
            try:u=base.certify(mat,old)
            except (IndexError,AssertionError):
                if (p,q)==keys[k][2:]:raise
                u=None
            if u is not None and u<=target:publish(k,p,q,'archive',u);return True
            if mode in (36,40,41): aug=matched_rows.augment_native(mat,mode,m,n,p,q,target);kind='matched'
            else: assert mode==25;aug=mat;kind='native'
            try:ub,cert,solved=separable.search(aug,old,target)
            except (IndexError,AssertionError):
                if (p,q)==keys[k][2:]:raise
                ub,cert,solved=None,None,None
            if ub is not None and ub<=target:
                assert base.certify(aug,cert)==ub
                publish(k,p,q,kind,ub,cert);return True
            common.atomic(attempt,common.jsonbytes(dict(inputs=token,key=k,p=str(p),q=str(q),old=str(u),separable=str(ub),groups=solved,discovery=discovery)))
        if level>=depth:return False
        low=F(1,2)+4*(target-F(313,500));high=F(17,4)-m-4*target
        split=next((x for x in (low,high) if p<x<q),(p+q)/2)
        a=go(k,p,split,level+1);b=go(k,split,q,level+1);return a and b
    outcomes={}
    order=sorted(keys,key=lambda k:(keys[k][:2],str(data[k][0]),keys[k][2:]))
    for i,k in enumerate(order):
        outcomes[k]=go(k,*keys[k][2:],0)
        if i%5==0 or i+1==len(order):
            meta={'checked':i+1,'success':sum(outcomes.values()),'open':[x for x,v in outcomes.items() if not v],'new_receipts':dict(counts),'depth':depth,'discovery':discovery}
            common.atomic(out/f'separable-depth-{depth}.json',common.jsonbytes(meta))
            common.log('Fast',i+1,'/',len(order),'accepted',meta['success'],'new',dict(counts))
    common.log('Fast phase complete',sum(outcomes.values()),len(outcomes))

if __name__=='__main__':
    assert __debug__
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--depth',type=int,choices=range(4),default=0);args=ap.parse_args()
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main(args.work,args.depth)
