"""One-worker archive scan and repair at S=1571/2500; receipts cover full original boxes."""
import argparse
from collections import Counter
import fcntl
from fractions import Fraction as F
from functools import lru_cache, partial
import gzip
import json
import os
from pathlib import Path
import pickle
import sys

HERE = Path(__file__).resolve().parent
MATCHED = HERE.parents[1] / 'matched'
sys.path.insert(0,str(MATCHED/'stronger'))
import run_slab as common
TARGET = common.TARGET


def run(args):
    assert __debug__
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name] = '1'
    ex = common.verified_experiments(args.work)
    sys.path[:0] = [str(ex),str(MATCHED)]
    sys.dont_write_bytecode = True
    import numpy as np
    import scipy
    import scipy.optimize
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import matched_rows as cuts
    sys.path.append(str(HERE.parents[1]/'far'/'middle_stronger'))
    scipy.optimize.linprog=partial(scipy.optimize.linprog,options={'threads':1})

    archive=args.archive
    source=(ex/(archive+'.json.gz')).read_bytes()
    assert common.sha(source)==common.ARCHIVES[archive]
    records=json.loads(gzip.decompress(source))
    bounds={k:native.cover.rectangle(k) for k in records}
    keys=[k for k,(l,r,p,q) in bounds.items() if l<args.end and r>args.start]
    assert keys and all(records[k][1][0]=='dual' for k in keys)
    native.cover.check_cover([bounds[k] for k in keys],TARGET,args.start,args.end,allow_overlaps=True)
    expected=common.sha(common.jsonbytes(sorted(keys)))
    profile=(args.work/'profiles.pkl').read_bytes()
    assert common.sha(profile)==common.PROFILES
    profiles=pickle.loads(profile)
    outer=profiles[2]
    dest=HERE/f'band-{archive}-{args.start}-{args.end}';dest.mkdir(exist_ok=True)
    data=dict(archive=archive,archive_sha=common.ARCHIVES[archive],source=common.PIN,target=str(TARGET),
              bounds=[args.start,args.end],source_profiles=common.PROFILES,keys_sha=expected,
              count=len(keys),driver=common.sha(Path(__file__).read_bytes()),
              native_loader=common.sha(Path(common.__file__).read_bytes()),
              augment=common.sha((MATCHED/'matched_rows.py').read_bytes()),
              restricted=common.sha((HERE.parents[1]/'far/middle_stronger/restricted.py').read_bytes()),
              numpy=np.__version__,scipy=scipy.__version__)
    params=dest/'inputs.json'
    if params.exists(): assert json.loads(params.read_bytes())==data
    else: common.atomic(params,common.jsonbytes(data))
    input_hash=common.sha(params.read_bytes())

    # New duals emitted by the first-slab run are independent candidate
    # multipliers here. Every lookup is rechecked on the full native matrix.
    inherited={}
    for part in HERE.glob('[0-9]*-[0-9]*/progress.json'):
        manifest=json.loads((part.parent/'inputs.json').read_bytes())
        if manifest['archive']!=archive or manifest['target']!=str(TARGET):continue
        for h in json.loads(part.read_bytes())['accepted_leaves']:
            if h['method']=='matched-discovery':
                inherited[h['key'],F(h['p']),F(h['q'])]=(part.parent/h['dual_file'],h['dual_sha'])

    def path(k,p,q):
        return dest/(common.sha(common.jsonbytes([k,str(p),str(q)]))[:24]+'.json')
    def store(k,p,q,method,upper,dual=None):
        assert upper<=TARGET
        name=path(k,p,q)
        h=dict(key=k,p=str(p),q=str(q),method=method,upper=str(upper),inputs=input_hash)
        if dual is not None:
            encoded=gzip.compress(common.jsonbytes(dual),mtime=0)
            target=name.with_suffix('.dual.json.gz')
            common.atomic(target,encoded)
            h.update(dual=target.name,dual_sha=common.sha(encoded))
        common.atomic(name,common.jsonbytes(h))
        if method=='matched':
            inherited[k,p,q]=(dest/h['dual'],h['dual_sha'])
        return h
    def read(k,p,q):
        name=path(k,p,q)
        if not name.exists():return None
        h=json.loads(name.read_bytes())
        assert (h['key'],F(h['p']),F(h['q']),h['inputs'])==(k,p,q,input_hash)
        assert F(h['upper'])<=TARGET
        if 'dual' in h:assert common.sha((dest/h['dual']).read_bytes())==h['dual_sha']
        return h

    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,detail)

    def native_matrix(k,p,q):
        l,r,_,_=bounds[k]
        detail,width=records[k][0]
        m,n=F(l,10000),F(r,10000)
        selected=native.refined.rows_at(context(l,r,detail,F(width)),outer,m,n,p,q,TARGET)
        return native.refined.matrix(selected,m,n,p,q,TARGET)
    def augmented(k,p,q,mat):
        l,r,_,_=bounds[k]
        detail=records[k][0][0]
        if detail in (32,33,34,35,36,40,41):
            return cuts.augment_native(mat,detail,F(l,10000),F(r,10000),p,q,TARGET),'matched'
        return mat,'native'
    def analytic(k,p,q):
        thin = F(313,500)+(q-F(1,2))/4
        paid = F(17,16)-(F(bounds[k][0],10000)+p)/4
        return max(F(5,8),min(thin,paid)), ('thin' if thin<=paid else 'paid')
    def split(k,p,q):
        thin_cut = F(1,2)+4*(TARGET-F(313,500))
        paid_cut = F(17,4)-F(bounds[k][0],10000)-4*TARGET
        for endpoint in (thin_cut,paid_cut):
            if p<endpoint<q:return endpoint
        return (p+q)/2

    attempts=dest/"attempts"
    attempts.mkdir(exist_ok=True)
    def check(k,p,q,discover=False):
        if read(k,p,q):return True
        u,method=analytic(k,p,q)
        if u<=TARGET:
            store(k,p,q,method,u);return True
        attempt=attempts/path(k,p,q).name
        saved=inherited.get((k,p,q))
        if attempt.exists() and not discover and not saved:
            recorded=json.loads(attempt.read_bytes())
            assert recorded['inputs']==input_hash and recorded['key']==k and recorded['p']==str(p) and recorded['q']==str(q)
            return False
        mat=native_matrix(k,p,q)
        old=records[k][1][1]
        try:u=base.certify(mat,old)
        except (AssertionError,IndexError):
            if (p,q)==bounds[k][2:]:raise
            u=None
        if u is not None and u<=TARGET:
            store(k,p,q,'archive',u);return True
        common.atomic(attempt, common.jsonbytes(dict(inputs=input_hash,key=k,p=str(p),q=str(q),
                                                    original_upper=str(u) if u is not None else None)))
        # Every nonnegative dual is a legitimate candidate at its new
        # matrix. Compare nearby native and augmented donors exactly.
        def distance(key,lo,hi):
            a,b,_,_=bounds[key];c,d,_,_=bounds[k]
            return (abs((a+b-c-d)/20000)+abs(float(lo+hi-p-q)),key)
        neighbors=sorted(
            (i for i in keys if i!=k and records[i][0]==records[k][0]
             and len(records[i][1][1])==len(old)),
            key=lambda i:distance(i,*bounds[i][2:]))[:4]
        for donor in neighbors:
            weights=records[donor][1][1]
            try:v=base.certify(mat,weights)
            except (AssertionError,IndexError):continue
            if v<=TARGET:
                store(k,p,q,'native',v,weights);return True
        pool=sorted(((dk,lo,hi,ref) for (dk,lo,hi),ref in inherited.items()
                     if dk in records and records[dk][0]==records[k][0]),
                    key=lambda entry:distance(*entry[:3]))[:5]
        if not saved and not pool and not discover:return False
        aug,method=augmented(k,p,q,mat)
        if method=='matched':
            for dk,lo,hi,(src,digest) in pool:
                if (dk,lo,hi)==(k,p,q):continue
                encoded=src.read_bytes();assert common.sha(encoded)==digest
                weights=json.loads(gzip.decompress(encoded))
                if len(weights)!=len(old):continue
                try:v=base.certify(aug,weights)
                except (AssertionError,IndexError):continue
                if v<=TARGET:
                    store(k,p,q,'matched',v,weights);return True
        if not discover and not saved:return False
        if saved:
            src,digest=saved
            encoded=src.read_bytes()
            assert common.sha(encoded)==digest and method=='matched'
            candidate=json.loads(gzip.decompress(encoded))
        else:
            common.log('Discover',k,p,q,'old upper',u)
            # Restrict local rows to the supports of nearby archived duals
            # plus all new local cuts. A successful subproblem dual lifts
            # verbatim to the full system; recheck there before acceptance.
            row_ids=[]
            contributors=[old]+[records[donor][1][1] for donor in neighbors[:3]]
            for pos,(orig,whole) in enumerate(zip(mat[2],aug[2])):
                ids=set(range(len(orig),len(whole)))
                for source_cert in contributors:
                    ids.update(i for i,weight in source_cert[pos+2] if i<len(orig))
                row_ids.append(sorted(ids))
            reduced=(aug[0],aug[1],[a[indices] for a,indices in zip(aug[2],row_ids)],*aug[3:])
            sparse=base.discover(reduced)
            candidate=[sparse[0],sparse[1],
                       *[[[indices[j],v] for j,v in part] for indices,part in zip(row_ids,sparse[2:])],
                       sparse[-1]]
            trial=base.certify(aug,candidate)
            if trial>TARGET:
                common.log('Full matrix needed',k,p,q,'reduced upper',trial)
                from restricted import search
                pruned=search(aug,old,TARGET,rounds=8,per_block=8)
                if pruned is not None and pruned[0]<=TARGET:
                    candidate=pruned[1]
                else:
                    candidate=base.discover(aug)
        upper=base.certify(aug,candidate)
        if upper>TARGET:
            common.log('Open',k,p,q,'upper',upper);return False
        h=store(k,p,q,method,upper,candidate)
        decoded=json.loads(gzip.decompress((dest/h['dual']).read_bytes()))
        assert base.certify(aug,decoded)==upper
        return True

    flat={}
    for f in dest.glob('*.json'):
        h=json.loads(f.read_bytes())
        if 'method' in h and 'key' in h:
            k,p,q=h['key'],F(h['p']),F(h['q'])
            flat[k,p,q]=read(k,p,q)
            if h['method']=='matched':
                inherited[k,p,q]=(dest/h['dual'],h['dual_sha'])
    def leaf(k,p,q,depth):
        if (k,p,q) in flat:return [flat[k,p,q]]
        if depth>=args.depth:return []
        mid=split(k,p,q)
        a=leaf(k,p,mid,depth+1);b=leaf(k,mid,q,depth+1)
        return a+b if a and b else []
    def collect(k,p,q):
        h=read(k,p,q)
        if h:flat[k,p,q]=h
    def save_status():
        full={};pending=[]
        for k in keys:
            p,q=bounds[k][2:]
            pieces=leaf(k,p,q,0)
            if pieces:full[k]=pieces
            else:pending.append(k)
        meta=dict(accepted_original=len(full),original_count=len(keys),
                  accepted_leaves=len(flat),pending_keys=pending,
                  counts=Counter(h['method'] for h in flat.values()))
        common.atomic(dest/'progress.json',common.jsonbytes(meta))
        return full,pending

    if args.stage=='verify':
        for (k,p,q),h in flat.items():
            if h['method'] in ('thin','paid'):
                u,method=analytic(k,p,q);assert method==h['method']
            else:
                mat=native_matrix(k,p,q)
                if h['method']=='archive':cert=records[k][1][1]
                else:
                    cert=json.loads(gzip.decompress((dest/h['dual']).read_bytes()))
                    if h['method']=='matched':mat,_=augmented(k,p,q,mat)
                    else:assert h['method']=='native'
                u=base.certify(mat,cert)
            assert u==F(h['upper']) and u<=TARGET
        common.log('Fresh exact replay on',len(flat),'accepted leaves')
        return

    for k in keys:
        p,q=bounds[k][2:]
        if analytic(k,p,q)[0]<=TARGET:
            check(k,p,q);collect(k,p,q)
    done,pending=save_status()
    common.log('Band',args.start,args.end,'covered',len(done),'/',len(keys),'before scan')

    order=sorted(pending,key=lambda k:(bounds[k][:2],str(records[k][0]),bounds[k][2]))
    for index,k in enumerate(order):
        p,q=bounds[k][2:]
        check(k,p,q);collect(k,p,q)
        if index%5==0 or index+1==len(order):
            done,pending=save_status()
            common.log('Scanned',index+1,'/',len(order),'covered',len(done),'/',len(keys))

    def repair(k,p,q,depth):
        if read(k,p,q):collect(k,p,q);return
        if depth<args.depth:
            mid=split(k,p,q)
            for a,b in ((p,mid),(mid,q)):
                check(k,a,b);collect(k,a,b)
            if leaf(k,p,q,depth):return
        if check(k,p,q,True):
            collect(k,p,q);return
        if depth<args.depth:
            for a,b in ((p,mid),(mid,q)):repair(k,a,b,depth+1)
    if args.stage=='full':
        for k in sorted(pending,key=lambda s:(bounds[s][:2],str(records[s][0]),bounds[s][2])):
            repair(k,*bounds[k][2:],0)
            done,pending=save_status()
            common.log('Repaired',k,'covered',len(done),'/',len(keys))
    done,pending=save_status()
    if not pending:
        allcells=[]
        for k,items in done.items():
            for h in items: allcells.append((*bounds[k][:2],F(h['p']),F(h['q'])))
        native.cover.check_cover(allcells,TARGET,args.start,args.end,allow_overlaps=True)
        manifest={path(k,p,q).name:common.sha(path(k,p,q).read_bytes()) for k,p,q in flat}
        result=dict(inputs=input_hash,cover=manifest,completed_originals=len(done))
        common.atomic(dest/'complete.json',common.jsonbytes(result))
    common.log('Terminal',args.stage,'covered',len(done),'/',len(keys))


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--stage',choices=('scan','full','verify'),default='full')
    ap.add_argument('--work',type=Path,required=True)
    ap.add_argument('--start',type=int,default=8650);ap.add_argument('--end',type=int,default=8900)
    ap.add_argument('--archive',choices=common.ARCHIVES,default='r31_signed_upper_wing')
    ap.add_argument('--depth',type=int,default=2)
    args=ap.parse_args()
    assert args.archive=='r31_signed_upper_wing' and (args.start,args.end)==(8650,8900)
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        run(args)
