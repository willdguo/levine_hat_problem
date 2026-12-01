"""Propose cheap full-matrix duals for previously scanned cells; verify each exactly."""
import fcntl
from fractions import Fraction as F
from functools import lru_cache,partial
import gzip
import json
import os
from pathlib import Path
import pickle
import sys

import run_slab as proof

HERE=Path(__file__).resolve().parent
TARGET=proof.TARGET
ARC='r31_signed_middle_upper'
BAND=HERE/f'band-{ARC}-8500-8650'
SEPARABLE=HERE.parents[1]/'far/middle_stronger/separable.py'
SEPARABLE_SHA='e07c76c77ffa4580bc49d9cb46419149b3472d5558ba5816b27bc042a442663c'
BLEND=HERE.parents[1]/'dual_search/blend.py'
BLEND_SHA='388be7b1145feef8d9bc373d844533323d2fb44724c487c2b0581e43033ffdaf'
BASE_DRIVER='6b8005bfb50804c36cd98a40be4d26b6015453f22145af36cba8f338e123e9b5'


def main(work):
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name]='1'
    assert __debug__ and proof.sha(SEPARABLE.read_bytes())==SEPARABLE_SHA
    ex=proof.verified_experiments(work)
    assert proof.sha(BLEND.read_bytes())==BLEND_SHA
    sys.path[:0]=[str(ex),str(HERE.parent),str(SEPARABLE.parent),str(BLEND.parent)]
    import numpy
    import scipy
    import scipy.optimize
    import separable
    import blend
    import matched_rows
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    separable.linprog=blend.linprog=partial(scipy.optimize.linprog,options={'threads':1})

    identity=(BAND/'inputs.json').read_bytes()
    ih=proof.sha(identity); meta=json.loads(identity)
    assert meta['target']==str(TARGET) and meta['source']==proof.PIN
    assert meta['driver']==BASE_DRIVER==proof.sha((HERE/'run_band.py').read_bytes())
    assert meta['augment']==proof.sha((HERE.parent/'matched_rows.py').read_bytes())
    assert meta['source_profiles']==proof.PROFILES
    assert meta['bounds']==[8500,8650] and meta['archive']==ARC
    archive=(ex/(ARC+'.json.gz')).read_bytes()
    assert proof.sha(archive)==meta['archive_sha']==proof.ARCHIVES[ARC]
    data=json.loads(gzip.decompress(archive))
    profiles=(work/'profiles.pkl').read_bytes()
    assert proof.sha(profiles)==proof.PROFILES
    profiles=pickle.loads(profiles)
    bounds={k:native.cover.rectangle(k) for k in data}
    keys=[k for k,v in bounds.items() if v[0]<8650 and v[1]>8500]
    assert len(keys)==854 and proof.sha(proof.jsonbytes(sorted(keys)))==meta['keys_sha']
    native.cover.check_cover([bounds[k] for k in keys],TARGET,8500,8650,allow_overlaps=True)
    sid=proof.sha(Path(__file__).read_bytes())
    params=dict(specification=ih,search_driver=sid,proposal_source=SEPARABLE_SHA,blend_source=BLEND_SHA,
                python=sys.version,numpy=numpy.__version__,scipy=scipy.__version__)
    proof.atomic(BAND/'separable-inputs.json',proof.jsonbytes(params))
    pending_dir=BAND/'separable-attempts';pending_dir.mkdir(exist_ok=True)

    def path(k,p,q):
        return BAND/(proof.sha(proof.jsonbytes([k,str(p),str(q)]))[:24]+'.json')
    def read(k,p,q):
        cp=path(k,p,q)
        if not cp.exists():return None
        h=json.loads(cp.read_bytes())
        assert (h['key'],F(h['p']),F(h['q']),h['inputs'])==(k,p,q,ih) and F(h['upper'])<=TARGET
        if 'dual' in h:assert proof.sha((BAND/h['dual']).read_bytes())==h['dual_sha']
        return h

    @lru_cache(maxsize=2)
    def ctx(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)

    def visit(k,p,q):
        if read(k,p,q):return True
        record=pending_dir/path(k,p,q).name
        if record.exists():
            attempt=json.loads(record.read_bytes());assert attempt['search']==sid and attempt['inputs']==ih
            return False
        l,r,_,_=bounds[k];m,n=F(l,10000),F(r,10000)
        detail,width=data[k][0]
        parts=native.refined.rows_at(ctx(l,r,detail,width),profiles[2],m,n,p,q,TARGET)
        mat=native.refined.matrix(parts,m,n,p,q,TARGET)
        aug=matched_rows.augment_native(mat,detail,m,n,p,q,TARGET)
        old=data[k][1][1]
        seeds=[old]
        # An archived nearby dual offers an independent linking-price choice.
        neighbors=sorted((j for j in keys if j!=k and data[j][0]==data[k][0]
                          and len(data[j][1][1])==len(old)),
                         key=lambda j:(abs(bounds[j][0]-l)+abs(bounds[j][1]-r),
                                       abs((bounds[j][2]+bounds[j][3])-(p+q))))
        best=None
        for stage in range(2):
            if stage==0:
                seed=old
            else:
                try:
                    v,seed=blend.search(aug,[old]+[data[j][1][1] for j in neighbors[:4]],TARGET)
                except ValueError:
                    break
                if best is not None and seed==old: break
            u=base.certify(aug,seed)
            if u<=TARGET:
                upper,candidate=u,seed
            else:
                upper,candidate,solved=separable.search(aug,seed,TARGET)
            assert base.certify(aug,candidate)==upper
            if upper<=TARGET:
                cp=path(k,p,q);out=cp.with_suffix('.dual.json.gz')
                encoded=gzip.compress(proof.jsonbytes(candidate),mtime=0)
                proof.atomic(out,encoded)
                assert base.certify(aug,json.loads(gzip.decompress(out.read_bytes())))==upper
                receipt=dict(key=k,p=str(p),q=str(q),inputs=ih,method='matched',upper=str(upper),
                             dual=out.name,dual_sha=proof.sha(encoded),search_driver=sid,proposal=SEPARABLE_SHA)
                proof.atomic(cp,proof.jsonbytes(receipt));return True
            if best is None or upper<best:best=upper
        proof.atomic(record,proof.jsonbytes(dict(search=sid,inputs=ih,key=k,p=str(p),q=str(q),
                                                 exact_upper=str(best))))
        return False

    def complete(k):
        p,q=bounds[k][2:];mid=(p+q)/2
        return bool(read(k,p,q) or (read(k,p,mid) and read(k,mid,q)))
    for phase in ('whole','halves'):
        pending=[k for k in keys if not complete(k)]
        proof.log('Separable',phase,'start',len(keys)-len(pending),'/',len(keys))
        completed=len(keys)-len(pending)
        for i,k in enumerate(sorted(pending,key=lambda j:(bounds[j][:2],data[j][0],bounds[j][2]))):
            p,q=bounds[k][2:]
            if phase=='whole':visit(k,p,q)
            else:
                mid=(p+q)/2
                visit(k,p,mid);visit(k,mid,q)
            if complete(k):completed+=1
            if i%5==0 or i+1==len(pending):
                proof.atomic(BAND/'separable-progress.json',proof.jsonbytes(dict(inputs=ih,phase=phase,
                             checked=i+1,initial_pending=len(pending),completed_original=completed,total_original=len(keys))))
                proof.log('Separable',phase,i+1,'/',len(pending),'covered',completed,'/ 854')


if __name__=='__main__':
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main(Path(sys.argv[1]))
